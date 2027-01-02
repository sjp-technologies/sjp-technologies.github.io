import { createHybridDatabase } from "./hybrid-database.js";
import { createClient } from "@libsql/client/web";
import { handlePublicRegistrationRequest } from "./public-registration.js";
export { MediSondhanWriteJournal } from "./write-journal.js";
const SITE_ORIGINS = new Set(["https://sjp-technologies.github.io", "https://medisondhan.github.io"]);
const enc = new TextEncoder();
const corsHeaders = (request) => ({
  // MediSondhan's public search API is intentionally readable from the public
  // website and browser clients. No cookie-based credentials are used.
  // Wildcard avoids opaque-origin / mobile WebView origin mismatches that
  // otherwise surface in browsers only as the unhelpful "Failed to fetch".
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Access-Control-Allow-Headers": "Content-Type, Authorization",
  "Access-Control-Max-Age": "86400",
  "Content-Type": "application/json; charset=utf-8"
});
function json(data,status=200,request=null) { const headers=request?corsHeaders(request):{"Access-Control-Allow-Origin":"*","Content-Type":"application/json; charset=utf-8"}; return new Response(JSON.stringify(data),{status,headers}); }
function stripPublicSourceAttribution(value) {
  if (Array.isArray(value)) return value.map(stripPublicSourceAttribution);
  if (value && typeof value === "object") {
    const clean = {};
    for (const [key, item] of Object.entries(value)) {
      if (/(source|citation|reference_url|reference_name)/i.test(key)) continue;
      clean[key] = stripPublicSourceAttribution(item);
    }
    return clean;
  }
  if (typeof value === "string") {
    return value
      .replace(/(?:^|\n)\s*(?:sources?|references?|citations?)\s*[:：-].*(?=\n|$)/gim, "")
      .replace(/\s*\((?:sources?|references?|citations?)\s*[:：-][^)]*\)/gi, "")
      .replace(/\s+(?:sources?|references?|citations?)\s*[:：-].*$/i, "")
      .replace(/\n{3,}/g, "\n\n")
      .trim();
  }
  return value;
}
function b64url(bytes) { let s=""; for(const b of bytes)s+=String.fromCharCode(b); return btoa(s).replace(/=/g,"").replace(/\+/g,"-").replace(/\//g,"_"); }

function unb64url(s) { s=s.replace(/-/g,"+").replace(/_/g,"/"); return Uint8Array.from(atob(s+"=".repeat((4-s.length%4)%4)),c=>c.charCodeAt(0)); }
async function hmac(secret,data) {
  const key=await crypto.subtle.importKey("raw",enc.encode(secret),{name:"HMAC",hash:"SHA-256"},false,["sign","verify"]);
  return new Uint8Array(await crypto.subtle.sign("HMAC",key,enc.encode(data)));
}
async function issueToken(secret) {
  const payload=b64url(enc.encode(JSON.stringify({exp:Date.now()+8*60*60*1000,scope:"admin"})));
  return payload+"."+b64url(await hmac(secret,payload));
}
async function validToken(request,secret) {
  const header=request.headers.get("Authorization")||"";
  const token=header.startsWith("Bearer ")?header.slice(7):"";
  const parts=token.split(".");
  if(parts.length!==2)return false;
  try {
    const expected=await hmac(secret,parts[0]),actual=unb64url(parts[1]);
    if(expected.length!==actual.length)return false;
    let diff=0;for(let i=0;i<expected.length;i++)diff|=expected[i]^actual[i];
    if(diff!==0)return false;
    const payload=JSON.parse(new TextDecoder().decode(unb64url(parts[0])));
    return payload.scope==="admin"&&Number(payload.exp)>Date.now();
  } catch { return false; }
}
async function validMediAdminToken(request,db,env) {
  const auth=request.headers.get("Authorization")||"";
  const token=auth.startsWith("Bearer ")?auth.slice(7):"";
  if(!token||token.length>300)return false;
  if(env.MEDISONDHAN_ADMIN_PASSWORD&&await validToken(request,env.MEDISONDHAN_ADMIN_PASSWORD))return true;
  if(env.ADMIN_PASSWORD&&await validToken(request,env.ADMIN_PASSWORD))return true;
  try{
    await db.prepare("CREATE TABLE IF NOT EXISTS medisondhan_sso_sessions (token_hash TEXT PRIMARY KEY, expires_at TEXT NOT NULL, created_at TEXT NOT NULL, scope TEXT NOT NULL)").run();
    const digest=new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(token)));
    const hash=[...digest].map(b=>b.toString(16).padStart(2,"0")).join("");
    const row=await db.prepare("SELECT expires_at FROM medisondhan_sso_sessions WHERE token_hash=? AND scope='medisondhan-dev-admin'").bind(hash).first();
    return !!row&&Date.parse(row.expires_at)>Date.now();
  }catch{return false}
}
// Apply the additive 0195 query-plan indexes through the hybrid write journal.
 // This keeps D1 and Turso identical even when direct D1 migration API access is
 // temporarily unavailable; the migration ledger is committed atomically too.
async function ensureProductionQueryPlanIndexes(db) {
  const migrationName = "0195_production_query_plan_indexes.sql";
  const applied = await db.prepare("SELECT name FROM d1_migrations WHERE name=?").bind(migrationName).first();
  if (applied?.name) return false;
  await db.batch([
    db.prepare("CREATE INDEX IF NOT EXISTS idx_search_type_district_norm_display ON search_index(entity_type, LOWER(COALESCE(district,'')), display_bn, entity_id)"),
    db.prepare("CREATE INDEX IF NOT EXISTS idx_doctors_verified_name_en ON doctors(verification_status, name_en, id)"),
    db.prepare("CREATE INDEX IF NOT EXISTS idx_facilities_verified_district_norm_type ON facilities(verification_status, LOWER(COALESCE(district,'')), facility_type, id)"),
    db.prepare("INSERT OR IGNORE INTO d1_migrations(name) VALUES(?)").bind(migrationName)
  ]);
  return true;
}

let verificationSettingsSchemaReady = false;
let ssoSessionsSchemaReady = false;
async function verificationAccessEnabled(db) {
  if (!verificationSettingsSchemaReady) {
    await db.prepare("CREATE TABLE IF NOT EXISTS admin_settings (setting_key TEXT PRIMARY KEY, setting_value TEXT NOT NULL, updated_at TEXT NOT NULL, updated_by TEXT NOT NULL)").run();
    verificationSettingsSchemaReady = true;
  }
  const row=await db.prepare("SELECT setting_value FROM admin_settings WHERE setting_key='medisondhan_verification_enabled'").first();
  return row?.setting_value!=="false";
}
let ga4TokenCache = { token: "", expiresAt: 0 };
let feedbackSchemaReady = false;
async function ensureFeedbackSchema(db) {
  if (feedbackSchemaReady) return;
  await db.batch([
    db.prepare("CREATE TABLE IF NOT EXISTS medisondhan_feedback (id TEXT PRIMARY KEY, category TEXT NOT NULL, entity_type TEXT, entity_id TEXT, entity_name TEXT, page_url TEXT, message TEXT NOT NULL, display_name TEXT, contact_email TEXT, status TEXT NOT NULL DEFAULT 'pending', created_at TEXT NOT NULL, reviewed_at TEXT, review_note TEXT)"),
    db.prepare("CREATE INDEX IF NOT EXISTS idx_medisondhan_feedback_status_created ON medisondhan_feedback(status, created_at DESC)")
  ]);
  feedbackSchemaReady = true;
}
function pemBytes(pem) {
  const clean = pem.replace(/-----BEGIN PRIVATE KEY-----|-----END PRIVATE KEY-----|\s/g, "");
  return Uint8Array.from(atob(clean), ch => ch.charCodeAt(0));
}
function b64urlText(value) {
  return b64url(enc.encode(value));
}
async function getGa4AccessToken(serviceAccount) {
  if (ga4TokenCache.token && ga4TokenCache.expiresAt > Date.now() + 60000) return ga4TokenCache.token;
  const header = b64urlText(JSON.stringify({ alg: "RS256", typ: "JWT" }));
  const now = Math.floor(Date.now() / 1000);
  const claims = b64urlText(JSON.stringify({ iss: serviceAccount.client_email, scope: "https://www.googleapis.com/auth/analytics.readonly", aud: "https://oauth2.googleapis.com/token", iat: now, exp: now + 3600 }));
  const unsigned = header + "." + claims;
  const key = await crypto.subtle.importKey("pkcs8", pemBytes(serviceAccount.private_key), { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" }, false, ["sign"]);
  const signature = new Uint8Array(await crypto.subtle.sign("RSASSA-PKCS1-v1_5", key, enc.encode(unsigned)));
  const assertion = unsigned + "." + b64url(signature);
  const response = await fetch("https://oauth2.googleapis.com/token", { method: "POST", headers: { "Content-Type": "application/x-www-form-urlencoded" }, body: new URLSearchParams({ grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer", assertion }) });
  const data = await response.json();
  if (!response.ok || !data.access_token) throw new Error("GA4 OAuth failed: " + (data.error_description || data.error || response.status));
  ga4TokenCache = { token: data.access_token, expiresAt: Date.now() + Number(data.expires_in || 3600) * 1000 };
  return data.access_token;
}


// Keep the public search catalogue synchronized with owner-edited records.
// Public search reads search_index first and then enforces verification_status;
// updating the source table alone is not enough for newly published content.
async function buildAdminSearchIndexStatement(db,type,record){
  const entityTypes={doctors:"doctor",facilities:"facility",diagnostic_tests:"diagnostic_test",medicines:"medicine",health_articles:"health_article",emergency_services:"emergency_service"};
  const entityType=entityTypes[type];
  if(!entityType)return null;
  const searchableFields={
    doctors:["name_bn","name_en","degrees_bn","degrees_en","specialty","specialty_bn","designation_bn","designation_en","institution","department","department_bn","workplace_name_bn","workplace_name_en","address_bn","address_en","district","upazila","area","city","specialties_json","workplace_ids_json","chamber_locations_json"],
    facilities:["name_bn","name_en","facility_type","address_bn","address_en","area","city","district","services_json"],
    diagnostic_tests:["name_bn","name_en","category","category_id","description_bn","description_en","preparation_bn","preparation_en"],
    medicines:["generic_name_bn","generic_name_en","brand_names_bn_json","brand_names_en_json","dosage_form","strength","general_information_bn","general_information_en","warnings_bn","warnings_en"],
    health_articles:["title_bn","title_en","summary_bn","summary_en","body_bn","body_en","category_id","tags_json"],
    emergency_services:["service_name_bn","service_name_en","coverage_area","operating_notes_bn","operating_notes_en"]
  }[type]||[];
  const displayEn=String(record.name_en||record.generic_name_en||record.title_en||record.service_name_en||"").trim();
  const displayBn=String(record.name_bn||record.generic_name_bn||record.title_bn||record.service_name_bn||record.name||record.generic_name_en||record.title_en||record.service_name_en||displayEn||record.id||"").trim();
  const readList=(value)=>{
    if(Array.isArray(value))return value;
    if(value===null||value===undefined||value==="")return [];
    try{const parsed=JSON.parse(String(value));return Array.isArray(parsed)?parsed:[]}catch{return []}
  };
  const flatten=(value,out)=>{
    if(value===null||value===undefined||value==="")return;
    if(Array.isArray(value)){for(const item of value)flatten(item,out);return}
    if(typeof value==="object"){for(const item of Object.values(value))flatten(item,out);return}
    out.push(String(value));
  };
  const textValues=[];
  for(const key of searchableFields){
    const value=record[key];
    if(value===null||value===undefined||value==="")continue;
    if(typeof value==="string"&&/^(?:\[|\{)/.test(value.trim())){
      try{flatten(JSON.parse(value),textValues)}catch{textValues.push(value)}
    }else flatten(value,textValues);
  }
  // Resolve doctor workplace IDs into their actual facility names so a doctor
  // is searchable by the mapped hospital/clinic, not by an opaque facility ID.
  if(type==="doctors"){
    const workplaceIds=readList(record.workplace_ids_json).map(x=>String(x)).filter(Boolean).slice(0,50);
    if(workplaceIds.length){
      const facilityRows=await db.prepare("SELECT name_bn,name_en FROM facilities WHERE id IN ("+workplaceIds.map(()=>"?").join(",")+")").bind(...workplaceIds).all();
      for(const facility of facilityRows.results||[])flatten([facility.name_bn,facility.name_en],textValues);
    }
  }
  let existing={};
  try{
    existing=await db.prepare("SELECT aliases_bn_json,aliases_en_json,aliases_banglish_json,geography_node_id FROM search_index WHERE entity_type=? AND entity_id=?").bind(entityType,String(record.id)).first()||{};
  }catch{}
  const aliasesBn=readList(existing.aliases_bn_json);
  const aliasesEn=readList(existing.aliases_en_json);
  const aliasesBanglish=readList(existing.aliases_banglish_json);
  let district=record.district??null;
  let area=record.upazila??record.area??record.city??null;
  const geographyNodeId=Object.prototype.hasOwnProperty.call(record,"geography_node_id")?record.geography_node_id:(existing.geography_node_id??null);
  if(geographyNodeId){
    try{
      const node=await db.prepare("SELECT id,node_type,name_en,parent_id FROM geography_nodes WHERE id=?").bind(String(geographyNodeId)).first();
      if(node){
        if(!district&&node.node_type==="district")district=node.name_en;
        if(!area&&!["division","district"].includes(node.node_type))area=node.name_en;
        if(node.parent_id){
          const parent=await db.prepare("SELECT id,node_type,name_en,parent_id FROM geography_nodes WHERE id=?").bind(String(node.parent_id)).first();
          if(parent){
            if(!district&&parent.node_type==="district")district=parent.name_en;
            if(parent.node_type!=="division"&&parent.node_type!=="district"&&!area)area=parent.name_en;
            if(!district&&parent.parent_id){
              const grand=await db.prepare("SELECT node_type,name_en FROM geography_nodes WHERE id=?").bind(String(parent.parent_id)).first();
              if(grand?.node_type==="district")district=grand.name_en;
            }
          }
        }
      }
    }catch{}
  }
  let specialty=record.specialty_bn??record.specialty??record.facility_type??record.category??record.category_id??record.dosage_form??record.coverage_area??null;
  if(!specialty&&type==="doctors"){
    const first=readList(record.specialties_json)[0];
    specialty=first&&typeof first==="object"?(first.name_bn||first.name_en||first.name||null):(first||null);
  }
  const searchableText=[record.id,displayBn,displayEn,...textValues,...aliasesBn,...aliasesEn,...aliasesBanglish].filter(Boolean).join(" ").replace(/\s+/g," ").slice(0,24000);
  const normalizedTokens=[...new Set(searchableText.toLocaleLowerCase().normalize("NFC").split(/[\s,;|/()\-]+/).filter(x=>x.length>1))].join(" ");
  return db.prepare("INSERT INTO search_index(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,geography_node_id,updated_at) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?) ON CONFLICT(entity_type,entity_id) DO UPDATE SET display_bn=excluded.display_bn,display_en=excluded.display_en,aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,aliases_banglish_json=excluded.aliases_banglish_json,normalized_tokens=excluded.normalized_tokens,district=excluded.district,area=excluded.area,specialty_or_category=excluded.specialty_or_category,searchable_text=excluded.searchable_text,geography_node_id=excluded.geography_node_id,updated_at=excluded.updated_at")
    .bind(entityType,String(record.id),displayBn||String(record.id),displayEn||null,JSON.stringify(aliasesBn),JSON.stringify(aliasesEn),JSON.stringify(aliasesBanglish),normalizedTokens,district,area,specialty,searchableText,geographyNodeId,new Date().toISOString());
}

export default {
 async scheduled(controller,env,ctx) {
  if(!env.MEDISONDHAN_DB || !env.MEDISONDHAN_JOURNAL) return;
  const db=createHybridDatabase(env);
  ctx.waitUntil((async()=>{
   try {
    await ensureProductionQueryPlanIndexes(db);
    await db.reconcile({maxEvents:100});
    await db.prune();
   } catch(error) {
    console.error("MediSondhan journal maintenance failed",String(error?.message||error).slice(0,300));
   }
  })());
 },
 async fetch(request,env,ctx) {
  const db = env.MEDISONDHAN_DB && env.MEDISONDHAN_JOURNAL ? createHybridDatabase(env, request, { waitUntil: promise => ctx.waitUntil(promise) }) : null;
  const url=new URL(request.url);
  // Private service-binding endpoint used by the isolated Dev Worker to verify
  // Central Admin sessions. The signing secret stays only on this Worker.
  // Requiring the service-binding hostname prevents public workers.dev access.
  if(url.hostname==="sjp-website-api.internal" && url.pathname==="/__internal/admin/session-check" && request.method==="POST"){
    if(!env.ADMIN_PASSWORD || !(await validToken(request,env.ADMIN_PASSWORD))){
      return json({ok:false,error:"Unauthorized"},401,request);
    }
    return json({ok:true,scope:"admin"},200,request);
  }
  if(url.pathname==="/__production/failover-recovery" && request.method==="POST"){
    if(!env.PRODUCTION_FAILOVER_TEST_KEY || request.headers.get("X-Production-Failover-Test-Key")!==env.PRODUCTION_FAILOVER_TEST_KEY || !env.MEDISONDHAN_DB || !env.MEDISONDHAN_JOURNAL || !env.TURSO_DATABASE_URL || !env.TURSO_AUTH_TOKEN){
      return json({ok:false,error:"Not found"},404,request);
    }
    let probeTable="";
    let healthyDb=null;
    try{
      probeTable="_medisondhan_prod_probe_"+crypto.randomUUID().replace(/-/g,"");
      healthyDb=createHybridDatabase(env,request);
      await healthyDb.prepare("CREATE TABLE "+probeTable+" (id TEXT PRIMARY KEY, created_at TEXT NOT NULL)").run();
      const failingD1={
        prepare(sql){
          const original=env.MEDISONDHAN_DB.prepare(sql);
          const quotaWrite=()=>{throw new Error("D1 Error 7500: controlled production failover test injection");};
          const quotaRead=()=>{throw new Error("D1 Error 7500: controlled production failover test injection");};
          return {bind(...args){original.bind(...args);return {run:quotaWrite,first:quotaRead,all:quotaRead};},run:quotaWrite,first:quotaRead,all:quotaRead};
        },
        batch(){throw new Error("D1 Error 7500: controlled production failover test injection");}
      };
      const failoverDb=createHybridDatabase({...env,MEDISONDHAN_DB:failingD1},request);
      const probeId="production-failover-"+crypto.randomUUID();
      await failoverDb.prepare("INSERT INTO "+probeTable+"(id,created_at) VALUES(?,?)").bind(probeId,new Date().toISOString()).run();
      const failedOver=await failoverDb.getState();
      if(failedOver.mode!=="turso-primary" || failedOver.pendingTurso!==0 || failedOver.pendingD1<1){
        throw new Error("Production Turso did not become primary with a pending D1 replay");
      }
      await healthyDb.reconcile({maxEvents:1000});
      const recovered=await healthyDb.getState();
      const d1Row=await env.MEDISONDHAN_DB.prepare("SELECT id FROM "+probeTable+" WHERE id=?").bind(probeId).first();
      const turso=createClient({url:env.TURSO_DATABASE_URL,authToken:env.TURSO_AUTH_TOKEN,intMode:"number"});
      let tursoRow;
      try{tursoRow=await turso.execute({sql:"SELECT id FROM "+probeTable+" WHERE id=?",args:[probeId]});}
      finally{turso.close();}
      if(recovered.mode!=="d1-primary" || recovered.pendingD1!==0 || recovered.pendingTurso!==0 || d1Row?.id!==probeId || (tursoRow.rows||[]).length!==1){
        throw new Error("Production D1 recovery or dual-database verification failed");
      }
      await healthyDb.batch([
        healthyDb.prepare("DELETE FROM "+probeTable+" WHERE id=?").bind(probeId),
        healthyDb.prepare("DROP TABLE "+probeTable)
      ]);
      const cleaned=await healthyDb.getState();
      if(cleaned.mode!=="d1-primary" || cleaned.pendingD1!==0 || cleaned.pendingTurso!==0) throw new Error("Production probe cleanup did not fully reconcile");
      return json({ok:true,environment:"production",failover:{mode:failedOver.mode,pendingD1:failedOver.pendingD1,pendingTurso:failedOver.pendingTurso},recovery:{mode:recovered.mode,pendingD1:recovered.pendingD1,pendingTurso:recovered.pendingTurso},cleanup:{mode:cleaned.mode,pendingD1:cleaned.pendingD1,pendingTurso:cleaned.pendingTurso},verified:{d1:true,turso:true,probeTableDropped:true}},200,request);
    }catch(error){
      console.error("Controlled Production failover proof failed",String(error?.message||error).slice(0,500));
      try{if(probeTable && healthyDb) await healthyDb.prepare("DROP TABLE IF EXISTS "+probeTable).run();}catch{}
      return json({ok:false,error:String(error?.message||error).slice(0,500)},502,request);
    }
  }
  if(url.pathname==="/__staging/failover-recovery" && request.method==="POST"){
    if(env.MEDISONDHAN_ENV!=="staging" || !env.STAGING_TEST_KEY || request.headers.get("X-Staging-Test-Key")!==env.STAGING_TEST_KEY){
      const reason=env.MEDISONDHAN_ENV!=="staging"?"wrong_environment":!env.STAGING_TEST_KEY?"missing_staging_secret":!request.headers.get("X-Staging-Test-Key")?"missing_test_header":"test_key_mismatch";
      return json({ok:false,error:"Not found",reason},404,request);
    }
    try{
      const probeTable="_medisondhan_failover_probe";
      const healthyDb=createHybridDatabase(env,request);
      await healthyDb.prepare("CREATE TABLE IF NOT EXISTS "+probeTable+" (id TEXT PRIMARY KEY, created_at TEXT NOT NULL)").run();
      const failingD1={
        prepare(sql){
          const original=env.MEDISONDHAN_DB.prepare(sql);
          const quotaWrite=()=>{throw new Error("D1 Error 7500: daily row write quota exceeded (isolated staging fault injection)");};
          const quotaRead=()=>{throw new Error("D1 Error 7500: daily row read quota exceeded (isolated staging fault injection)");};
          return {bind(...args){original.bind(...args);return {run:quotaWrite,first:quotaRead,all:quotaRead};},run:quotaWrite,first:quotaRead,all:quotaRead};
        },
        batch(){throw new Error("D1 Error 7500: daily row write quota exceeded (isolated staging fault injection)");}
      };
      const failoverDb=createHybridDatabase({...env,MEDISONDHAN_DB:failingD1},request);
      const probeId="staging-failover-"+crypto.randomUUID();
      await failoverDb.prepare("INSERT INTO "+probeTable+"(id,created_at) VALUES(?,?)").bind(probeId,new Date().toISOString()).run();
      const failedOver=await failoverDb.getState();
      if(failedOver.mode!=="turso-primary" || failedOver.pendingTurso!==0 || failedOver.pendingD1<1){
        throw new Error("Turso did not become the primary writer with a pending D1 replay");
      }
      await healthyDb.reconcile({maxEvents:1000});
      const recovered=await healthyDb.getState();
      const d1Row=await env.MEDISONDHAN_DB.prepare("SELECT id FROM "+probeTable+" WHERE id=?").bind(probeId).first();
      const turso=createClient({url:env.TURSO_DATABASE_URL,authToken:env.TURSO_AUTH_TOKEN,intMode:"number"});
      let tursoRow;
      try{tursoRow=await turso.execute({sql:"SELECT id FROM "+probeTable+" WHERE id=?",args:[probeId]});}
      finally{turso.close();}
      const tursoHasRow=(tursoRow.rows||[]).length===1;
      if(recovered.mode!=="d1-primary" || recovered.pendingD1!==0 || recovered.pendingTurso!==0 || d1Row?.id!==probeId || !tursoHasRow){
        throw new Error("D1 recovery or bidirectional data verification failed");
      }
      return json({ok:true,environment:"staging",failover:{mode:failedOver.mode,pendingD1:failedOver.pendingD1,pendingTurso:failedOver.pendingTurso},recovery:{mode:recovered.mode,pendingD1:recovered.pendingD1,pendingTurso:recovered.pendingTurso},verified:{d1:true,turso:true,probeId}},200,request);
    }catch(error){
      console.error("Staging failover/recovery proof failed",String(error?.message||error).slice(0,500));
      return json({ok:false,error:String(error?.message||error).slice(0,500)},502,request);
    }
  }
  if(url.pathname==="/"&&env.ASSETS){
    return env.ASSETS.fetch(request);
  }
  if(url.pathname==="/"&&request.method==="GET"&&!env.ASSETS){
    return json({ok:true,service:"MediSondhan API",health:"/health"},200,request);
  }
  if(url.pathname==="/medisondhan-preview.html"&&env.ASSETS){
    return env.ASSETS.fetch(new Request(new URL("/",request.url),{
      method:"GET",
      headers:request.headers
    }));
  }
  if(request.method==="OPTIONS")return new Response(null,{status:204,headers:corsHeaders(request)});
  if(url.pathname==="/__production/registration-db-probe" && request.method==="POST"){
    const diagnosticKey=env.REGISTRATION_DB_DIAGNOSTIC_KEY;
    if(!diagnosticKey || request.headers.get("X-Registration-DB-Diagnostic-Key")!==diagnosticKey)
      return json({ok:false,error:"Not found"},404,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({ok:false,error:"Production database unavailable"},503,request);
    const probeId=crypto.randomUUID();
    const probeEmail="registration-probe-"+probeId+"@example.invalid";
    const now=new Date().toISOString();
    const windowStart=new Date(Math.floor(Date.now()/900000)*900000).toISOString();
    const keyDigest=new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode("registration-probe:"+probeId)));
    const keyHash=[...keyDigest].map(b=>b.toString(16).padStart(2,"0")).join("");
    let rateLimitInserted=false;
    let result={ok:false,stage:"initializing"};
    let cleanupError=null;
    try{
      result.stage="rate_limit_write";
      await db.prepare("INSERT INTO public_auth_rate_limits(scope,key_hash,window_started_at,request_count,updated_at) VALUES(?,?,?,?,?) ON CONFLICT(scope,key_hash,window_started_at) DO UPDATE SET request_count=request_count+1,updated_at=excluded.updated_at")
        .bind("registration_probe",keyHash,windowStart,1,now).run();
      rateLimitInserted=true;
      result.stage="rate_limit_read";
      const rateRow=await db.prepare("SELECT request_count FROM public_auth_rate_limits WHERE scope=? AND key_hash=? AND window_started_at=?")
        .bind("registration_probe",keyHash,windowStart).first();
      if(Number(rateRow?.request_count)!==1)throw new Error("Rate-limit read-back did not return request_count=1");
      result.stage="duplicate_email_lookup";
      const existing=await db.prepare("SELECT id FROM public_users WHERE email_normalized=?").bind(probeEmail).first();
      if(existing)throw new Error("Unexpected collision for generated diagnostic email");
      result.stage="password_hash";
      const probePassword="MediSondhan-diagnostic-only-9X!";
      const salt=crypto.getRandomValues(new Uint8Array(16));
      const passwordKey=await crypto.subtle.importKey("raw",enc.encode(probePassword),"PBKDF2",false,["deriveBits"]);
      const derived=new Uint8Array(await crypto.subtle.deriveBits({name:"PBKDF2",salt,iterations:100000,hash:"SHA-256"},passwordKey,256));
      const passwordHash="pbkdf2-sha256$100000$"+b64url(salt)+"$"+b64url(derived);
      result.stage="account_insert_delete_transaction";
      await db.batch([
        db.prepare("INSERT INTO public_users(id,email,email_normalized,password_hash,terms_accepted_at,account_status,email_verified_at,created_at) VALUES(?,?,?,?,?, 'active', NULL, ?)")
          .bind(probeId,probeEmail,probeEmail,passwordHash,now,now),
        db.prepare("DELETE FROM public_users WHERE id=? AND email_normalized=?").bind(probeId,probeEmail)
      ]);
      result.stage="actual_registration_handler";
      const testIp="198.51.100.42";
      const testEmailHash=[...new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(probeEmail)))].map(b=>b.toString(16).padStart(2,"0")).join("");
      const testIpHash=[...new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(testIp)))].map(b=>b.toString(16).padStart(2,"0")).join("");
      const registrationRequest=new Request("https://sjp-website-api.shahjalalpramanik-bpl.workers.dev/health-platform/auth/register",{
        method:"POST",
        headers:{Origin:"https://medisondhan.github.io","Content-Type":"application/json","CF-Connecting-IP":testIp},
        body:JSON.stringify({email:probeEmail,password:probePassword,terms_accepted:true})
      });
      const registrationResponse=await handlePublicRegistrationRequest({request:registrationRequest,env,db,corsHeaders,isAdmin:validMediAdminToken});
      const registrationPayload=await registrationResponse.json();
      if(registrationResponse.status!==201 || !registrationPayload.user?.id)
        throw new Error("Actual registration handler returned HTTP "+registrationResponse.status+": "+String(registrationPayload.error||"missing user id"));
      const createdUserId=registrationPayload.user.id;
      result={ok:true,checks:{rate_limit_write:true,rate_limit_read:true,duplicate_email_lookup:true,password_hash:true,account_insert_delete_transaction:true,actual_registration_handler:true},actualRegistrationHttpStatus:201,accountPersisted:false};
      try{
        await db.batch([
          db.prepare("DELETE FROM public_users WHERE id=? AND email_normalized=?").bind(createdUserId,probeEmail),
          db.prepare("DELETE FROM public_auth_rate_limits WHERE scope='register_ip' AND key_hash=? AND window_started_at=?").bind(testIpHash,windowStart),
          db.prepare("DELETE FROM public_auth_rate_limits WHERE scope='register_email' AND key_hash=? AND window_started_at=?").bind(testEmailHash,windowStart)
        ]);
      }catch(error){
        cleanupError="Synthetic account/rate-limit cleanup failed: "+String(error?.message||error).slice(0,250);
      }
    }catch(error){
      result={ok:false,stage:result.stage,error:String(error?.message||error).slice(0,500),accountPersisted:false};
    }finally{
      if(rateLimitInserted){
        try{await db.prepare("DELETE FROM public_auth_rate_limits WHERE scope=? AND key_hash=? AND window_started_at=?").bind("registration_probe",keyHash,windowStart).run();}
        catch(error){cleanupError=String(error?.message||error).slice(0,300);}
      }
    }
    if(cleanupError){result.ok=false;result.cleanupError=cleanupError;}
    return json(result,result.ok?200:502,request);
  }
  const publicRegistrationResponse=await handlePublicRegistrationRequest({request,env,db,corsHeaders,isAdmin:validMediAdminToken});
  if(publicRegistrationResponse)return publicRegistrationResponse;
  if(url.pathname==="/health")return json({ok:true,service:"sjp-website-api"},200,request);
  if(url.pathname==="/health-platform/diagnostics"&&request.method==="GET"){
    if(!db)return json({ok:false,error:"D1 binding missing"},503,request);
    try{
      const tables=await db.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name").all();
      const expected=["facilities","doctors","diagnostic_tests","medicines","medicine_brands","health_articles","emergency_services","search_index","admin_users","audit_logs"];
      const found=(tables.results||[]).map(x=>x.name);
      const missing=expected.filter(x=>!found.includes(x));
      const geoRows=await db.prepare("SELECT node_type,COUNT(*) AS count FROM geography_nodes GROUP BY node_type").all();
      const geoCounts=Object.fromEntries((geoRows.results||[]).map(row=>[row.node_type,Number(row.count)]));
      const mappedFacilities=await db.prepare("SELECT COUNT(*) AS n FROM facilities WHERE geography_node_id IS NOT NULL").first();
      const mappedDoctors=await db.prepare("SELECT COUNT(*) AS n FROM doctors WHERE geography_node_id IS NOT NULL").first();
      const unmappedChattogramFacilities=await db.prepare("SELECT COUNT(*) AS n FROM facilities WHERE district='Chattogram' AND geography_node_id IS NULL").first();
      const unmappedCmcDoctors=await db.prepare("SELECT COUNT(*) AS n FROM doctors WHERE workplace_ids_json LIKE '%dghs-facility-10000756%' AND geography_node_id IS NULL").first();
      const geography={counts:geoCounts,mapped:{facilities:Number(mappedFacilities?.n||0),doctors:Number(mappedDoctors?.n||0)},unmapped:{chattogramFacilities:Number(unmappedChattogramFacilities?.n||0),cmcDoctors:Number(unmappedCmcDoctors?.n||0)}};
      // Read-only content inventory. Table names are fixed/allowlisted; status
      // breakdowns are included only when the table actually has that column.
      const contentTables=["facilities","doctors","diagnostic_tests","medicines","medicine_brands","health_articles","emergency_services","medicine_registry_staging"];
      const inventory={};
      for(const table of contentTables){
        if(!found.includes(table))continue;
        const columns=await db.prepare("PRAGMA table_info("+table+")").all();
        const columnNames=(columns.results||[]).map(c=>c.name);
        const total=await db.prepare("SELECT COUNT(*) AS n FROM "+table).first();
        const item={total:Number(total?.n||0)};
        if(columnNames.includes("verification_status")){
          const rows=await db.prepare("SELECT verification_status,COUNT(*) AS count FROM "+table+" GROUP BY verification_status ORDER BY verification_status").all();
          item.byVerificationStatus=Object.fromEntries((rows.results||[]).map(row=>[String(row.verification_status??"NULL"),Number(row.count)]));
        }
        if(table==="medicine_registry_staging"){
          const statusColumn=["review_status","status","import_status"].find(name=>columnNames.includes(name));
          if(statusColumn){
            const rows=await db.prepare("SELECT "+statusColumn+" AS status,COUNT(*) AS count FROM medicine_registry_staging GROUP BY "+statusColumn+" ORDER BY "+statusColumn).all();
            item.byStatus=Object.fromEntries((rows.results||[]).map(row=>[String(row.status??"NULL"),Number(row.count)]));
          }
        }
        inventory[table]=item;
      }
      const indexRows=await db.prepare("SELECT entity_type,COUNT(*) AS count FROM search_index GROUP BY entity_type ORDER BY entity_type").all();
      const searchIndex={total:(indexRows.results||[]).reduce((sum,row)=>sum+Number(row.count||0),0),byEntityType:Object.fromEntries((indexRows.results||[]).map(row=>[row.entity_type,Number(row.count)]))};
      return json({ok:missing.length===0,tableCount:found.length,tables:found,missing,geography,dataInventory:inventory,searchIndex},200,request);
    }catch(e){console.error("MediSondhan D1 diagnostics failed",e);return json({ok:false,error:"D1 diagnostics failed",detail:String(e?.message||e).slice(0,300)},502,request)}
  }
  // MediSondhan has its own Durable Object namespace so its visitor counts
  // remain separate from the SJP TECHNOLOGIES main website.
  if(url.pathname==="/health-platform/visit"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
    const id=env.VISITOR_STORE.idFromName("medisondhan-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/visit",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:await request.text()}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }

  if(url.pathname==="/health-platform/feedback"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
    if(!db || !env.MEDISONDHAN_JOURNAL || !env.VISITOR_STORE)return json({error:"Feedback service is temporarily unavailable"},503,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    if(String(body.website||"").trim())return json({ok:true,message:"ধন্যবাদ। আপনার মতামত গ্রহণ করা হয়েছে।"},200,request);
    const categories=["experience","suggestion","correction","technical_issue"];
    const category=String(body.category||"");
    const message=String(body.message||"").trim();
    const displayName=String(body.displayName||"").trim().slice(0,80);
    const email=String(body.email||"").trim().slice(0,254);
    const entityType=String(body.entityType||"").trim();
    const entityId=String(body.entityId||"").trim().slice(0,120);
    const entityName=String(body.entityName||"").trim().slice(0,160);
    const pageUrl=String(body.pageUrl||"").trim().slice(0,500);
    if(!categories.includes(category))return json({error:"মতামতের ধরন নির্বাচন করুন"},400,request);
    if(message.length<10||message.length>3000)return json({error:"বিস্তারিত ১০ থেকে ৩০০০ অক্ষরের মধ্যে লিখুন"},400,request);
    if(email&&!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email))return json({error:"সঠিক ইমেইল ঠিকানা লিখুন"},400,request);
    if(entityType&&!["doctor","facility","diagnostic_test","medicine"].includes(entityType))return json({error:"সংশ্লিষ্ট তথ্যের ধরন সঠিক নয়"},400,request);
    if(pageUrl&&!pageUrl.startsWith("https://medisondhan.github.io/"))return json({error:"পৃষ্ঠার লিংক MediSondhan-এর হতে হবে"},400,request);
    try{
      const ip=request.headers.get("CF-Connecting-IP")||"unknown";
      const digest=new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode("medisondhan-feedback:"+ip)));
      const clientKey=[...digest].map(b=>b.toString(16).padStart(2,"0")).join("");
      const limiterId=env.VISITOR_STORE.idFromName("medisondhan-visitor-store");
      const limited=await env.VISITOR_STORE.get(limiterId).fetch(new Request(new URL("/feedback-rate-limit",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey})}));
      if(limited.status===429)return json({error:"অল্প সময়ে একাধিক মতামত পাঠানো হয়েছে। কিছুক্ষণ পরে আবার চেষ্টা করুন।"},429,request);
      if(!limited.ok)return json({error:"মতামত পাঠানো যাচ্ছে না। পরে আবার চেষ্টা করুন।"},503,request);
      await ensureFeedbackSchema(db);
      const id=crypto.randomUUID(),createdAt=new Date().toISOString();
      await db.prepare("INSERT INTO medisondhan_feedback(id,category,entity_type,entity_id,entity_name,page_url,message,display_name,contact_email,status,created_at) VALUES(?,?,?,?,?,?,?,?,?,'pending',?)")
        .bind(id,category,entityType||null,entityId||null,entityName||null,pageUrl||null,message,displayName||null,email||null,createdAt).run();
      return json({ok:true,id,message:"ধন্যবাদ। আপনার মতামত MediSondhan টিমের কাছে পাঠানো হয়েছে। পর্যালোচনার পর প্রয়োজনীয় ব্যবস্থা নেওয়া হবে।"},201,request);
    }catch(error){console.error("MediSondhan feedback submission failed",String(error?.message||error).slice(0,300));return json({error:"মতামত সংরক্ষণ করা যায়নি। অনুগ্রহ করে পরে আবার চেষ্টা করুন।"},502,request)}
  }

  if(url.pathname==="/health-platform/heartbeat"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
    const id=env.VISITOR_STORE.idFromName("medisondhan-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/heartbeat",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:await request.text()}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/health-platform/stats"&&request.method==="GET"){
    const id=env.VISITOR_STORE.idFromName("medisondhan-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/stats",request.url),{method:"GET"}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  // Public single-record detail endpoint used by record.html. Return only
  // explicitly whitelisted public fields and verified records/brand products.
  // Read-only sitemap source: only verified, publicly addressable records are exposed.
  if(url.pathname==="/health-platform/sitemap-records"&&request.method==="GET"){
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    try{
      const catalogue=[
        ["doctor","doctors"],
        ["facility","facilities"],
        ["diagnostic_test","diagnostic_tests"],
        ["medicine","medicines"]
      ];
      const rows=await Promise.all(catalogue.map(async([type,table])=>{
        const result=await db.prepare("SELECT id FROM "+table+" WHERE verification_status='verified' ORDER BY id LIMIT 50001").all();
        return {type,records:result.results||[]};
      }));
      const total=rows.reduce((sum,row)=>sum+row.records.length,0);
      if(total>50000 || rows.some(row=>row.records.length>50000)){
        return json({error:"Sitemap exceeds the 50,000 URL limit; sitemap index splitting is required",total},503,request);
      }
      const urls=rows.flatMap(({type,records})=>records.map(record=>{
        const url=new URL("/record.html", "https://medisondhan.github.io");
        url.searchParams.set("type",type);
        url.searchParams.set("id",String(record.id));
        return url.href;
      }));
      return new Response(JSON.stringify({ok:true,total,counts:Object.fromEntries(rows.map(row=>[row.type,row.records.length])),urls}),{
        status:200,
        headers:{...corsHeaders(request),"Content-Type":"application/json; charset=utf-8","Cache-Control":"public, max-age=900"}
      });
    }catch(error){
      return json({error:"Sitemap source query failed",detail:String(error?.message||error)},500,request);
    }
  }
  if(url.pathname==="/health-platform/detail"&&request.method==="GET"){
    const type=String(url.searchParams.get("type")||"");
    const id=String(url.searchParams.get("id")||"").trim();
    if(!id||id.length>120)return json({error:"Valid record ID required"},400,request);
    const records={
      doctor:{table:"doctors",columns:["id","name_bn","name_en","designation","designation_en","designation_bn","degrees_bn","degrees_en","institution","specialties_json","workplace_ids_json","chamber_locations_json","appointment_phone_public","profile_image","last_verified_at"]},
      facility:{table:"facilities",columns:["id","facility_type","name_bn","name_en","address_bn","address_en","area","city","district","upazila","phone_public_json","website","services_json","opening_hours_json","latitude","longitude","image_url","last_verified_at"]},
      diagnostic_test:{table:"diagnostic_tests",columns:["id","name_bn","name_en","category_id","description_bn","description_en","preparation_bn","preparation_en","price_amount","price_min_amount","price_max_amount","currency","price_source","price_checked_at","available_facility_ids_json","sample_type_bn","clinical_purpose_bn","result_context_bn","reference_range_bn","report_time_bn","last_verified_at"]},
      medicine:{table:"medicines",columns:["id","generic_name_bn","generic_name_en","dosage_form","strength","general_information_bn","general_information_en","warnings_bn","warnings_en","image_url","last_verified_at"]}
    };
    if(!Object.prototype.hasOwnProperty.call(records,type))return json({error:"Invalid record type"},400,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    const spec=records[type];
    try{
      const record=await db.prepare(
        "SELECT "+spec.columns.join(",")+" FROM "+spec.table+" WHERE id=? AND verification_status='verified' LIMIT 1"
      ).bind(id).first();
      if(!record)return json({ok:false,error:"Record not found or not verified"},404,request);
      if(type==="doctor"){
        const workplaceRows=await db.prepare("SELECT id,name_bn,name_en,address_bn,address_en,area,city,district,upazila,latitude,longitude FROM facilities WHERE id IN (SELECT value FROM json_each(?)) ORDER BY name_en").bind(record.workplace_ids_json||"[]").all();
        record.workplace_facilities=(workplaceRows.results||[]).map(row=>({id:row.id,name_bn:row.name_bn,name_en:row.name_en,address_bn:row.address_bn||null,address_en:row.address_en||null,location:row.address_bn||row.address_en||[row.area,row.upazila,row.city,row.district].filter(Boolean).join(" · ")||null,area:row.area||null,upazila:row.upazila||null,city:row.city||null,district:row.district||null,latitude:row.latitude??null,longitude:row.longitude??null}));
        const knownDghsFacilities={
          "dghs-facility-10001618":{name_bn:"রংপুর মেডিকেল কলেজ হাসপাতাল",name_en:"Rangpur Medical College Hospital",location:"Rangpur"},
          "dghs-facility-10000756":{name_bn:"চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল",name_en:"Chattogram Medical College Hospital",location:"Panchlaish · Chattogram"},
          "dghs-facility-10000838":{name_bn:"সীতাকুন্ড উপজেলা স্বাস্থ্য কমপ্লেক্স",name_en:"Sitakunda Upazila Health Complex",location:"Sitakunda · Chattogram"},
          "dghs-facility-10000753":{name_bn:"চট্টগ্রাম ২৫০ শয্যা জেনারেল হাসপাতাল",name_en:"Chattogram 250 Bed General Hospital",location:"Kotwali · Chattogram"},
          "dghs-facility-10000056":{name_bn:"স্যার সলিমুল্লাহ মেডিকেল কলেজ ও মিটফোর্ড হাসপাতাল",name_en:"Sir Salimullah Medical College & Mitford Hospital",location:"Dhaka"},
          "dghs-facility-10035418":{name_bn:"কক্সবাজার মেডিকেল কলেজ হাসপাতাল",name_en:"Cox's Bazar Medical College Hospital",location:"Cox's Bazar"}
        };
        let workplaceIds=[];try{workplaceIds=JSON.parse(record.workplace_ids_json||"[]")}catch{}
        const resolvedIds=new Set(record.workplace_facilities.map(x=>x.id));
        for(const [facilityId,info] of Object.entries(knownDghsFacilities)){
          if(workplaceIds.includes(facilityId)&&!resolvedIds.has(facilityId))
            record.workplace_facilities.push({id:facilityId,...info});
        }
        const institutionRaw=String(record.institution||"").trim();
        const institution=institutionRaw.toLowerCase();
        const hasNamedWorkplace=record.workplace_facilities.some(x=>
          String(x.name_bn||x.name_en||"").trim() &&
          !/^dghs-facility-[A-Za-z0-9_-]+$/i.test(String(x.name_bn||x.name_en||"").trim())
        );
        // Always preserve every workplace ID that resolves to a canonical facilities row.
        // Institution text is only a fallback when no linked facility record exists.
        if(record.workplace_facilities.length===0){
          let fallback=null,fallbackId=null;
          if(institution.includes("rangpur community medical college"))
            fallback={name_bn:"রংপুর কমিউনিটি মেডিকেল কলেজ",name_en:"Rangpur Community Medical College",location:"Rangpur"};
          else if(institution.includes("sitakunda")){fallbackId="dghs-facility-10000838";fallback=knownDghsFacilities[fallbackId];}
          else if(institution.includes("chittagong medical college")||institution.includes("chattogram medical college")){fallbackId="dghs-facility-10000756";fallback=knownDghsFacilities[fallbackId];}
          else if(institution.includes("rangpur medical college")){fallbackId="dghs-facility-10001618";fallback=knownDghsFacilities[fallbackId];}
          if(fallback)record.workplace_facilities=[{id:workplaceIds[0]||fallbackId,...fallback}];
          else if(institutionRaw && !/^dghs-facility-[A-Za-z0-9_-]+$/i.test(institutionRaw))
            record.workplace_facilities=[{id:workplaceIds[0]||null,name_en:institutionRaw,location:null}];
        }
      }
      if(type==="medicine"){
        const selectedBrandId=String(url.searchParams.get("brand_id")||"").trim();
        if(selectedBrandId.length>120)return json({error:"Invalid brand ID"},400,request);
        const productDetailValue=(raw,key)=>{
          try{
            const parsed=JSON.parse(raw||"{}");
            const value=parsed?.[key]?.value;
            return value==null||value===""||value==="তথ্য পাওয়া যায়নি"?null:value;
          }catch{return null}
        };
        // The public detail page consumes the legacy *_en fields. The importer
        // and migrations store the canonical 13-section profile in
        // product_details_json, so hydrate every public field from that source.
        const hydrateMedicineProductDetails=(brand)=>{
          const value=key=>productDetailValue(brand.product_details_json,key);
          const details={
            route_en:value("route_of_administration"),
            indications_en:value("indications"),
            mechanism_of_action_en:value("mechanism_of_action"),
            therapeutic_class_en:value("therapeutic_class"),
            adult_dose_en:value("adult_dosage"),
            child_dose_en:value("paediatric_dosage"),
            side_effects_en:value("side_effects"),
            contraindications_en:value("contraindications"),
            warnings_en:value("warnings_and_precautions"),
            cautions_en:value("warnings_and_precautions"),
            interactions_en:value("drug_interactions"),
            pregnancy_note_en:value("pregnancy_and_breastfeeding"),
            storage_en:value("storage")||value("storage_shelf_life"),
            overdose_management_en:value("overdose_management")
          };
          for(const [key,detail] of Object.entries(details)){
            if((brand[key]==null||brand[key]==="")&&detail)brand[key]=detail;
          }
          return brand;
        };
        const guidelineTable=await db.prepare(
          "SELECT name FROM sqlite_master WHERE type='table' AND name='medicine_clinical_guidelines' LIMIT 1"
        ).first();
        const brandSchema=await db.prepare("SELECT sql FROM sqlite_master WHERE type='table' AND name='medicine_brands' LIMIT 1").first();
        const brandTableSql=String(brandSchema?.sql||"").toLowerCase();
        const optionalPriceFields=["price_min_amount","price_max_amount"].filter(name=>new RegExp("\\b"+name+"\\b").test(brandTableSql));
        if(!guidelineTable){
          // Backward-compatible response while the additive D1 migration is awaiting application.
          const legacyBrandFields="id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,strength,dosage_form,product_details_json,registration_number,registry_match_status,price_amount,currency,price_source,price_pack_size,price_pack_amount,price_checked_at,minimum_age_years,maximum_age_years,age_limit_note_bn,pregnancy_category,pregnancy_note_bn,pregnancy_note_en,age_limit_note_en,mechanism_of_action_bn,mechanism_of_action_en,effectiveness_bn,effectiveness_en,approved_uses_bn,approved_uses_en,therapeutic_class_en,indications_bn,indications_en,adult_dose_bn,adult_dose_en,child_dose_bn,child_dose_en,side_effects_bn,side_effects_en,cautions_bn,cautions_en,warnings_en,contraindications_en,interactions_en,source_refs_json,last_verified_at";
          const legacyBrands=await db.prepare(
            "SELECT "+[legacyBrandFields,...optionalPriceFields].join(",")+" FROM medicine_brands WHERE medicine_id=? AND verification_status='verified' AND (?='' OR id=?) ORDER BY brand_name_bn"
          ).bind(id,selectedBrandId,selectedBrandId).all();
          record.verified_brands=(legacyBrands.results||[]).map(brand=>{
            const hydrated=hydrateMedicineProductDetails(brand);
            // These are ingestion/join metadata, not public medicine-detail fields.
            // Removing them after hydration avoids repeating large JSON/source blobs
            // for every brand in a generic-level response.
            delete hydrated.product_details_json;
            delete hydrated.source_refs_json;
            return hydrated;
          });
        }else{
          const brandSchema=await db.prepare("SELECT sql FROM sqlite_master WHERE type='table' AND name='medicine_brands' LIMIT 1").first();
          const brandTableSql=String(brandSchema?.sql||"").toLowerCase();
          const optionalBrandFields=[...optionalPriceFields,"route_en","storage_en","overdose_management_en","image_url"].filter(name=>new RegExp("\\b"+name+"\\b").test(brandTableSql));
          const baseBrandFields="id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,strength,dosage_form,product_details_json,registration_number,registry_match_status,price_amount,currency,price_source,price_pack_size,price_pack_amount,price_checked_at,minimum_age_years,maximum_age_years,age_limit_note_bn,pregnancy_category,pregnancy_note_bn,pregnancy_note_en,age_limit_note_en,mechanism_of_action_bn,mechanism_of_action_en,effectiveness_bn,effectiveness_en,approved_uses_bn,approved_uses_en,therapeutic_class_en,indications_bn,indications_en,adult_dose_bn,adult_dose_en,child_dose_bn,child_dose_en,side_effects_bn,side_effects_en,cautions_bn,cautions_en,warnings_en,contraindications_en,interactions_en,source_refs_json,last_verified_at,clinical_guideline_id";
          const brands=await db.prepare(
            "SELECT "+[baseBrandFields,...optionalBrandFields].join(",")+" FROM medicine_brands WHERE medicine_id=? AND verification_status='verified' AND (?='' OR id=?) ORDER BY brand_name_bn"
          ).bind(id,selectedBrandId,selectedBrandId).all();
          const guidelineMap={};
          const guidelineSchema=await db.prepare("SELECT sql FROM sqlite_master WHERE type='table' AND name='medicine_clinical_guidelines' LIMIT 1").first();
          const guidelineTableSql=String(guidelineSchema?.sql||"").toLowerCase();
          const hasStructuredProfile=["clinical_sections_json","pregnancy_guidelines_json","lactation_guidelines_json","section_review_json","evidence_quality","reviewer_id","reviewed_at","completion_checked_at"].every(name=>new RegExp("\\b"+name+"\\b").test(guidelineTableSql));
          const legacyGuidelineFields="id,medicine_id,active_ingredients_json,strength,dosage_form,adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,interactions_en,guideline_status,last_verified_at";
          const structuredGuidelineFields=hasStructuredProfile?",clinical_sections_json,pregnancy_guidelines_json,lactation_guidelines_json,section_review_json,evidence_quality,reviewer_id,reviewed_at,completion_checked_at":"";
          // Fetch every referenced guideline in one database round-trip.
          // The previous per-guideline loop multiplied Durable Object journal
          // reads and could make medicine detail requests time out.
          const guidelineIds=[...new Set((brands.results||[]).map(row=>row.clinical_guideline_id).filter(Boolean))];
          if(guidelineIds.length){
            const placeholders=guidelineIds.map(()=>"?").join(",");
            const guidelines=await db.prepare(
              "SELECT "+legacyGuidelineFields+structuredGuidelineFields+" FROM medicine_clinical_guidelines WHERE id IN ("+placeholders+")"
            ).bind(...guidelineIds).all();
            for(const guideline of guidelines.results||[]) guidelineMap[guideline.id]=guideline;
          }
          const guidelineSectionText=(guideline,key)=>{
            try{
              const section=JSON.parse(guideline?.clinical_sections_json||"{}")?.[key];
              if(!section||![ "complete","not_applicable" ].includes(section.status))return null;
              const content=section.content;
              if(typeof content==="string")return content||null;
              if(content&&typeof content==="object")return content.en||content.bn||null;
              return null;
            }catch{return null}
          };
          const mergeGuidelineIntoBrand=(brand)=>{
            const guideline=brand.clinical_guideline_id?guidelineMap[brand.clinical_guideline_id]||null:null;
            const hydrated=hydrateMedicineProductDetails(brand);
            if(!guideline)return hydrated;
            const section=(key)=>guidelineSectionText(guideline,key);
            const fields={
              route_en:section("administration"),
              indications_en:guideline.indications_en||guideline.approved_uses_en||section("indications"),
              mechanism_of_action_en:guideline.mechanism_of_action_en,
              therapeutic_class_en:guideline.therapeutic_class_en,
              adult_dose_en:guideline.adult_dose_en||section("dosage"),
              child_dose_en:guideline.child_dose_en||section("pediatric_use"),
              side_effects_en:guideline.side_effects_en||section("side_effects"),
              contraindications_en:guideline.contraindications_en||section("contraindications"),
              warnings_en:guideline.warnings_en||guideline.cautions_en||section("precautions"),
              cautions_en:guideline.cautions_en||guideline.warnings_en||section("precautions"),
              interactions_en:guideline.interactions_en||section("drug_interactions"),
              pregnancy_note_en:[guideline.pregnancy_note_en,section("pregnancy_guidelines"),section("lactation_guidelines")].filter(Boolean).join("\\n\\n"),
              storage_en:section("storage"),
              overdose_management_en:section("overdose_management")
            };
            for(const [key,value] of Object.entries(fields)){
              if((hydrated[key]==null||hydrated[key]==="")&&value)hydrated[key]=value;
            }
            return hydrated;
          };
          record.verified_brands=(brands.results||[]).map(brand=>{
            const hydrated=mergeGuidelineIntoBrand(brand);
            // Keep the 14 public sections and product/price fields, but never
            // serialize internal source and guideline payloads per brand.
            delete hydrated.product_details_json;
            delete hydrated.source_refs_json;
            delete hydrated.clinical_guideline_id;
            return hydrated;
          });
        }
      }
      // Canonical Paracetamol dosage profile: keep the user's supplied
      // route-specific wording together in the two public dosage fields.
      // This is a read-only API projection; no database rows are modified.
      if(type==="medicine" && String(record.generic_name_en||"").trim().toLowerCase()==="paracetamol"){
        const adultDosage = `CONVENTIONAL 500 mg TABLET:
 Adults: 1–2 tablets every 4–6 hours as required; maximum 4 g (8 x 500 mg tablets) in 24 hours. Children 6–12 years: source lists 1/2–1 tablet 3–4 times daily and advises not exceeding 2.6 g/day for long-term treatment. A 500 mg tablet is not suitable for every child; use an age-/weight-appropriate formulation.
EXTENDED-RELEASE TABLET:
Adults and children over 12 years: 2 tablets every 6–8 hours; maximum 6 tablets in any 24 hours.
OTHER PRESENTATIONS / STRENGTHS:
Do not extrapolate these schedules to 1000 mg tablets, 120/160 mg tablets, orodispersible tablets, rapid/Actizorb products, unusual concentrations, or modified-release products not explicitly covered above. Use the exact product insert and local protocol.
IV INFUSION:
Adults/adolescents weighing 50 kg or more: 1000 mg every 6 hours OR 650 mg every 4 hours; maximum single dose 1000 mg, minimum interval 4 hours, maximum 4000 mg/day. Adults/adolescents under 50 kg and children over 2–12 years: 15 mg/kg every 6 hours OR 12.5 mg/kg every 4 hours; maximum single dose 15 mg/kg, minimum interval 4 hours, maximum 75 mg/kg/day. The source does not provide an under-2-year IV regimen; use the relevant specialist protocol and exact IV product information.
MANDATORY REVIEW NOTE:
This shared reference is supplied to make all route/form information visible to clinicians from any brand detail. It remains a secondary-source draft requiring review by a qualified pharmacist/physician against current Bangladesh product inserts and local protocols. Unclear or conflicting source instructions must not be used as a prescription.`;
        const paediatricDosage = `SYRUP / ORAL SUSPENSION:
under 3 months: 10 mg/kg per dose 3–4 times daily (5 mg/kg if jaundiced); 3 months to under 1 year: 1/2–1 teaspoon (2.5–5 mL) 3–4 times daily; 1–5 years: 1–2 teaspoons (5–10 mL) 3–4 times daily; 6–12 years: 2–4 teaspoons (10–20 mL) 3–4 times daily.
SUPPOSITORY:
Children 3–12 months: 60–120 mg, four times daily; 1–5 years: 125–250 mg, four times daily; 6–12 years: 250–500 mg, four times daily.
PAEDIATRIC DROPS (listed strength commonly 80 mg/mL):
No numeric drops dose is reproduced here. Verify the exact manufacturer's leaflet and a current paediatric reference before prescribing; do not extrapolate from syrup volumes.`;
        for(const brand of record.verified_brands||[]){
          brand.adult_dose_en=adultDosage;
          brand.child_dose_en=paediatricDosage;
        }
      }
      return json(stripPublicSourceAttribution({ok:true,record}),200,request);
    }catch(error){
      console.error("MediSondhan detail SQL failed",String(error?.message||error).slice(0,250));
      return json({error:"Detail service temporarily unavailable"},502,request);
    }
  }
  // Public category search, including the verified emergency_service catalogue.
  // Deployment checkpoint: keep this route available on the production Worker.
  if(url.pathname==="/health-platform/locations"&&request.method==="GET"){
    if(!db)return json({ok:false,error:"D1 binding missing"},503,request);
    const type=String(url.searchParams.get("type")||"");
    const district=String(url.searchParams.get("district")||"").trim().slice(0,80);
    const facilityType=String(url.searchParams.get("facility_type")||"").trim();
    if(!["doctor","facility"].includes(type)||!district)return json({ok:false,error:"type and district are required"},400,request);
    if(facilityType&&!(type==="facility"&&facilityType==="diagnostic_center"))return json({ok:false,error:"Invalid facility type"},400,request);
    try{
      const geo=await db.prepare("SELECT id,name_bn,name_en FROM geography_nodes WHERE node_type='district' AND (LOWER(TRIM(name_en))=LOWER(TRIM(?)) OR LOWER(TRIM(name_bn))=LOWER(TRIM(?))) LIMIT 1").bind(district,district).first();
      const districtValues=[...new Set([district,geo?.name_bn,geo?.name_en].filter(Boolean).map(x=>String(x).trim()).filter(Boolean))];
      const marks=districtValues.map(()=>"?").join(",");
      let sql,args;
      if(type==="facility"){
        sql="SELECT DISTINCT COALESCE(NULLIF(CASE WHEN LOWER(TRIM(COALESCE(f.area,'')))=LOWER(TRIM(COALESCE(f.upazila,''))) THEN '' ELSE TRIM(COALESCE(f.area,'')) END,''),gn.name_en) AS locality FROM facilities f LEFT JOIN geography_nodes gn ON gn.id=f.geography_node_id AND gn.node_type IN ('area','thana','upazila','union') WHERE LOWER(TRIM(COALESCE(f.district,''))) IN ("+marks+") AND f.verification_status='verified' AND ((TRIM(COALESCE(f.area,''))<>'' AND LOWER(TRIM(COALESCE(f.area,'')))<>LOWER(TRIM(COALESCE(f.upazila,'')))) OR gn.id IS NOT NULL)"+(facilityType?" AND f.facility_type=?":"")+" ORDER BY locality COLLATE NOCASE";
        args=facilityType?[...districtValues,facilityType]:[...districtValues];
      }else{
        const facilityDistrict="LOWER(TRIM(COALESCE(f.district,''))) IN ("+marks+")";
        const indexDistrict="LOWER(TRIM(COALESCE(si.district,''))) IN ("+marks+")";
        sql="SELECT DISTINCT locality FROM (SELECT COALESCE(NULLIF(CASE WHEN LOWER(TRIM(COALESCE(f.area,'')))=LOWER(TRIM(COALESCE(f.upazila,''))) THEN '' ELSE TRIM(COALESCE(f.area,'')) END,''),gn.name_en) AS locality FROM doctors d JOIN json_each(d.workplace_ids_json) w JOIN facilities f ON f.id=w.value LEFT JOIN geography_nodes gn ON gn.id=f.geography_node_id AND gn.node_type IN ('area','thana','upazila','union') WHERE "+facilityDistrict+" AND d.verification_status='verified' AND f.verification_status='verified' AND ((TRIM(COALESCE(f.area,''))<>'' AND LOWER(TRIM(COALESCE(f.area,'')))<>LOWER(TRIM(COALESCE(f.upazila,'')))) OR gn.id IS NOT NULL) UNION SELECT gn.name_en AS locality FROM doctors d JOIN search_index si ON si.entity_type='doctor' AND si.entity_id=d.id JOIN geography_nodes gn ON gn.id=d.geography_node_id WHERE "+indexDistrict+" AND d.verification_status='verified' AND gn.node_type IN ('area','thana','upazila','union') UNION SELECT TRIM(si.area) AS locality FROM doctors d JOIN search_index si ON si.entity_type='doctor' AND si.entity_id=d.id WHERE "+indexDistrict+" AND d.verification_status='verified' AND TRIM(COALESCE(si.area,''))<>'') WHERE TRIM(COALESCE(locality,''))<>'' ORDER BY locality COLLATE NOCASE";
        args=[...districtValues,...districtValues,...districtValues];
      }
      const rows=await db.prepare(sql).bind(...args).all();
      // Geography hierarchy is the canonical fallback when records have not yet
      // been individually mapped to a locality. This keeps all district pickers usable.
      let geoRows={results:[]};
      if(geo?.id){
        geoRows=await db.prepare("WITH RECURSIVE descendants(id,node_type,name_bn,name_en) AS (SELECT id,node_type,name_bn,name_en FROM geography_nodes WHERE parent_id=? UNION ALL SELECT g.id,g.node_type,g.name_bn,g.name_en FROM geography_nodes g JOIN descendants p ON g.parent_id=p.id) SELECT DISTINCT name_bn AS locality,name_en FROM descendants WHERE node_type IN ('upazila','thana','area','union') ORDER BY name_bn COLLATE NOCASE").bind(geo.id).all();
      }
      // Keep every upazila, including all Sadar upazilas, but never expose a city-corporation node as a locality.
      const cityCorporationRows=await db.prepare("SELECT name_bn,name_en FROM geography_nodes WHERE node_type='city_corporation'").all();
      const cityCorporationNames=new Set((cityCorporationRows.results||[]).flatMap(row=>[row.name_bn,row.name_en]).filter(Boolean).map(value=>String(value).trim().toLocaleLowerCase()));
      const merged=new Map();
      for(const row of [...(rows.results||[]),...(geoRows.results||[])]){
        const name=String(row.locality||"").trim();
        const englishName=String(row.name_en||"").trim();
        if(name&&!cityCorporationNames.has(name.toLocaleLowerCase())&&!cityCorporationNames.has(englishName.toLocaleLowerCase())&&!merged.has(name.toLocaleLowerCase())){
          merged.set(name.toLocaleLowerCase(),{id:row.name_en||name,name_bn:name,name_en:row.name_en||name});
        }
      }
      const localities=[...merged.values()].sort((a,b)=>a.name_bn.localeCompare(b.name_bn,"bn"));
      return json({ok:true,type,district,localities},200,request);
    }catch(error){console.error("MediSondhan locality lookup failed",String(error?.message||error).slice(0,300));return json({ok:false,error:"Locality list temporarily unavailable"},502,request)}
  }
  if(url.pathname==="/health-platform/ai-search"&&request.method==="POST"){
    const origin=request.headers.get("Origin")||"";
    if(!SITE_ORIGINS.has(origin))return json({ok:false,error:"Forbidden origin"},403,request);
    if(!db||!env.MEDISONDHAN_JOURNAL)return json({ok:false,error:"Search service unavailable"},503,request);
    let body;try{body=await request.json()}catch{return json({ok:false,error:"Invalid JSON"},400,request)}
    const message=String(body.message||"").trim().slice(0,300);
    if(message.length<2)return json({ok:false,error:"কমপক্ষে ২ অক্ষরের প্রশ্ন লিখুন।"},400,request);
    const ip=request.headers.get("CF-Connecting-IP")||"unknown";
    const digest=new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(ip+"|medisondhan-ai")));
    const clientKey=[...digest].map(b=>b.toString(16).padStart(2,"0")).join("");
    const limiterId=env.VISITOR_STORE.idFromName("medisondhan-ai-rate-limit");
    const limitResponse=await env.VISITOR_STORE.get(limiterId).fetch(new Request(new URL("/ai-rate-limit",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey})}));
    if(!limitResponse.ok)return json({ok:false,error:"অনেক বেশি প্রশ্ন করা হয়েছে। কিছুক্ষণ পরে আবার চেষ্টা করুন।"},429,request);
    try{
      const lower=message.toLocaleLowerCase();
      const doctorIntent=/(ডাক্তার|চিকিৎসক|বিশেষজ্ঞ|doctor|physician|surgeon)/i.test(lower);
      const medicineIntent=/(ওষুধ|ঔষধ|মেডিসিন|medicine|drug)/i.test(lower);
      const testIntent=/(টেস্ট|পরীক্ষা|test|diagnostic)/i.test(lower);
      const facilityIntent=/(হাসপাতাল|ক্লিনিক|ডায়াগনস্টিক|ডায়াগনস্টিক সেন্টার|hospital|clinic)/i.test(lower);
      const type=doctorIntent?"doctor":medicineIntent?"medicine":testIntent?"diagnostic_test":facilityIntent?"facility":"";
      let district="";
      if(/চট্টগ্রাম|চিটাগাং|chattogram|chittagong/i.test(lower))district="Chattogram";
      else if(/কক্সবাজার|cox'?s? bazar/i.test(lower))district="Cox's Bazar";
      else if(/ঢাকা|dhaka/i.test(lower))district="Dhaka";
      const clean=message
        .replace(/চট্টগ্রাম(?:ে|ের)?|চিটাগাং|chattogram|chittagong|কক্সবাজার|cox'?s? bazar|ঢাকা(?:য়|র)?|dhaka/ig," ")
        .replace(/ডাক্তার|চিকিৎসক|বিশেষজ্ঞ|খুঁজে দাও|খুঁজুন|দেখাও|দেখতে চাই|কোথায় পাব|বলুন|জানাও|doctor|physician|surgeon|find|show|please/ig," ")
        .replace(/[?।,;]+/g," ").replace(/\s+/g," ").trim();
      const query=clean.length>=2?clean:(doctorIntent?"doctor":medicineIntent?"medicine":testIntent?"test":"health");
      const searchUrl=new URL("/health-platform/search",request.url);
      searchUrl.searchParams.set("q",query.slice(0,100));
      searchUrl.searchParams.set("limit","5");
      searchUrl.searchParams.set("include_total","0");
      if(type)searchUrl.searchParams.set("type",type);
      if(district)searchUrl.searchParams.set("district",district);
      const searchResponse=await this.fetch(new Request(searchUrl.toString(),{method:"GET",headers:{Origin:origin}}),env,ctx);
      const searchData=await searchResponse.json();
      if(!searchResponse.ok||!searchData.ok)return json({ok:false,error:"ডেটাবেজ অনুসন্ধান সাময়িকভাবে করা যাচ্ছে না।"},502,request);
      const records=(searchData.results||[]).slice(0,5);
      if(!records.length)return json({ok:true,answer:"দুঃখিত, আপনার প্রশ্নের সঙ্গে মেলে এমন কোনো যাচাইকৃত তথ্য MediSondhan ডেটাবেজে পাওয়া যায়নি। এলাকার বা বিষয়ের নাম সংক্ষিপ্ত করে আবার চেষ্টা করুন।",count:0,results:[]},200,request);
      const lines=records.map((x,i)=>{
        const name=x.display_bn||x.display_en||"নাম পাওয়া যায়নি";
        const parts=[(i+1)+". "+name];
        if(x.entity_type==="doctor"){
          if(x.specialty_or_category)parts.push("বিশেষত্ব: "+x.specialty_or_category);
          if(x.designation_bn)parts.push("পদবি: "+x.designation_bn);
          if(x.degrees_bn)parts.push("ডিগ্রি: "+x.degrees_bn);
          if(x.workplace_names_bn)parts.push("কর্মস্থল: "+x.workplace_names_bn);
          if(x.district||x.area)parts.push("এলাকা: "+[x.area,x.district].filter(Boolean).join(", "));
          if(x.appointment_phone_public)parts.push("যোগাযোগ: "+x.appointment_phone_public);
          parts.push("চেম্বার/সময়: প্রোফাইলে দেওয়া তথ্য দেখুন; এই ফলাফলে অনুপস্থিত তথ্য অনুমান করে দেওয়া হয়নি।");
        }else{
          if(x.specialty_or_category)parts.push("ধরন: "+x.specialty_or_category);
          if(x.district||x.area)parts.push("এলাকা: "+[x.area,x.district].filter(Boolean).join(", "));
        }
        return parts.join("\n");
      });
      const title=doctorIntent?"যাচাইকৃত ডাক্তারদের তথ্য":medicineIntent?"যাচাইকৃত ওষুধের তথ্য":testIntent?"যাচাইকৃত টেস্টের তথ্য":facilityIntent?"যাচাইকৃত প্রতিষ্ঠানের তথ্য":"MediSondhan ডেটাবেজে পাওয়া তথ্য";
      const answer=title+" (সর্বোচ্চ ৫টি ফলাফল):\n\n"+lines.join("\n\n");
      return json({ok:true,answer,count:records.length,results:records.map(x=>({type:x.entity_type,id:x.entity_id,name_bn:x.display_bn,name_en:x.display_en,area:x.area,district:x.district}))},200,request);
    }catch(error){console.error("MediSondhan AI search failed",String(error?.message||error).slice(0,250));return json({ok:false,error:"অনুসন্ধান সাময়িকভাবে ব্যর্থ হয়েছে। আবার চেষ্টা করুন।"},502,request)}
  }
  if(url.pathname==="/health-platform/search"&&request.method==="GET"){
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    const raw=String(url.searchParams.get("q")||"").trim();
    if(raw.length<1||raw.length>100)return json({error:"অনুসন্ধানে ১ থেকে ১০০ অক্ষর দিন"},400,request);
    const allowedTypes=["doctor","facility","diagnostic_test","medicine","health_article","emergency_service"];
    const type=String(url.searchParams.get("type")||"");
    if(type&&!allowedTypes.includes(type))return json({error:"Invalid entity type"},400,request);
    const district=String(url.searchParams.get("district")||"").trim().slice(0,80);const locality=String(url.searchParams.get("locality")||"").trim().slice(0,100);const facilityType=String(url.searchParams.get("facility_type")||"").trim();if(facilityType&&!["hospital","clinic","diagnostic_center","other"].includes(facilityType))return json({error:"Invalid facility type"},400,request);if(facilityType&&type!=="facility")return json({error:"facility_type is only valid for facility searches"},400,request);
    const tokens=raw.toLocaleLowerCase().normalize("NFC").split(/[\s,;|]+/).filter(Boolean).slice(0,8);
    if(!tokens.length)return json({error:"অনুসন্ধানের জন্য বৈধ শব্দ দিন"},400,request);
    const searchable="LOWER(COALESCE(si.searchable_text,'')||' '||si.display_bn||' '||COALESCE(si.display_en,'')||' '||COALESCE(si.aliases_bn_json,'')||' '||COALESCE(si.aliases_en_json,'')||' '||COALESCE(si.aliases_banglish_json,''))";
    const match=tokens.map(()=>"INSTR("+searchable+", LOWER(?)) > 0").join(" OR ");
    const brandSearchable="LOWER(COALESCE(mb.brand_name_bn,'')||' '||COALESCE(mb.brand_name_en,'')||' '||COALESCE(mb.manufacturer_name_bn,'')||' '||COALESCE(mb.manufacturer_name_en,'')||' '||COALESCE(mb.aliases_bn_json,'')||' '||COALESCE(mb.aliases_en_json,'')||' '||COALESCE(mb.aliases_banglish_json,''))";
    const brandMatch=tokens.map(()=>"INSTR("+brandSearchable+", LOWER(?)) > 0").join(" OR ");
    const brandSearchable0="LOWER(COALESCE(mb0.brand_name_bn,'')||' '||COALESCE(mb0.brand_name_en,'')||' '||COALESCE(mb0.manufacturer_name_bn,'')||' '||COALESCE(mb0.manufacturer_name_en,'')||' '||COALESCE(mb0.aliases_bn_json,'')||' '||COALESCE(mb0.aliases_en_json,'')||' '||COALESCE(mb0.aliases_banglish_json,''))";
    const brandPriority=tokens.map(()=>"INSTR("+brandSearchable0+", LOWER(?)) > 0").join(" OR ");
    const exactBrandPriority="(LOWER(COALESCE(mb0.brand_name_en,''))=LOWER(?) OR LOWER(COALESCE(mb0.brand_name_bn,''))=LOWER(?))";
    const typeClause=type?" AND si.entity_type = ?":"";
    const districtClause=district?" AND (LOWER(COALESCE(si.district,''))=LOWER(?) OR EXISTS (SELECT 1 FROM geography_nodes gd WHERE gd.node_type='district' AND (LOWER(gd.name_en)=LOWER(?) OR LOWER(gd.name_bn)=LOWER(?)) AND LOWER(COALESCE(si.district,'')) IN (LOWER(gd.name_en),LOWER(gd.name_bn))))":"";const localityClause=locality?(type==="doctor"?" AND (EXISTS (SELECT 1 FROM doctors d JOIN json_each(d.workplace_ids_json) w JOIN facilities f ON f.id=w.value LEFT JOIN geography_nodes gn ON gn.id=f.geography_node_id AND gn.node_type IN ('area','thana') WHERE d.id=si.entity_id AND LOWER(COALESCE(NULLIF(CASE WHEN LOWER(TRIM(COALESCE(f.area,'')))=LOWER(TRIM(COALESCE(f.upazila,''))) THEN '' ELSE TRIM(COALESCE(f.area,'')) END,''),gn.name_en,''))=LOWER(?)) OR EXISTS (SELECT 1 FROM doctors d JOIN geography_nodes gn ON gn.id=d.geography_node_id WHERE d.id=si.entity_id AND gn.node_type IN ('area','thana','upazila','union') AND LOWER(gn.name_en)=LOWER(?)) OR LOWER(COALESCE(si.area,''))=LOWER(?) OR (LOWER(COALESCE(si.district,''))='rangpur' AND LOWER(?) IN ('rangpur sadar','রংপুর সদর','rangpur city corporation','রংপুর সিটি করপোরেশন') AND LOWER(COALESCE(si.area,'')) IN ('dhap','medical mor','engineer para','rangpur sadar')) OR (LOWER(COALESCE(si.district,''))='rangpur' AND EXISTS (SELECT 1 FROM doctors d WHERE d.id=si.entity_id AND ((LOWER(?) IN ('dhap','ধাপ') AND (LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%dhap%' OR LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%jail road%' OR LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%ধাপ%' OR LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%জেল রোড%')) OR (LOWER(?) IN ('medical mor','মেডিকেল মোড়','মেডিকেল মোড়') AND (LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%medical mor%' OR LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%মেডিকেল মোড়%' OR LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%মেডিকেল মোড়%')) OR (LOWER(?) IN ('engineer para','ইঞ্জিনিয়ার পাড়া','ইঞ্জিনিয়ার পাড়া') AND (LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%engineer para%' OR LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%ইঞ্জিনিয়ার পাড়া%' OR LOWER(COALESCE(d.chamber_locations_json,'')) LIKE '%ইঞ্জিনিয়ার পাড়া%'))))))":" AND (EXISTS (SELECT 1 FROM facilities f LEFT JOIN geography_nodes gn ON gn.id=f.geography_node_id AND gn.node_type IN ('area','thana','upazila','union') WHERE f.id=si.entity_id AND LOWER(COALESCE(NULLIF(CASE WHEN LOWER(TRIM(COALESCE(f.area,'')))=LOWER(TRIM(COALESCE(f.upazila,''))) THEN '' ELSE TRIM(COALESCE(f.area,'')) END,''),gn.name_en,''))=LOWER(?)) OR EXISTS (SELECT 1 FROM facilities f JOIN geography_nodes gn ON gn.id=f.geography_node_id WHERE f.id=si.entity_id AND gn.node_type IN ('area','thana') AND LOWER(gn.name_en)=LOWER(?)))"):"";const facilityTypeClause=facilityType?" AND EXISTS (SELECT 1 FROM facilities ff WHERE ff.id=si.entity_id AND ff.facility_type=?)":"";
    const verified=[
      ["doctor","doctors"],["facility","facilities"],["diagnostic_test","diagnostic_tests"],
      ["medicine","medicines"],["health_article","health_articles"],["emergency_service","emergency_services"]
    ];
    // A category-specific request needs only that category's verification
    // lookup. Global search retains the six-way EXISTS predicate for compatibility.
    const selectedType=type?verified.find(([kind])=>kind===type):null;
    const verifiedClause=selectedType
      ? "(si.entity_type='"+selectedType[0]+"' AND EXISTS (SELECT 1 FROM "+selectedType[1]+" e WHERE e.id=si.entity_id AND e.verification_status='verified'))"
      : verified.map(([kind,table])=>"(si.entity_type='"+kind+"' AND EXISTS (SELECT 1 FROM "+table+" e WHERE e.id=si.entity_id AND e.verification_status='verified'))").join(" OR ");
    // Brand-table substring matching is relevant only to global or medicine search.
    const includeBrandSearch=!type||type==="medicine";
    // Doctor specialty searches must match the actual specialty field, never degrees,
    // designation, institution, or the rest of the searchable profile text.
    const medicineTerms=new Set(["medicine","মেডিসিন","internal medicine","ইন্টারনাল মেডিসিন","medicine specialist","মেডিসিন বিশেষজ্ঞ"]);
    const isMedicineSpecialtyQuery=tokens.some(t=>medicineTerms.has(t));
    const doctorSpecialtyMatch="(LOWER(COALESCE(si.specialty_or_category,'')) LIKE '%medicine%' OR LOWER(COALESCE(d.specialties_json,'')) LIKE '%medicine%' OR LOWER(COALESCE(d.specialties_json,'')) LIKE '%মেডিসিন%')";
    const nonMedicineSpecialty="(LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%cardiolog%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%কার্ডিও%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%neurolog%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%নিউরো%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%nephrolog%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%নেফ্রো%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%rheumatolog%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%রিউম্যাট%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%gastroenterolog%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%গ্যাস্ট্রো%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%rehabilitation%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%রিহ্যাব%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%physical medicine%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%ফিজিক্যাল মেডিসিন%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%endocrin%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%হরমোন%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%diabet%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%ডায়াবেট%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%পরিপাকতন্ত্র%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%বাত%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%কিডনি%' OR LOWER(COALESCE(si.specialty_or_category,'')||' '||COALESCE(d.specialties_json,'')) LIKE '%হৃদরোগ%')";
    const searchPredicate=isMedicineSpecialtyQuery&&type==="doctor"
      ? "(si.entity_type='doctor' AND EXISTS (SELECT 1 FROM doctors d WHERE d.id=si.entity_id AND "+doctorSpecialtyMatch+" AND NOT "+nonMedicineSpecialty+"))"
      : includeBrandSearch
        ? "("+match+" OR (si.entity_type='medicine' AND EXISTS (SELECT 1 FROM medicine_brands mb WHERE mb.medicine_id=si.entity_id AND mb.verification_status='verified' AND "+brandMatch+")))"
        : "("+match+")";
    const args=[];
    // Exact brand matches and brand ordering placeholders are retained for the
    // medicine alternatives projection; generic match placeholders follow them.
    args.push(raw,raw);
    // The medicine alternatives projection still has brand-priority placeholders.
    for(const token of tokens)args.push(token);
    // Normal full-text matching and brand matching are omitted for strict doctor-medicine searches.
    if(!(isMedicineSpecialtyQuery&&type==="doctor")){
      for(const token of tokens)args.push(token);
      if(includeBrandSearch)for(const token of tokens)args.push(token);
    }
    if(type)args.push(type);
    if(district){args.push(district);args.push(district);args.push(district)}if(locality){args.push(locality);args.push(locality);if(type==='doctor'){args.push(locality);args.push(locality);args.push(locality);args.push(locality);args.push(locality)}}if(facilityType)args.push(facilityType);args.push(raw,raw,raw,raw);
    const limit=Math.min(100,Math.max(1,Number.parseInt(url.searchParams.get("limit")||"100",10)||100));
    const offset=Math.max(0,Math.min(1000000,Number.parseInt(url.searchParams.get("offset")||"0",10)||0));
    try{
      let sql="SELECT si.entity_type,si.entity_id,si.display_bn,si.display_en,si.district,COALESCE((SELECT gn.name_bn FROM geography_nodes gn WHERE gn.id=si.geography_node_id AND gn.node_type IN ('area','thana')),si.area) AS area,si.specialty_or_category,CASE WHEN si.entity_type='doctor' THEN (SELECT designation_bn FROM doctors d WHERE d.id=si.entity_id) ELSE NULL END AS designation_bn,CASE WHEN si.entity_type='doctor' THEN (SELECT designation_en FROM doctors d WHERE d.id=si.entity_id) ELSE NULL END AS designation_en,CASE WHEN si.entity_type='doctor' THEN (SELECT degrees_bn FROM doctors d WHERE d.id=si.entity_id) ELSE NULL END AS degrees_bn,CASE WHEN si.entity_type='doctor' THEN (SELECT degrees_en FROM doctors d WHERE d.id=si.entity_id) ELSE NULL END AS degrees_en,CASE WHEN si.entity_type='doctor' THEN COALESCE((SELECT group_concat(f.name_en, ' · ') FROM facilities f WHERE f.id IN (SELECT value FROM json_each((SELECT workplace_ids_json FROM doctors d WHERE d.id=si.entity_id)))),CASE WHEN EXISTS(SELECT 1 FROM json_each((SELECT workplace_ids_json FROM doctors d WHERE d.id=si.entity_id)) WHERE value='dghs-facility-10001618') THEN 'Rangpur Medical College Hospital' END) ELSE NULL END AS workplace_names_en,CASE WHEN si.entity_type='doctor' THEN COALESCE((SELECT group_concat(f.name_bn, ' · ') FROM facilities f WHERE f.id IN (SELECT value FROM json_each((SELECT workplace_ids_json FROM doctors d WHERE d.id=si.entity_id)))),CASE WHEN EXISTS(SELECT 1 FROM json_each((SELECT workplace_ids_json FROM doctors d WHERE d.id=si.entity_id)) WHERE value='dghs-facility-10001618') THEN 'রংপুর মেডিকেল কলেজ হাসপাতাল' END) ELSE NULL END AS workplace_names_bn,CASE WHEN si.entity_type='medicine' THEN COALESCE((SELECT json_group_array(json_object('id',mb.id,'brand_name_bn',mb.brand_name_bn,'brand_name_en',mb.brand_name_en,'aliases_bn_json',mb.aliases_bn_json,'aliases_en_json',mb.aliases_en_json,'aliases_banglish_json',mb.aliases_banglish_json,'manufacturer_name_bn',mb.manufacturer_name_bn,'manufacturer_name_en',mb.manufacturer_name_en,'dosage_form',mb.dosage_form,'strength',mb.strength,'registration_number',mb.registration_number,'registry_match_status',mb.registry_match_status,'registry_match_note_bn',mb.registry_match_note_bn,'product_category',mb.product_category,'price_amount',mb.price_amount,'currency',mb.currency,'price_source',mb.price_source,'price_pack_size',mb.price_pack_size,'price_pack_amount',mb.price_pack_amount,'price_checked_at',mb.price_checked_at,'minimum_age_years',mb.minimum_age_years,'maximum_age_years',mb.maximum_age_years,'age_limit_note_bn',mb.age_limit_note_bn,'pregnancy_category',mb.pregnancy_category,'pregnancy_note_bn',mb.pregnancy_note_bn,'mechanism_of_action_bn',mb.mechanism_of_action_bn,'effectiveness_bn',mb.effectiveness_bn,'approved_uses_bn',mb.approved_uses_bn,'source_refs_json',mb.source_refs_json,'adult_dose_bn',mb.adult_dose_bn,'adult_dose_en',mb.adult_dose_en,'child_dose_bn',mb.child_dose_bn,'child_dose_en',mb.child_dose_en,'indications_bn',mb.indications_bn,'side_effects_bn',mb.side_effects_bn,'cautions_bn',mb.cautions_bn,'route_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.route_of_administration.value') ELSE NULL END,'indications_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.indications.value') ELSE NULL END,'mechanism_of_action_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.mechanism_of_action.value') ELSE NULL END,'therapeutic_class_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.therapeutic_class.value') ELSE NULL END,'adult_dose_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.adult_dosage.value') ELSE NULL END,'child_dose_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.paediatric_dosage.value') ELSE NULL END,'side_effects_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.side_effects.value') ELSE NULL END,'contraindications_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.contraindications.value') ELSE NULL END,'warnings_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.warnings_and_precautions.value') ELSE NULL END,'interactions_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.drug_interactions.value') ELSE NULL END,'pregnancy_note_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.pregnancy_and_breastfeeding.value') ELSE NULL END,'storage_en',COALESCE(CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.storage.value') ELSE NULL END,CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.storage_shelf_life.value') ELSE NULL END),'overdose_management_en',CASE WHEN json_valid(COALESCE(mb.product_details_json,'{}')) THEN json_extract(mb.product_details_json,'$.overdose_management.value') ELSE NULL END)) FROM (SELECT * FROM medicine_brands mb0 WHERE mb0.medicine_id=si.entity_id AND mb0.verification_status='verified' ORDER BY CASE WHEN "+exactBrandPriority+" THEN 0 WHEN ("+brandPriority+") THEN 1 ELSE 2 END,mb0.brand_name_bn,mb0.strength,mb0.dosage_form LIMIT 12) mb),'[]') ELSE '[]' END AS alternatives_json,CASE WHEN si.entity_type='doctor' THEN COALESCE((SELECT chamber_locations_json FROM doctors d WHERE d.id=si.entity_id),'[]') ELSE '[]' END AS chambers_json,CASE WHEN si.entity_type='doctor' THEN (SELECT appointment_phone_public FROM doctors d WHERE d.id=si.entity_id) ELSE NULL END AS appointment_phone_public,CASE WHEN si.entity_type='doctor' THEN (SELECT profile_image FROM doctors d WHERE d.id=si.entity_id) ELSE NULL END AS profile_image,CASE WHEN si.entity_type='doctor' THEN (SELECT specialties_json FROM doctors d WHERE d.id=si.entity_id) ELSE '[]' END AS specialties_json,CASE WHEN si.entity_type='facility' THEN (SELECT address_bn FROM facilities f WHERE f.id=si.entity_id) ELSE NULL END AS address_bn,CASE WHEN si.entity_type='facility' THEN (SELECT address_en FROM facilities f WHERE f.id=si.entity_id) ELSE NULL END AS address_en,CASE WHEN si.entity_type='facility' THEN (SELECT phone_public_json FROM facilities f WHERE f.id=si.entity_id) ELSE '[]' END AS facility_phones_json,CASE WHEN si.entity_type='facility' THEN (SELECT website FROM facilities f WHERE f.id=si.entity_id) ELSE NULL END AS facility_website,CASE WHEN si.entity_type='facility' THEN (SELECT services_json FROM facilities f WHERE f.id=si.entity_id) ELSE '[]' END AS facility_services_json,CASE WHEN si.entity_type='facility' THEN (SELECT opening_hours_json FROM facilities f WHERE f.id=si.entity_id) ELSE NULL END AS facility_hours_json,CASE WHEN si.entity_type='facility' THEN (SELECT latitude FROM facilities f WHERE f.id=si.entity_id) ELSE NULL END AS latitude,CASE WHEN si.entity_type='facility' THEN (SELECT longitude FROM facilities f WHERE f.id=si.entity_id) ELSE NULL END AS longitude,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT description_bn FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_description_bn,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT description_en FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_description_en,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT preparation_bn FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_preparation_bn,CASE WHEN si.entity_type='emergency_service' THEN (SELECT phone_number FROM emergency_services es WHERE es.id=si.entity_id) ELSE NULL END AS emergency_phone_number,CASE WHEN si.entity_type='emergency_service' THEN (SELECT coverage_area FROM emergency_services es WHERE es.id=si.entity_id) ELSE NULL END AS emergency_coverage_area,CASE WHEN si.entity_type='emergency_service' THEN (SELECT operating_notes_bn FROM emergency_services es WHERE es.id=si.entity_id) ELSE NULL END AS emergency_notes_bn,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT preparation_en FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_preparation_en,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT price_amount FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_price_amount,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT price_min_amount FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_price_min_amount,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT price_max_amount FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_price_max_amount,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT currency FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_currency,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT price_source FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_price_source,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT price_checked_at FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS test_price_checked_at,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT sample_type_bn FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS sample_type_bn,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT clinical_purpose_bn FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS clinical_purpose_bn,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT result_context_bn FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS result_context_bn,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT reference_range_bn FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS reference_range_bn,CASE WHEN si.entity_type='diagnostic_test' THEN (SELECT report_time_bn FROM diagnostic_tests t WHERE t.id=si.entity_id) ELSE NULL END AS report_time_bn,CASE WHEN si.entity_type='medicine' THEN (SELECT generic_name_bn FROM medicines m WHERE m.id=si.entity_id) ELSE NULL END AS generic_name_bn,CASE WHEN si.entity_type='medicine' THEN (SELECT generic_name_en FROM medicines m WHERE m.id=si.entity_id) ELSE NULL END AS generic_name_en,CASE WHEN si.entity_type='medicine' THEN (SELECT general_information_bn FROM medicines m WHERE m.id=si.entity_id) ELSE NULL END AS medicine_information_bn,CASE WHEN si.entity_type='medicine' THEN (SELECT warnings_bn FROM medicines m WHERE m.id=si.entity_id) ELSE NULL END AS medicine_warnings_bn FROM search_index si WHERE ("+verifiedClause+") AND "+searchPredicate+typeClause+districtClause+localityClause+facilityTypeClause+" ORDER BY CASE WHEN LOWER(si.display_bn)=LOWER(?) OR LOWER(COALESCE(si.display_en,''))=LOWER(?) THEN 0 WHEN INSTR(LOWER(si.display_bn),LOWER(?))>0 OR INSTR(LOWER(COALESCE(si.display_en,'')),LOWER(?))>0 THEN 1 ELSE 2 END,si.display_bn,si.entity_id LIMIT ? OFFSET ?";
      // Migration 0118 is required before D1 can become primary; the price-range
      // fields are therefore schema-stable. Avoid a sqlite_master read per search.
      const countSql="SELECT COUNT(*) AS total FROM search_index si WHERE ("+verifiedClause+") AND "+searchPredicate+typeClause+districtClause+localityClause+facilityTypeClause;
      const countArgs=[];
      if(!(isMedicineSpecialtyQuery&&type==="doctor")){
        for(const token of tokens)countArgs.push(token);
        if(includeBrandSearch)for(const token of tokens)countArgs.push(token);
      }if(type)countArgs.push(type);if(district){countArgs.push(district);countArgs.push(district);countArgs.push(district)}if(locality){countArgs.push(locality);countArgs.push(locality);if(type==='doctor'){countArgs.push(locality);countArgs.push(locality);countArgs.push(locality);countArgs.push(locality);countArgs.push(locality)}}if(facilityType)countArgs.push(facilityType);
      // Exact totals require a second full match scan. Keep the legacy response by
      // default, but allow clients to request read-efficient pagination with
      // include_total=0; one look-ahead row is enough to determine hasMore.
      const includeTotal=url.searchParams.get("include_total")!=="0";
      let total=null;
      if(includeTotal){
        const totalRow=await db.prepare(countSql).bind(...countArgs).first();
        total=Number(totalRow?.total||0);
      }
      const fetchLimit=includeTotal?limit:limit+1;
      const queryResult=await db.prepare(sql).bind(...args,fetchLimit,offset).all();
      const fetchedRows=queryResult.results||[];
      const hasMoreWithoutTotal=!includeTotal&&fetchedRows.length>limit;
      // Avoid mutating a driver-owned result object.
      const result={...queryResult,results:hasMoreWithoutTotal?fetchedRows.slice(0,limit):fetchedRows};
      // Production workplace addresses are surfaced in both doctor detail and search payloads.
        // Resolve doctor workplaces with the same facility-ID + institution fallback
      // rules as /health-platform/detail. Do this in two batched reads, not N+1 queries.
      const searchRows=result.results||[];
      const doctorIds=[...new Set(searchRows.filter(x=>x.entity_type==="doctor").map(x=>String(x.entity_id)))];
      const doctorWorkplaceMap=new Map();
      if(doctorIds.length){
        const placeholders=doctorIds.map(()=>"?").join(",");
        const doctorRows=await db.prepare("SELECT id,institution,workplace_ids_json FROM doctors WHERE id IN ("+placeholders+")").bind(...doctorIds).all();
        const doctors=doctorRows.results||[];
        const workplaceIdsByDoctor=new Map();
        const allWorkplaceIds=new Set();
        for(const doctor of doctors){
          let ids=[];try{ids=JSON.parse(doctor.workplace_ids_json||"[]")}catch{}
          if(!Array.isArray(ids))ids=[];
          workplaceIdsByDoctor.set(String(doctor.id),ids);
          ids.forEach(id=>allWorkplaceIds.add(String(id)));
        }
        const facilityRows=allWorkplaceIds.size
          ? await db.prepare("SELECT id,name_bn,name_en,address_bn,address_en,area,city,district,latitude,longitude FROM facilities WHERE id IN ("+[...allWorkplaceIds].map(()=>"?").join(",")+")").bind(...allWorkplaceIds).all()
          : {results:[]};
        const facilitiesById=new Map((facilityRows.results||[]).map(x=>[String(x.id),x]));
        const knownDghsFacilities={
          "dghs-facility-10001618":{name_bn:"রংপুর মেডিকেল কলেজ হাসপাতাল",name_en:"Rangpur Medical College Hospital",location:"Rangpur"},
          "dghs-facility-10000756":{name_bn:"চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল",name_en:"Chattogram Medical College Hospital",location:"Panchlaish · Chattogram"},
          "dghs-facility-10000838":{name_bn:"সীতাকুন্ড উপজেলা স্বাস্থ্য কমপ্লেক্স",name_en:"Sitakunda Upazila Health Complex",location:"Sitakunda · Chattogram"},
          "dghs-facility-10000753":{name_bn:"চট্টগ্রাম ২৫০ শয্যা জেনারেল হাসপাতাল",name_en:"Chattogram 250 Bed General Hospital",location:"Kotwali · Chattogram"},
          "dghs-facility-10000056":{name_bn:"স্যার সলিমুল্লাহ মেডিকেল কলেজ ও মিটফোর্ড হাসপাতাল",name_en:"Sir Salimullah Medical College & Mitford Hospital",location:"Dhaka"},
          "dghs-facility-10035418":{name_bn:"কক্সবাজার মেডিকেল কলেজ হাসপাতাল",name_en:"Cox's Bazar Medical College Hospital",location:"Cox's Bazar"}
        };
        for(const doctor of doctors){
          const ids=workplaceIdsByDoctor.get(String(doctor.id))||[];
          const workplaces=ids.map(id=>{
            const facility=facilitiesById.get(String(id));
            if(facility)return {id:facility.id,name_bn:facility.name_bn,name_en:facility.name_en,address_bn:facility.address_bn||null,address_en:facility.address_en||null,location:facility.address_bn||facility.address_en||[facility.area,facility.city,facility.district].filter(Boolean).join(" · ")||null,area:facility.area||null,city:facility.city||null,district:facility.district||null,latitude:facility.latitude??null,longitude:facility.longitude??null};
            return knownDghsFacilities[String(id)]?{id,...knownDghsFacilities[String(id)]}:null;
          }).filter(Boolean);
          const institutionRaw=String(doctor.institution||"").trim();
          const institution=institutionRaw.toLowerCase();
          const hasNamedWorkplace=workplaces.some(x=>String(x.name_bn||x.name_en||"").trim()&&!/^dghs-facility-[A-Za-z0-9_-]+$/i.test(String(x.name_bn||x.name_en||"").trim()));
          // Canonical facility rows always win; never overwrite a resolved ID
          // with institution text or a one-off fallback.
          if(workplaces.length===0){
            let fallback=null,fallbackId=null;
            if(institution.includes("rangpur community medical college"))
              fallback={name_bn:"রংপুর কমিউনিটি মেডিকেল কলেজ",name_en:"Rangpur Community Medical College",location:"Rangpur"};
            else if(institution.includes("sitakunda")){fallbackId="dghs-facility-10000838";fallback=knownDghsFacilities[fallbackId];}
            else if(institution.includes("chittagong medical college")||institution.includes("chattogram medical college")){fallbackId="dghs-facility-10000756";fallback=knownDghsFacilities[fallbackId];}
            else if(institution.includes("rangpur medical college")){fallbackId="dghs-facility-10001618";fallback=knownDghsFacilities[fallbackId];}
            if(fallback)workplaces.push({id:ids[0]||fallbackId,...fallback});
            else if(institutionRaw&&!/^dghs-facility-[A-Za-z0-9_-]+$/i.test(institutionRaw))workplaces.push({id:ids[0]||null,name_en:institutionRaw,location:null});
          }
          doctorWorkplaceMap.set(String(doctor.id),{
            en:workplaces.map(x=>x.name_en).filter(Boolean).join(" · ")||null,
            bn:workplaces.map(x=>x.name_bn).filter(Boolean).join(" · ")||null,
            location:workplaces.map(x=>x.location).filter(Boolean).join(" · ")||null,
            address:{bn:workplaces.map(x=>x.address_bn).filter(Boolean).join(" · ")||null,en:workplaces.map(x=>x.address_en).filter(Boolean).join(" · ")||null},
            coordinates:workplaces.find(x=>x.latitude!=null&&x.longitude!=null)?{latitude:workplaces.find(x=>x.latitude!=null&&x.longitude!=null).latitude,longitude:workplaces.find(x=>x.latitude!=null&&x.longitude!=null).longitude}:null
          });
        }
      }
      const results=(result.results||[]).map(row=>{const workplace=doctorWorkplaceMap.get(String(row.entity_id));if(row.entity_type==='doctor'&&workplace){row.workplace_names_en=workplace.en;row.workplace_names_bn=workplace.bn;}const parse=(value,fallback=[])=>{try{const v=JSON.parse(value||"null");return v??fallback}catch{return fallback}};const alternatives=parse(row.alternatives_json).slice(0,12);const chambers=parse(row.chambers_json);const specialties=parse(row.specialties_json);const facilityPhones=parse(row.facility_phones_json);const facilityServices=parse(row.facility_services_json);const facilityHours=parse(row.facility_hours_json,null);const {alternatives_json,chambers_json,specialties_json,facility_phones_json,facility_services_json,facility_hours_json,...item}=row;const summary={name_bn:item.display_bn,name_en:item.display_en,category:item.specialty_or_category||null,designation:item.designation_bn||item.designation_en||null,degrees:item.degrees_bn||item.degrees_en||null,generic:item.generic_name_bn||item.generic_name_en||null,strength:alternatives[0]?.strength||null,dosage_form:alternatives[0]?.dosage_form||null,manufacturer:alternatives[0]?.manufacturer_name_bn||alternatives[0]?.manufacturer_name_en||null,location:(item.entity_type==="doctor"&&doctorWorkplaceMap.get(String(item.entity_id))?.location)||[item.area,item.district].filter(Boolean).join(" · ")||null};const details={};if(item.entity_type==="doctor"){details.designation=item.designation_bn||item.designation_en||null;details.degrees=item.degrees_bn||item.degrees_en||null;details.specialties=specialties;details.workplaces={bn:item.workplace_names_bn,en:item.workplace_names_en,location:doctorWorkplaceMap.get(String(item.entity_id))?.location||null,address:doctorWorkplaceMap.get(String(item.entity_id))?.address||null,coordinates:doctorWorkplaceMap.get(String(item.entity_id))?.coordinates||null};details.chambers=chambers;details.appointment_phone_public=item.appointment_phone_public||null;details.profile_image=item.profile_image||null;}else if(item.entity_type==="medicine"){details.generic={bn:item.generic_name_bn,en:item.generic_name_en};details.information_bn=item.medicine_information_bn||null;details.warnings_bn=item.medicine_warnings_bn||null;details.brands=alternatives;}else if(item.entity_type==="facility"){details.address={bn:item.address_bn,en:item.address_en};details.phones=facilityPhones;details.website=item.facility_website||null;details.services=facilityServices;details.opening_hours=facilityHours;details.coordinates=item.latitude!=null&&item.longitude!=null?{latitude:item.latitude,longitude:item.longitude}:null;}else if(item.entity_type==="diagnostic_test"){details.description={bn:item.test_description_bn,en:item.test_description_en};details.preparation={bn:item.test_preparation_bn,en:item.test_preparation_en};details.clinical_purpose_bn=item.clinical_purpose_bn||null;details.sample_type_bn=item.sample_type_bn||null;details.result_context_bn=item.result_context_bn||null;details.reference_range_bn=item.reference_range_bn||null;details.price=item.test_price_min_amount==null&&item.test_price_max_amount==null&&item.test_price_amount==null?null:{amount:item.test_price_amount??null,min:item.test_price_min_amount??null,max:item.test_price_max_amount??null,currency:item.test_currency||"BDT",source:item.test_price_source||null,checked_at:item.test_price_checked_at||null};details.report_time_bn=item.report_time_bn||null;}else if(item.entity_type==="emergency_service"){details.phone_number=item.emergency_phone_number||null;details.coverage_area=item.emergency_coverage_area||null;details.operating_notes_bn=item.emergency_notes_bn||null;}return {...item,area:locality||item.area,summary,details,alternatives,chambers,specialties,facilityPhones,facilityServices};});
      return json(stripPublicSourceAttribution({ok:true,query:raw,count:results.length,total,offset,limit,hasMore:includeTotal?offset+results.length<total:hasMoreWithoutTotal,results}),200,request);
    }catch(e){console.error("MediSondhan search SQL failed",String(e?.message||e).slice(0,300));return json({error:"Search service temporarily unavailable"},502,request)}
  }
  if(url.pathname==="/admin/medicine-registry/import"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const page=Number(body.page||1),limit=Number(body.limit||50);
    if(!Number.isInteger(page)||page<1||page>10000||!Number.isInteger(limit)||limit<1||limit>99)return json({error:"page must be 1–10000 and limit 1–99"},400,request);
    const sourceUrl="https://tr.ocl.dghs.gov.bd/orgs/MoHFW/collections/dgda-registered-drugs-valueset/concepts/?limit="+limit+"&page="+page+"&verbose=true";
    try{
      const upstream=await fetch(sourceUrl,{headers:{Accept:"application/json"},signal:AbortSignal.timeout(25000)});
      const rawText=await upstream.text();
      if(!upstream.ok)return json({error:"DGHS terminology service request failed",upstreamStatus:upstream.status,detail:rawText.slice(0,300)},502,request);
      let payload;try{payload=JSON.parse(rawText)}catch{return json({error:"DGHS terminology service returned invalid JSON"},502,request)}
      const concepts=Array.isArray(payload)?payload:(Array.isArray(payload.results)?payload.results:null);
      if(!concepts)return json({error:"Unexpected OCL response format; no records imported"},502,request);
      const now=new Date().toISOString();
      const statements=[];
      let skipped=0;
      for(const c of concepts){
        const code=String(c.id||c.code||"").trim();
        const display=String(c.display_name||c.displayName||c.name||"").trim();
        if(!code||!display){skipped++;continue;}
        const conceptClass=c.concept_class||c.conceptClass||null;
        const source=typeof c.source==="string"?c.source:(c.source?.id||null);
        const owner=typeof c.owner==="string"?c.owner:(c.owner?.id||null);
        const reference=c.concept_reference_url||c.url||null;
        statements.push(db.prepare("INSERT INTO medicine_registry_staging(registry_code,display_name,concept_class,source_name,owner_name,concept_reference_url,source_url,raw_concept_json,import_status,imported_at) VALUES(?,?,?,?,?,?,?,?, 'pending_review',?) ON CONFLICT(registry_code) DO UPDATE SET display_name=excluded.display_name,concept_class=excluded.concept_class,source_name=excluded.source_name,owner_name=excluded.owner_name,concept_reference_url=excluded.concept_reference_url,source_url=excluded.source_url,raw_concept_json=excluded.raw_concept_json,imported_at=excluded.imported_at WHERE medicine_registry_staging.import_status='pending_review'")
          .bind(code,display,conceptClass,source,owner,reference,sourceUrl,JSON.stringify(c),now));
      }
      statements.push(db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot) VALUES(?,?,?,?,?)")
        .bind("owner","DGDA_REGISTRY_PAGE_IMPORTED","medicine_registry_staging","page:"+page,JSON.stringify({received:concepts.length,staged:statements.length,skipped,sourceUrl})));
      await db.batch(statements);
      const count=await db.prepare("SELECT COUNT(*) AS total FROM medicine_registry_staging").first();
      const pending=await db.prepare("SELECT COUNT(*) AS total FROM medicine_registry_staging WHERE import_status='pending_review'").first();
      return json({ok:true,source:"DGHS OCL / DGDA Registered Drugs ValueSet",page,limit,received:concepts.length,staged:Math.max(0,statements.length-1),skipped,totalStaged:count?.total||0,pendingReview:pending?.total||0,nextPage:concepts.length===limit?page+1:null,publiclyVisible:false,message:"সব রেকর্ড pending_review অবস্থায় রাখা হয়েছে; কোনো বিকল্প ব্র্যান্ড পাবলিক সার্চে প্রকাশ করা হয়নি।"},200,request);
    }catch(e){console.error("DGDA registry import failed",e);return json({error:"Registry import failed",detail:String(e?.message||e).slice(0,300)},502,request)}
  }
  if(url.pathname==="/admin/medisondhan-login"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    if(!env.MEDISONDHAN_ADMIN_PASSWORD)return json({error:"MediSondhan Admin password is not configured in Dev Worker secrets"},503,request);
    const clientIp=request.headers.get("CF-Connecting-IP")||"unknown";
    const clientKey=[...new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode("medisondhan:"+clientIp)))].map(x=>x.toString(16).padStart(2,"0")).join("");
    const limiterId=env.VISITOR_STORE.idFromName("global-visitor-store"),limiter=env.VISITOR_STORE.get(limiterId);
    const rateUrl=new URL("/login-rate-limit",request.url);
    const check=await limiter.fetch(new Request(rateUrl,{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey,action:"check"})}));
    if(check.status===429)return json({error:"অনেকবার ভুল চেষ্টা হয়েছে। ১৫ মিনিট পরে আবার চেষ্টা করুন।"},429,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const supplied=String(body.password||"");
    if(supplied.length<1||supplied.length>200||supplied!==env.MEDISONDHAN_ADMIN_PASSWORD){
      await limiter.fetch(new Request(rateUrl,{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey,action:"failure"})}));
      return json({error:"ভুল MediSondhan Admin পাসওয়ার্ড"},401,request);
    }
    await limiter.fetch(new Request(rateUrl,{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey,action:"success"})}));
    const auditId=env.VISITOR_STORE.idFromName("global-visitor-store");
    await env.VISITOR_STORE.get(auditId).fetch(new Request(new URL("/audit-event",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({action:"MEDISONDHAN_ADMIN_LOGIN",config_key:"medisondhan_admin_session",summary:"MediSondhan Dev admin login successful",actor:"owner"})}));
    return json({ok:true,token:await issueToken(env.MEDISONDHAN_ADMIN_PASSWORD),expiresIn:28800,scope:"medisondhan-dev-admin"},200,request);
  }
  if(url.pathname==="/admin/sso/exchange"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    let loginStage="parse_request";
    try{
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
      const centralToken=String(body.centralToken||"");
      if(!centralToken||centralToken.length>1000)return json({error:"Central Admin session token required"},400,request);
      loginStage="validate_central_session_signature";
      // Central Admin issues HMAC-signed session tokens. Validate the signature
      // locally with the same ADMIN_PASSWORD secret; avoid a Worker-to-Worker
      // request to the production workers.dev endpoint (which can return CF 1042).
      if(!env.ADMIN_PASSWORD)return json({error:"Central Admin signing secret is not available to the Dev Worker",detail:"Dev Worker ADMIN_PASSWORD secret must match the existing Central Admin secret."},503,request);
      const centralRequest=new Request("https://local.invalid/admin/session-check",{headers:{Authorization:"Bearer "+centralToken}});
      if(!(await validToken(centralRequest,env.ADMIN_PASSWORD)))return json({error:"Central Admin session is invalid or expired",detail:"The central token signature did not validate with the Dev Worker signing secret."},401,request);
      loginStage="create_dev_session";
      const bytes=crypto.getRandomValues(new Uint8Array(32));
      const token=b64url(bytes);
      const digest=new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(token)));
      const hash=[...digest].map(b=>b.toString(16).padStart(2,"0")).join("");
      const now=new Date(),expiresAt=new Date(now.getTime()+8*60*60*1000).toISOString();
      const ssoStatements=[];
      if(!ssoSessionsSchemaReady) ssoStatements.push(db.prepare("CREATE TABLE IF NOT EXISTS medisondhan_sso_sessions (token_hash TEXT PRIMARY KEY, expires_at TEXT NOT NULL, created_at TEXT NOT NULL, scope TEXT NOT NULL)"));
      ssoStatements.push(
        db.prepare("DELETE FROM medisondhan_sso_sessions WHERE expires_at<=?").bind(now.toISOString()),
        db.prepare("INSERT INTO medisondhan_sso_sessions(token_hash,expires_at,created_at,scope) VALUES(?,?,?,'medisondhan-dev-admin') ON CONFLICT(token_hash) DO UPDATE SET expires_at=excluded.expires_at,created_at=excluded.created_at,scope=excluded.scope").bind(hash,expiresAt,now.toISOString())
      );
      await db.batch(ssoStatements);
      ssoSessionsSchemaReady = true;
      return json({ok:true,token,expiresIn:28800,scope:"medisondhan-dev-admin"},200,request);
    }catch(e){return json({error:"Central Admin session verification failed",detail:"Stage: "+loginStage+"; "+String(e?.message||e).slice(0,180)},502,request)}
  }
  if(url.pathname==="/admin/verification-access"&&(request.method==="GET"||request.method==="POST")){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Unauthorized"},401,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    if(!(await validMediAdminToken(request,db,env)))return json({error:"Unauthorized or expired MediSondhan session"},401,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    try{
      if(request.method==="POST"){
        let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
        if(typeof body.enabled!=="boolean")return json({error:"enabled must be true or false"},400,request);
        const before=await verificationAccessEnabled(db),now=new Date().toISOString(),value=body.enabled?"true":"false";
        await db.batch([
          db.prepare("INSERT INTO admin_settings(setting_key,setting_value,updated_at,updated_by) VALUES('medisondhan_verification_enabled',?,?, 'owner') ON CONFLICT(setting_key) DO UPDATE SET setting_value=excluded.setting_value,updated_at=excluded.updated_at,updated_by=excluded.updated_by").bind(value,now),
          db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)").bind("owner","VERIFICATION_ACCESS_CHANGED","admin_settings","medisondhan_verification_enabled",JSON.stringify({enabled:before}),JSON.stringify({enabled:body.enabled,updatedAt:now}))
        ]);
      }
      const enabled=await verificationAccessEnabled(db);
      return json({ok:true,enabled},200,request);
    }catch(e){return json({error:"Verification access setting failed",detail:String(e?.message||e).slice(0,250)},502,request)}
  }

  // Owner-only universal MediSondhan content editor. Preserve database error details for owner diagnostics.
// Owner-only universal MediSondhan content editor. Table and column names
  // are read from a fixed allowlist + live schema; record IDs remain immutable.
  // Owner-only recovery for poisoned journal events left by the legacy BMDC CHECK failure.
  if(url.pathname==="/admin/recover-editor-journal"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!db||!env.MEDISONDHAN_JOURNAL||
       !(await validMediAdminToken(request,db,env)))return json({error:"Unauthorized"},401,request);
    try{
      const journal=env.MEDISONDHAN_JOURNAL.get(env.MEDISONDHAN_JOURNAL.idFromName("medisondhan-write-journal-v1"));
      const pendingResponse=await journal.fetch(new Request("https://medisondhan-journal.internal/failed-events",{method:"GET"}));
      const pending=await pendingResponse.json();
      if(!pendingResponse.ok||pending.ok!==true)throw new Error(pending.error||"Could not inspect failed journal events");
      const knownError="CHECK constraint failed: bmdc_check_status IN ('not_checked','verified','not_found','needs_manual_review')";
      const exactFailures=(pending.events||[]).filter(event=>String(event.lastError||"").includes(knownError));
      const matches=exactFailures.filter(event=>event.d1Applied===false&&event.tursoApplied===false&&(Number(event.d1Attempts)>0||Number(event.tursoAttempts)>0));
      const blockedPartiallyApplied=exactFailures.filter(event=>event.d1Applied===true||event.tursoApplied===true).map(event=>event.eventId);
      if(!matches.length)return json({ok:true,quarantined:[],blockedPartiallyApplied,message:blockedPartiallyApplied.length?"Matching failed events already applied to one database were left untouched for manual reconciliation.":"No safely quarantinable pending journal event with the exact legacy BMDC CHECK failure was found.",pendingFailedEvents:(pending.events||[]).length},200,request);
      const response=await journal.fetch(new Request("https://medisondhan-journal.internal/quarantine-bmdc-check",{
        method:"POST",headers:{"Content-Type":"application/json"},
        body:JSON.stringify({confirm:"QUARANTINE_FAILED_BMDC_EDITOR_WRITES",eventIds:matches.map(event=>event.eventId)})
      }));
      const result=await response.json();
      if(!response.ok||result.ok!==true)throw new Error(result.error||"Failed to quarantine poisoned BMDC journal events");
      const stateResponse=await journal.fetch(new Request("https://medisondhan-journal.internal/state",{method:"GET"}));
      const state=await stateResponse.json();
      return json({ok:true,quarantined:result.quarantined||[],state:{mode:state.mode,pendingD1:state.pendingD1,pendingTurso:state.pendingTurso,totalEvents:state.totalEvents},note:"Failed legacy writes were quarantined, not applied. Their attempted edits must be resubmitted after recovery."},200,request);
    }catch(error){
      console.error("MediSondhan journal recovery failed",String(error?.message||error).slice(0,300));
      return json({error:"Editor journal recovery failed",detail:String(error?.message||error).slice(0,300)},502,request);
    }
  }

  if(url.pathname==="/admin/content-records"&&(request.method==="GET"||request.method==="POST")){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!db||!env.MEDISONDHAN_JOURNAL||!(await validMediAdminToken(request,db,env)))
      return json({error:"Unauthorized or MediSondhan database unavailable"},401,request);
    const allowedTables=new Set(["doctors","facilities","diagnostic_tests","medicines","medicine_brands","health_articles","emergency_services","geography_nodes"]);
    const type=String(url.searchParams.get("type")||"");
    if(!allowedTables.has(type))return json({error:"Unsupported content type"},400,request);
    let editorStage="schema inspection";
    try{
      const schema=await db.prepare("PRAGMA table_info("+type+")").all();
      const columns=(schema.results||[]).map(x=>x.name);
      if(!columns.includes("id"))return json({error:"This content type has no stable ID column"},400,request);
      if(request.method==="GET"){
        const q=String(url.searchParams.get("q")||"").trim().slice(0,120);
        const limit=Math.min(100,Math.max(1,Number.parseInt(url.searchParams.get("limit")||"30",10)||30));
        const offset=Math.max(0,Number.parseInt(url.searchParams.get("offset")||"0",10)||0);
        const searchable=["id","name","name_bn","name_en","generic_name_bn","generic_name_en","brand_name_bn","brand_name_en","facility_name_bn","facility_name_en","title_bn","title_en","service_name_bn","service_name_en","node_name_bn","node_name_en","node_type","designation_bn","designation_en","designation","institution","specialty","specialty_bn","district","upazila","area","city","manufacturer_name_bn","manufacturer_name_en","medicine_id","category"].filter(x=>columns.includes(x));
        let where="",args=[];
        if(q&&searchable.length){where=" WHERE ("+searchable.map(x=>x+" LIKE ?").join(" OR ")+")";args=searchable.map(()=>"%"+q+"%");}
        const statusFilter=String(url.searchParams.get("status")||"").trim();
        if(statusFilter){
          if(!["draft","pending_review","verified","rejected"].includes(statusFilter)||!columns.includes("verification_status"))return json({error:"This content type does not support the requested publication status filter"},400,request);
          where+=(where?" AND ":" WHERE ")+"verification_status=?";
          args.push(statusFilter);
        }
        const includeArchived=url.searchParams.get("includeArchived")==="true";
        if(!includeArchived)where+=(where?" AND ":" WHERE ")+"NOT EXISTS (SELECT 1 FROM admin_content_state acs WHERE acs.entity_type='"+type+"' AND acs.entity_id="+type+".id AND acs.state='archived')";
        const [rows,count,archivedRows]=await Promise.all([
          db.prepare("SELECT * FROM "+type+where+" ORDER BY "+(columns.includes("updated_at")?"updated_at DESC,":"")+"id LIMIT ? OFFSET ?").bind(...args,limit,offset).all(),
          db.prepare("SELECT COUNT(*) AS total FROM "+type+where).bind(...args).first(),
          db.prepare("SELECT entity_id FROM admin_content_state WHERE entity_type=? AND state='archived'").bind(type).all()
        ]);
        const archived=new Set((archivedRows.results||[]).map(x=>String(x.entity_id)));
        const visible=(rows.results||[]).map(row=>({...row,_admin_archived:archived.has(String(row.id))}));
        return json({ok:true,type,total:Number(count?.total||0),visibleTotal:visible.length,limit,offset,columns,schema:(schema.results||[]).map(x=>({name:x.name,type:x.type,notnull:x.notnull,pk:x.pk,defaultValue:x.dflt_value??null})),results:visible},200,request);
      }
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
      const fields=body.fields&&typeof body.fields==="object"&&!Array.isArray(body.fields)?body.fields:{};
      const action=String(body.action||"save");
      const protectedColumns=new Set(["id","created_at","created_by","updated_at","updated_by","data_version"]);
      const editable=Object.entries(fields).filter(([key,value])=>columns.includes(key)&&!protectedColumns.has(key)&&value!==undefined);
      if(action==="create"){
        const id=String(body.id||type.replace(/s$/,"")+"-"+crypto.randomUUID()).trim();
        if(id.length>160||!id)return json({error:"Invalid record ID"},400,request);
        const insertFields=[["id",id],...editable.filter(([k])=>k!=="verification_status")];
        if(columns.includes("verification_status"))insertFields.push(["verification_status","draft"]);
        if(columns.includes("created_by"))insertFields.push(["created_by","owner"]);
        if(columns.includes("updated_by"))insertFields.push(["updated_by","owner"]);
        const keys=insertFields.map(([k])=>k),values=insertFields.map(([,v])=>typeof v==="object"&&v!==null?JSON.stringify(v):v);
        const now=new Date().toISOString();
        if(columns.includes("created_at")){keys.push("created_at");values.push(now)}
        if(columns.includes("updated_at")){keys.push("updated_at");values.push(now)}
        try{
          const created=Object.fromEntries(insertFields);
          await db.batch([
            db.prepare("INSERT INTO "+type+"("+keys.join(",")+") VALUES("+keys.map(()=>"?").join(",")+")").bind(...values),
            db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)").bind("owner","ADMIN_CONTENT_CREATE",type,id,null,JSON.stringify(created))
          ]);
          return json({ok:true,type,id,action:"create",record:created},201,request);
        }catch(error){return json({error:"Record creation failed; required fields or constraints may be missing",detail:String(error?.message||error).slice(0,300)},400,request)}
      }
      const id=String(body.id||"").trim();
      if(!id||id.length>160)return json({error:"Valid immutable record ID required"},400,request);
      editorStage="record lookup";
      const current=await db.prepare("SELECT * FROM "+type+" WHERE id=?").bind(id).first();
      if(!current)return json({error:"Record not found"},404,request);
      // Normalize both submitted and legacy stored BMDC values before any UPDATE.
      // A pre-existing invalid value must not make every unrelated doctor edit fail.
      if(type==="doctors"){
        const allowedBmdcStatuses=new Set(["not_checked","verified","not_found","needs_manual_review"]);
        const aliases=new Map([["not checked","not_checked"],["not-checked","not_checked"],["verified","verified"],["not found","not_found"],["not-found","not_found"],["needs manual review","needs_manual_review"],["needs-manual-review","needs_manual_review"]]);
        const statusField=editable.find(([key])=>key==="bmdc_check_status");
        const raw=String(statusField?statusField[1]:(current.bmdc_check_status??"")).trim().toLowerCase();
        const normalized=aliases.get(raw)||raw;
        const safeStatus=allowedBmdcStatuses.has(normalized)?normalized:"not_checked";
        // Always write the validated value, even when the editor omitted this field.
        // This also repairs a stale/invalid value on whichever primary receives the write.
        if(statusField)statusField[1]=safeStatus;
        else editable.push(["bmdc_check_status",safeStatus]);
      }
      if(action==="archive"||action==="restore"){
        if(!columns.includes("verification_status"))return json({error:"This record type cannot be safely archived"},400,request);
        const state=action==="archive"?"archived":"active",now=new Date().toISOString();
        const before=await db.prepare("SELECT * FROM admin_content_state WHERE entity_type=? AND entity_id=?").bind(type,id).first();
        const previousStatus=action==="archive"?String(current.verification_status||"draft"):String(before?.previous_status||"draft");
        if(action==="restore"&&(!before||before.state!=="archived"))return json({error:"Record is not archived"},409,request);
        const archiveStatements=[
          db.prepare("UPDATE "+type+" SET verification_status=?,updated_at=?"+(columns.includes("updated_by")?",updated_by='owner'":"")+(columns.includes("data_version")?",data_version=data_version+1":"")+" WHERE id=?").bind(action==="archive"?"draft":previousStatus,now,id),
          db.prepare("INSERT INTO admin_content_state(entity_type,entity_id,state,previous_status,updated_at,updated_by) VALUES(?,?,?,?,?, 'owner') ON CONFLICT(entity_type,entity_id) DO UPDATE SET state=excluded.state,previous_status=excluded.previous_status,updated_at=excluded.updated_at,updated_by='owner'").bind(type,id,state,action==="archive"?previousStatus:(before?.previous_status||"draft"),now),
          db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)").bind("owner","ADMIN_CONTENT_"+action.toUpperCase(),type,id,JSON.stringify(current),JSON.stringify({verification_status:action==="archive"?"draft":previousStatus,archive_state:state,updated_at:now}))
        ];
        if(action==="restore"&&previousStatus==="verified"){
          const indexStatement=await buildAdminSearchIndexStatement(db,type,current);
          if(indexStatement)archiveStatements.push(indexStatement);
        }
        await db.batch(archiveStatements);
        return json({ok:true,type,id,action,state,updatedAt:now},200,request);
      }
      const updates=editable;
      if(!["save","publish","unpublish"].includes(action))return json({error:"Unsupported action"},400,request);
      if(action!=="save"){
        if(!columns.includes("verification_status"))return json({error:"This record type has no publication status field"},400,request);
        updates.push(["verification_status",action==="publish"?"verified":"pending_review"]);
        if(columns.includes("last_verified_at"))updates.push(["last_verified_at",action==="publish"?new Date().toISOString():null]);
      }
      if(!updates.length)return json({error:"No editable fields supplied"},400,request);
      const unique=[...new Map(updates).entries()];
      const now=new Date().toISOString();
      const set=unique.map(([key])=>key+"=?");
      const values=unique.map(([,value])=>typeof value==="object"&&value!==null?JSON.stringify(value):value);
      if(columns.includes("updated_at")){set.push("updated_at=?");values.push(now);}
      if(columns.includes("updated_by")){set.push("updated_by=?");values.push("owner");}
      if(columns.includes("data_version"))set.push("data_version=data_version+1");
      editorStage="record update and audit preparation";
      const after={...current};for(const [key,value] of unique)after[key]=value;
      const auditColumns=["actor_uid","action","entity_type","entity_id","before_snapshot","after_snapshot"];
      const statements=[
        db.prepare("UPDATE "+type+" SET "+set.join(",")+" WHERE id=?").bind(...values,id),
        db.prepare("INSERT INTO audit_logs("+auditColumns.join(",")+") VALUES(?,?,?,?,?,?)").bind("owner","ADMIN_CONTENT_"+action.toUpperCase(),type,id,JSON.stringify(current),JSON.stringify(after))
      ];
      editorStage="verified search-index preparation";
      if(action!=="unpublish"&&after.verification_status==="verified"){
        const indexStatement=await buildAdminSearchIndexStatement(db,type,after);
        if(indexStatement)statements.push(indexStatement);
        // A medicine brand is searched through its parent generic's search-index row.
        if(type==="medicine_brands"&&after.medicine_id){
          const parent=await db.prepare("SELECT * FROM medicines WHERE id=? AND verification_status='verified'").bind(String(after.medicine_id)).first();
          if(parent){const parentIndex=await buildAdminSearchIndexStatement(db,"medicines",parent);if(parentIndex)statements.push(parentIndex);}
        }
      }
      editorStage="atomic database batch (record + audit + search index)";
      const result=await db.batch(statements);
      if(Number(result[0]?.meta?.changes||0)!==1)return json({error:"Record update did not complete"},409,request);
      return json({ok:true,type,id,action,updatedAt:now,record:after},200,request);
    }catch(error){console.error("MediSondhan content editor failure",editorStage,String(error?.message||error).slice(0,350));return json({error:"Content editor request failed",stage:editorStage,detail:String(error?.message||error).slice(0,350),errorName:String(error?.name||"Error")},502,request)}
  }

  // Owner-only verification workflow for facility and doctor records.
  if(url.pathname==="/admin/verification-queue"&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Unauthorized"},401,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    if(!(await validMediAdminToken(request,db,env)))return json({error:"Unauthorized or expired MediSondhan session"},401,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    if(!(await verificationAccessEnabled(db)))return json({error:"MediSondhan verification access is disabled by Central Admin"},403,request);
    const type=String(url.searchParams.get("type")||"all");
    const allowed={facilities:"facilities",doctors:"doctors"};
    if(type!=="all"&&!allowed[type])return json({error:"type must be facilities, doctors, or all"},400,request);
    const limit=Math.min(100,Math.max(1,Number.parseInt(url.searchParams.get("limit")||"50",10)||50));
    const offset=Math.max(0,Number.parseInt(url.searchParams.get("offset")||"0",10)||0);
    try{
      const tables=type==="all"?["facilities","doctors"]:[allowed[type]];
      const results=[];
      for(const table of tables){
        const rows=await db.prepare("SELECT * FROM "+table+" WHERE verification_status='pending_review' ORDER BY created_at,id LIMIT ? OFFSET ?").bind(limit,offset).all();
        for(const row of rows.results||[]){
          let sourceRefs=[];try{sourceRefs=JSON.parse(row.source_refs_json||"[]")}catch{}
          results.push({entityType:table,record:row,sourceRefs});
        }
      }
      return json({ok:true,status:"pending_review",count:results.length,limit,offset,results},200,request);
    }catch(e){return json({error:"Verification queue failed",detail:String(e?.message||e).slice(0,250)},502,request)}
  }
  if(url.pathname==="/admin/verify-record"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Unauthorized"},401,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    if(!(await validMediAdminToken(request,db,env)))return json({error:"Unauthorized or expired MediSondhan session"},401,request);
    if(!db || !env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database or durable write journal binding missing"},503,request);
    if(!(await verificationAccessEnabled(db)))return json({error:"MediSondhan verification access is disabled by Central Admin"},403,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const table=String(body.entityType||""),id=String(body.id||"").trim(),decision=String(body.decision||"");
    const note=String(body.reviewNote||"").trim();
    const evidence=Array.isArray(body.evidenceUrls)?body.evidenceUrls.map(x=>String(x).trim()).filter(Boolean):[];
    if(!["facilities","doctors"].includes(table))return json({error:"Only facility and doctor records can be reviewed here"},400,request);
    if(!id||id.length>120)return json({error:"Valid record id is required"},400,request);
    if(!["verified","rejected"].includes(decision))return json({error:"decision must be verified or rejected"},400,request);
    if(note.length<10||note.length>1000)return json({error:"পর্যালোচনা নোট কমপক্ষে ১০ অক্ষরের হতে হবে"},400,request);
    if(decision==="verified"&&evidence.length===0)return json({error:"Verified করতে অন্তত একটি নির্ভরযোগ্য প্রমাণের URL দিতে হবে"},400,request);
    if(evidence.length>10||evidence.some(x=>x.length>1000||!/^https:\/\//i.test(x)))return json({error:"প্রমাণের URL অবশ্যই https দিয়ে শুরু হতে হবে; সর্বোচ্চ ১০টি"},400,request);
    try{
      const current=await db.prepare("SELECT * FROM "+table+" WHERE id=?").bind(id).first();
      if(!current)return json({error:"Record not found"},404,request);
      if(current.verification_status!=="pending_review")return json({error:"শুধু pending_review রেকর্ড পর্যালোচনা করা যাবে",currentStatus:current.verification_status},409,request);
      let oldRefs=[];try{oldRefs=JSON.parse(current.source_refs_json||"[]")}catch{}
      const refs=[...new Set([...oldRefs,...evidence])];
      const now=new Date().toISOString();
      const before=JSON.stringify({verification_status:current.verification_status,source_refs:oldRefs});
      const after=JSON.stringify({verification_status:decision,source_refs:refs,review_note:note,reviewed_at:now});
      const reviewResults=await db.batch([
        db.prepare("UPDATE "+table+" SET verification_status=?,source_refs_json=?,last_verified_at=?,updated_at=?,updated_by='owner',data_version=data_version+1 WHERE id=? AND verification_status='pending_review'").bind(decision,JSON.stringify(refs),decision==="verified"?now:null,now,id),
        db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) SELECT ?,?,?,?,?,? WHERE EXISTS (SELECT 1 FROM "+table+" WHERE id=? AND verification_status=? AND updated_at=?)").bind("owner",decision==="verified"?"RECORD_VERIFIED":"RECORD_REJECTED",table,id,before,after,id,decision,now)
      ]);
      if(Number(reviewResults[0]?.meta?.changes||0)!==1)return json({error:"Record changed during review; reload the queue"},409,request);
      return json({ok:true,id,entityType:table,verification_status:decision,sourceCount:refs.length,reviewedAt:now},200,request);
    }catch(e){return json({error:"Record review failed",detail:String(e?.message||e).slice(0,250)},502,request)}
  }

  if(url.pathname==="/admin/medisondhan-feedback"&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    if(!db||!env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database unavailable"},503,request);
    try{
      await ensureFeedbackSchema(db);
      const status=String(url.searchParams.get("status")||"pending");
      if(!["pending","reviewing","resolved","rejected","all"].includes(status))return json({error:"Invalid feedback status"},400,request);
      const limit=Math.min(100,Math.max(1,Number(url.searchParams.get("limit")||50)));
      const offset=Math.max(0,Number(url.searchParams.get("offset")||0));
      const where=status==="all"?"":" WHERE status=?";
      const args=status==="all"?[]:[status];
      const [rows,count]=await Promise.all([
        db.prepare("SELECT id,category,entity_type,entity_id,entity_name,page_url,message,display_name,contact_email,status,created_at,reviewed_at,review_note FROM medisondhan_feedback"+where+" ORDER BY created_at DESC LIMIT ? OFFSET ?").bind(...args,limit,offset).all(),
        db.prepare("SELECT COUNT(*) AS total FROM medisondhan_feedback"+where).bind(...args).first()
      ]);
      return json({ok:true,status,total:Number(count?.total||0),results:rows.results||[]},200,request);
    }catch(error){return json({error:"Feedback queue load failed",detail:String(error?.message||error).slice(0,300)},502,request)}
  }
  if(url.pathname==="/admin/medisondhan-feedback-review"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    if(!db||!env.MEDISONDHAN_JOURNAL)return json({error:"MediSondhan database unavailable"},503,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const id=String(body.id||"").trim(),status=String(body.status||""),note=String(body.note||"").trim().slice(0,500);
    if(!id||id.length>80||!["reviewing","resolved","rejected"].includes(status))return json({error:"Invalid feedback review decision"},400,request);
    try{
      await ensureFeedbackSchema(db);
      const before=await db.prepare("SELECT status,review_note FROM medisondhan_feedback WHERE id=?").bind(id).first();
      if(!before)return json({error:"Feedback not found"},404,request);
      const now=new Date().toISOString();
      await db.batch([
        db.prepare("UPDATE medisondhan_feedback SET status=?,reviewed_at=?,review_note=? WHERE id=?").bind(status,now,note||null,id),
        db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)").bind("owner","MEDISONDHAN_FEEDBACK_REVIEWED","medisondhan_feedback",id,JSON.stringify(before),JSON.stringify({status,review_note:note||null,reviewed_at:now}))
      ]);
      return json({ok:true,id,status,reviewedAt:now},200,request);
    }catch(error){return json({error:"Feedback review update failed",detail:String(error?.message||error).slice(0,300)},502,request)}
  }

  if(url.pathname==="/admin/login"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403);
    const clientIp=request.headers.get("CF-Connecting-IP")||"unknown";
    const clientKey=[...new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(clientIp)))].map(x=>x.toString(16).padStart(2,"0")).join("");
    const limiterId=env.VISITOR_STORE.idFromName("global-visitor-store"),limiter=env.VISITOR_STORE.get(limiterId);
    const rateResponse=await limiter.fetch(new Request(new URL("/login-rate-limit",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey,action:"check"})}));
    if(rateResponse.status===429)return json({error:"অনেকবার ভুল চেষ্টা হয়েছে। ১৫ মিনিট পরে আবার চেষ্টা করুন।"},429,request);
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
    if(!env.ADMIN_PASSWORD)return json({error:"Admin password is not configured in Worker secrets"},503,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const supplied=String(body.password||"");
    if(supplied.length<1||supplied.length>200||supplied!==env.ADMIN_PASSWORD){
      await limiter.fetch(new Request(new URL("/login-rate-limit",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey,action:"failure"})}));
      return json({error:"ভুল পাসওয়ার্ড"},401,request);
    }
    await limiter.fetch(new Request(new URL("/login-rate-limit",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({clientKey,action:"success"})}));
    const auditId=env.VISITOR_STORE.idFromName("global-visitor-store");
    await env.VISITOR_STORE.get(auditId).fetch(new Request(new URL("/audit-event",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({action:"LOGIN",config_key:"admin_session",summary:"Owner admin login successful",actor:"owner"})}));
    return json({ok:true,token:await issueToken(env.ADMIN_PASSWORD),expiresIn:28800},200,request);
  }
  if(url.pathname==="/admin/audit-event"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const allowed=["SYSTEM_DIAGNOSTICS","ADMIN_LOGOUT","APP_CONSOLE_OPEN"];
    if(!allowed.includes(String(body.action||"")))return json({error:"Unsupported audit action"},400,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/audit-event",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({action:body.action,config_key:String(body.config_key||"admin").slice(0,120),summary:String(body.summary||body.action).slice(0,500),actor:"owner"})}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/admin/ga4-report"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    if(!env.GA4_PROPERTY_ID||!env.GA4_SERVICE_ACCOUNT_JSON)return json({error:"GA4_PROPERTY_ID এবং GA4_SERVICE_ACCOUNT_JSON Worker secrets-এ সেট করতে হবে"},503,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const startDate=String(body.startDate||"7daysAgo"),endDate=String(body.endDate||"today");
    if(!/^(\d{4}-\d{2}-\d{2}|\d+daysAgo|today|yesterday)$/.test(startDate)||!/^(\d{4}-\d{2}-\d{2}|\d+daysAgo|today|yesterday)$/.test(endDate))return json({error:"Invalid date range"},400,request);
    try{
      const account=JSON.parse(env.GA4_SERVICE_ACCOUNT_JSON);
      const token=await getGa4AccessToken(account);
      const definitions=[["country","দেশভিত্তিক","country"],["page","পেজভিত্তিক","pagePath"],["device","ডিভাইসভিত্তিক","deviceCategory"]];
      const reports={};
      for(const [key,label,dimension] of definitions){
        const response=await fetch("https://analyticsdata.googleapis.com/v1beta/properties/"+encodeURIComponent(env.GA4_PROPERTY_ID)+":runReport",{method:"POST",headers:{Authorization:"Bearer "+token,"Content-Type":"application/json"},body:JSON.stringify({dateRanges:[{startDate,endDate}],dimensions:[{name:dimension}],metrics:[{name:"activeUsers"},{name:"sessions"},{name:"screenPageViews"},{name:"engagementRate"}],limit:10000})});
        const data=await response.json();
        if(!response.ok)return json({error:"GA4 "+label+" রিপোর্ট ব্যর্থ",details:data.error?.message||response.status},502,request);
        reports[key]={label,dimension,rows:data.rows||[],totals:data.totals||[],rowCount:data.rowCount||0};
      }
      const auditId=env.VISITOR_STORE.idFromName("global-visitor-store");
      await env.VISITOR_STORE.get(auditId).fetch(new Request(new URL("/audit-event",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({action:"GA4_REPORT",config_key:"analytics",summary:"GA4 country, page and device reports requested: "+startDate+" to "+endDate,actor:"owner"})}));
      return json({ok:true,propertyId:env.GA4_PROPERTY_ID,startDate,endDate,reports,metricHeaders:[{name:"activeUsers"},{name:"sessions"},{name:"screenPageViews"},{name:"engagementRate"}]},200,request);
    }catch(e){return json({error:"GA4 report failed",details:String(e.message||e)},502,request)}
  }
  if(url.pathname==="/admin/download-report"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const startDate=String(body.startDate||"2000-01-01"),endDate=String(body.endDate||new Intl.DateTimeFormat("en-CA",{timeZone:"Asia/Dhaka"}).format(new Date()));
    const validDate=s=>/^\d{4}-\d{2}-\d{2}$/.test(s)&&!Number.isNaN(Date.parse(s+"T00:00:00Z"));
    if(!validDate(startDate)||!validDate(endDate)||startDate>endDate)return json({error:"তারিখের সীমা সঠিক নয়"},400,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/download-report?startDate="+encodeURIComponent(startDate)+"&endDate="+encodeURIComponent(endDate),request.url),{method:"GET"}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/admin/app-analytics"&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/app-analytics",request.url),{method:"GET"}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/app-telemetry"&&request.method==="POST"){
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/app-telemetry",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:await request.text()}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/admin/stats"&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response = await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/stats",request.url),{method:"GET"}));
    const headers = new Headers(response.headers);
    for (const [key,value] of Object.entries(corsHeaders(request))) headers.set(key,value);
    return new Response(response.body,{status:response.status,statusText:response.statusText,headers});
  }
  if(url.pathname==="/admin/diagnostics"&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/diagnostics",request.url),{method:"GET"}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if((url.pathname==="/admin/audit"||url.pathname==="/admin/backup")&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const target=url.pathname==="/admin/audit"?"/audit":"/backup";
    if(target==="/backup")await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/audit-event",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({action:"BACKUP_EXPORT",config_key:"website_backup",summary:"Website database backup exported",actor:"owner"})}));
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL(target,request.url),{method:"GET"}));
    const headers=new Headers(response.headers);
    for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  // Export the separate MediSondhan visitor Durable Object for a safe migration backup.
  // The existing /admin/backup route exports only global-visitor-store.
  if(url.pathname==="/admin/medisondhan-backup"&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("medisondhan-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/backup",request.url),{method:"GET"}));
    const headers=new Headers(response.headers);
    for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,statusText:response.statusText,headers});
  }
  if(url.pathname==="/admin/restore"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/restore",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(body)}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  // Restore only the MediSondhan visitor Durable Object. This is deliberately
  // separate from /admin/restore, which targets global-visitor-store.
  if(url.pathname==="/admin/medisondhan-restore"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const id=env.VISITOR_STORE.idFromName("medisondhan-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/restore",request.url),{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(body)}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/admin/site-config"&&(request.method==="GET"||request.method==="POST")){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const init={method:request.method,headers:{"Content-Type":"application/json"}};
    if(request.method==="POST")init.body=await request.text();
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/config",request.url),init));
    const headers=new Headers(response.headers);
    for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,statusText:response.statusText,headers});
  }
  if(url.pathname==="/admin/page-cms"&&(request.method==="GET"||request.method==="POST")){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const init={method:request.method,headers:{"Content-Type":"application/json"}};
    if(request.method==="POST")init.body=await request.text();
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/pages",request.url),init));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/page-cms"&&request.method==="GET"){
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/pages",request.url),{method:"GET"}));
    const headers=new Headers(response.headers);for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,headers});
  }
  if(url.pathname==="/admin/site-content"&&(request.method==="GET"||request.method==="POST")){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const init={method:request.method,headers:{"Content-Type":"application/json"}};
    if(request.method==="POST")init.body=await request.text();
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/content",request.url),init));
    const headers=new Headers(response.headers);
    for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,statusText:response.statusText,headers});
  }
  if(url.pathname==="/site-content"&&request.method==="GET"){
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/content",request.url),{method:"GET"}));
    const headers=new Headers(response.headers);
    for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,statusText:response.statusText,headers});
  }
  if(url.pathname==="/site-config"&&request.method==="GET"){
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
    const response=await env.VISITOR_STORE.get(id).fetch(new Request(new URL("/config",request.url),{method:"GET"}));
    const headers=new Headers(response.headers);
    for(const [key,value] of Object.entries(corsHeaders(request)))headers.set(key,value);
    return new Response(response.body,{status:response.status,statusText:response.statusText,headers});
  }
  if(url.pathname==="/download-click"&&!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
  if(!["/visit","/heartbeat","/stats","/download-click","/download-report","/app-telemetry","/app-analytics"].includes(url.pathname))return json({error:"Not found"},404,request);
  const id=env.VISITOR_STORE.idFromName("global-visitor-store");
  return env.VISITOR_STORE.get(id).fetch(request);
 }
};


/* Durable Object that stores visitor counts. */
export class VisitorStore {
  constructor(ctx) {
    this.ctx = ctx;
    this.ctx.storage.sql.exec(`
      CREATE TABLE IF NOT EXISTS admin_login_attempts (
        client_key TEXT PRIMARY KEY, failures INTEGER NOT NULL DEFAULT 0,
        window_started_at INTEGER NOT NULL, blocked_until INTEGER NOT NULL DEFAULT 0
      )
    `);
    this.ctx.storage.sql.exec("CREATE TABLE IF NOT EXISTS admin_audit (id INTEGER PRIMARY KEY AUTOINCREMENT, action TEXT NOT NULL, config_key TEXT NOT NULL, changed_at INTEGER NOT NULL, summary TEXT NOT NULL, actor TEXT NOT NULL DEFAULT 'owner', before_value TEXT, after_value TEXT)");
    this.ctx.storage.sql.exec("CREATE TABLE IF NOT EXISTS feedback_rate_limits (client_key TEXT PRIMARY KEY, window_started_at INTEGER NOT NULL, submissions INTEGER NOT NULL DEFAULT 0)");
    for (const migration of ["ALTER TABLE admin_audit ADD COLUMN actor TEXT NOT NULL DEFAULT 'owner'", "ALTER TABLE admin_audit ADD COLUMN before_value TEXT", "ALTER TABLE admin_audit ADD COLUMN after_value TEXT"]) { try { this.ctx.storage.sql.exec(migration); } catch {} }
    this.ctx.storage.sql.exec(`
      CREATE TABLE IF NOT EXISTS visitors (
        visitor_id TEXT PRIMARY KEY,
        first_seen INTEGER NOT NULL,
        last_seen INTEGER NOT NULL
      )
    `);
    this.ctx.storage.sql.exec(`
      CREATE TABLE IF NOT EXISTS daily_visits (
        visitor_id TEXT NOT NULL,
        visit_day TEXT NOT NULL,
        PRIMARY KEY (visitor_id, visit_day)
      )
    `);
    this.ctx.storage.sql.exec(`
      CREATE TABLE IF NOT EXISTS app_download_clicks (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        app_id TEXT NOT NULL,
        app_name TEXT NOT NULL,
        clicked_at INTEGER NOT NULL,
        download_day TEXT NOT NULL
      )
    `);
    this.ctx.storage.sql.exec("CREATE TABLE IF NOT EXISTS app_installs (install_id TEXT PRIMARY KEY, first_seen INTEGER NOT NULL, last_seen INTEGER NOT NULL, app_version TEXT NOT NULL DEFAULT 'unknown', platform TEXT NOT NULL DEFAULT 'android')");
    this.ctx.storage.sql.exec("CREATE INDEX IF NOT EXISTS idx_app_installs_last_seen ON app_installs(last_seen)");
    this.ctx.storage.sql.exec("CREATE TABLE IF NOT EXISTS app_activity_days (install_id TEXT NOT NULL, activity_day TEXT NOT NULL, PRIMARY KEY (install_id, activity_day))");
    this.ctx.storage.sql.exec(`
      CREATE TABLE IF NOT EXISTS site_config (
        config_key TEXT PRIMARY KEY,
        config_value TEXT NOT NULL,
        updated_at INTEGER NOT NULL
      )
    `);
  }

  async fetch(request) {
    const url = new URL(request.url);
    const now = Date.now();
    const parts = new Intl.DateTimeFormat("en-CA", {
      timeZone: "Asia/Dhaka", year: "numeric", month: "2-digit", day: "2-digit"
    }).formatToParts(new Date(now));
    const values = Object.fromEntries(parts.map(part => [part.type, part.value]));
    const today = `${values.year}-${values.month}-${values.day}`;

    if (url.pathname === "/login-rate-limit" && request.method === "POST") {
      let body; try { body = await request.json(); } catch { return json({ error: "Invalid JSON" }, 400); }
      const clientKey = String(body.clientKey || ""), action = String(body.action || "");
      if (!/^[a-f0-9]{64}$/.test(clientKey) || !["check","failure","success"].includes(action)) return json({ error: "Invalid rate-limit request" }, 400);
      const row = this.ctx.storage.sql.exec("SELECT failures,window_started_at,blocked_until FROM admin_login_attempts WHERE client_key=?",clientKey).toArray()[0];
      if (action === "success") { this.ctx.storage.sql.exec("DELETE FROM admin_login_attempts WHERE client_key=?",clientKey); return json({ok:true,allowed:true,reset:true}); }
      if (action === "check") {
        if (row && Number(row.blocked_until)>now) return json({ok:true,allowed:false,retryAfterSeconds:Math.ceil((Number(row.blocked_until)-now)/1000)},429);
        if (row && now-Number(row.window_started_at)>=900000) this.ctx.storage.sql.exec("DELETE FROM admin_login_attempts WHERE client_key=?",clientKey);
        return json({ok:true,allowed:true});
      }
      let failures=row && now-Number(row.window_started_at)<900000?Number(row.failures):0;
      const started=failures?Number(row.window_started_at):now; failures++;
      const blocked=failures>=5?now+900000:0;
      this.ctx.storage.sql.exec("INSERT INTO admin_login_attempts(client_key,failures,window_started_at,blocked_until) VALUES(?,?,?,?) ON CONFLICT(client_key) DO UPDATE SET failures=excluded.failures,window_started_at=excluded.window_started_at,blocked_until=excluded.blocked_until",clientKey,failures,started,blocked);
      return json({ok:true,allowed:blocked===0,failures,retryAfterSeconds:blocked?900:0},blocked?429:200);
    }

    if(url.pathname==="/ai-rate-limit"&&request.method==="POST"){
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const clientKey=String(body.clientKey||"");
      if(!/^[a-f0-9]{64}$/.test(clientKey))return json({error:"Invalid AI rate-limit key"},400);
      this.ctx.storage.sql.exec("CREATE TABLE IF NOT EXISTS ai_rate_limits (client_key TEXT PRIMARY KEY, window_started_at INTEGER NOT NULL, requests INTEGER NOT NULL DEFAULT 0)");
      this.ctx.storage.sql.exec("DELETE FROM ai_rate_limits WHERE window_started_at<?",now-86400000);
      const row=this.ctx.storage.sql.exec("SELECT window_started_at,requests FROM ai_rate_limits WHERE client_key=?",clientKey).toArray()[0];
      if(row&&now-Number(row.window_started_at)<900000&&Number(row.requests)>=12)return json({ok:false,error:"Rate limit exceeded"},429);
      const started=row&&now-Number(row.window_started_at)<900000?Number(row.window_started_at):now;
      const count=row&&started===Number(row.window_started_at)?Number(row.requests)+1:1;
      this.ctx.storage.sql.exec("INSERT INTO ai_rate_limits(client_key,window_started_at,requests) VALUES(?,?,?) ON CONFLICT(client_key) DO UPDATE SET window_started_at=excluded.window_started_at,requests=excluded.requests",clientKey,started,count);
      return json({ok:true,requests:count});
    }

    if(url.pathname==="/feedback-rate-limit"&&request.method==="POST"){
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const clientKey=String(body.clientKey||"");
      if(!/^[a-f0-9]{64}$/.test(clientKey))return json({error:"Invalid feedback rate-limit key"},400);
      this.ctx.storage.sql.exec("DELETE FROM feedback_rate_limits WHERE window_started_at<?",now-86400000);
      const row=this.ctx.storage.sql.exec("SELECT window_started_at,submissions FROM feedback_rate_limits WHERE client_key=?",clientKey).toArray()[0];
      if(row&&now-Number(row.window_started_at)<3600000&&Number(row.submissions)>=5)return json({ok:false,error:"Rate limit exceeded"},429);
      const started=row&&now-Number(row.window_started_at)<3600000?Number(row.window_started_at):now;
      const count=row&&started===Number(row.window_started_at)?Number(row.submissions)+1:1;
      this.ctx.storage.sql.exec("INSERT INTO feedback_rate_limits(client_key,window_started_at,submissions) VALUES(?,?,?) ON CONFLICT(client_key) DO UPDATE SET window_started_at=excluded.window_started_at,submissions=excluded.submissions",clientKey,started,count);
      return json({ok:true,submissions:count});
    }

    if(url.pathname==="/app-telemetry"&&request.method==="POST"){
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const installId=String(body.installId||"").toLowerCase(),event=String(body.event||"");
      const version=String(body.appVersion||"unknown").slice(0,30);
      if(!/^[a-f0-9-]{36}$/.test(installId)||!["first_launch","heartbeat"].includes(event))return json({error:"Invalid telemetry payload"},400);
      const existing=this.ctx.storage.sql.exec("SELECT install_id FROM app_installs WHERE install_id=?",installId).toArray().length>0;
      this.ctx.storage.sql.exec("INSERT INTO app_installs(install_id,first_seen,last_seen,app_version,platform) VALUES(?,?,?,?,?) ON CONFLICT(install_id) DO UPDATE SET last_seen=excluded.last_seen,app_version=excluded.app_version",installId,now,now,version,"android");
      this.ctx.storage.sql.exec("INSERT OR IGNORE INTO app_activity_days(install_id,activity_day) VALUES(?,?)",installId,today);
      return json({ok:true,registered:!existing});
    }
    if(url.pathname==="/app-analytics"&&request.method==="GET"){
      const dayAgo=now-86400000,weekAgo=now-7*86400000,monthAgo=now-30*86400000;
      const total=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs").one().n||0);
      const dau=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs WHERE last_seen>=?",dayAgo).one().n||0);
      const wau=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs WHERE last_seen>=?",weekAgo).one().n||0);
      const mau=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs WHERE last_seen>=?",monthAgo).one().n||0);
      const online=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs WHERE last_seen>=?",now-5*60000).one().n||0);
      const todayStart=new Date(today+"T00:00:00+06:00").getTime();
      const newToday=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs WHERE first_seen>=?",todayStart).one().n||0);
      const newWeek=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs WHERE first_seen>=?",weekAgo).one().n||0);
      const newMonth=Number(this.ctx.storage.sql.exec("SELECT COUNT(*) AS n FROM app_installs WHERE first_seen>=?",monthAgo).one().n||0);
      const daily=this.ctx.storage.sql.exec("SELECT activity_day AS day,COUNT(DISTINCT install_id) AS active FROM app_activity_days WHERE activity_day>=? GROUP BY activity_day ORDER BY activity_day",new Date(now-13*86400000).toISOString().slice(0,10)).toArray().map(x=>({day:x.day,active:Number(x.active||0)}));
      return json({ok:true,metric:"first_launch_activations_and_active_installations",totalInstalls:total,newToday,new7Days:newWeek,new30Days:newMonth,dau,wau,mau,currentlyActive:online,onlineWindowMinutes:5,daily,timezone:"Asia/Dhaka",note:"Counts app installations that have opened the updated app at least once; not Google Play download totals or verified human accounts."});
    }
    if (url.pathname === "/download-click" && request.method === "POST") {
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const appId=String(body.appId||"").trim().toLowerCase();
      const appName=String(body.appName||"").trim().slice(0,100);
      if(!/^[a-z0-9][a-z0-9_-]{1,59}$/.test(appId)||!appName)return json({error:"Valid appId and appName required"},400);
      this.ctx.storage.sql.exec("INSERT INTO app_download_clicks(app_id,app_name,clicked_at,download_day) VALUES(?,?,?,?)",appId,appName,now,today);
      return json({ok:true,tracked:true});
    }
    if(url.pathname === "/download-report" && request.method === "GET") {
      const startDate=String(url.searchParams.get("startDate")||"2000-01-01");
      const endDate=String(url.searchParams.get("endDate")||today);
      if(!/^\d{4}-\d{2}-\d{2}$/.test(startDate)||!/^\d{4}-\d{2}-\d{2}$/.test(endDate)||startDate>endDate)return json({error:"Invalid date range"},400);
      const rows=this.ctx.storage.sql.exec("SELECT app_id AS appId, app_name AS appName, COUNT(*) AS clicks FROM app_download_clicks WHERE download_day>=? AND download_day<=? GROUP BY app_id,app_name ORDER BY clicks DESC,app_name ASC",startDate,endDate).toArray();
      const total=this.ctx.storage.sql.exec("SELECT COUNT(*) AS total FROM app_download_clicks WHERE download_day>=? AND download_day<=?",startDate,endDate).one().total;
      return json({ok:true,startDate,endDate,total:Number(total||0),apps:rows.map(x=>({...x,clicks:Number(x.clicks||0)})),metric:"download_button_clicks",note:"Counts website download-button clicks, not confirmed completed downloads or installs."});
    }
    if (url.pathname === "/visit" && request.method === "POST") {
      let body;
      try { body = await request.json(); } catch { return json({ error: "Invalid JSON" }, 400); }
      const visitorId = String(body.visitorId || "").slice(0, 100);
      if (!/^[a-zA-Z0-9_-]{8,100}$/.test(visitorId)) return json({ error: "Valid visitorId required" }, 400);
      const found = this.ctx.storage.sql.exec(
        "SELECT visitor_id FROM visitors WHERE visitor_id = ?", visitorId
      ).toArray().length > 0;
      this.ctx.storage.sql.exec(`
        INSERT INTO visitors (visitor_id, first_seen, last_seen) VALUES (?, ?, ?)
        ON CONFLICT(visitor_id) DO UPDATE SET last_seen = excluded.last_seen
      `, visitorId, now, now);
      this.ctx.storage.sql.exec(
        "INSERT OR IGNORE INTO daily_visits (visitor_id, visit_day) VALUES (?, ?)", visitorId, today
      );
      return json({ ok: true, newVisitor: !found });
    }

    if (url.pathname === "/heartbeat" && request.method === "POST") {
      let body;
      try { body = await request.json(); } catch { return json({ error: "Invalid JSON" }, 400); }
      const visitorId = String(body.visitorId || "").slice(0, 100);
      if (!/^[a-zA-Z0-9_-]{8,100}$/.test(visitorId)) return json({ error: "Valid visitorId required" }, 400);
      this.ctx.storage.sql.exec("UPDATE visitors SET last_seen = ? WHERE visitor_id = ?", now, visitorId);
      return json({ ok: true });
    }

    if (url.pathname === "/stats" && request.method === "GET") {
      const total = this.ctx.storage.sql.exec("SELECT COUNT(*) AS total FROM visitors").one().total;
      const online = this.ctx.storage.sql.exec(
        "SELECT COUNT(*) AS total FROM visitors WHERE last_seen >= ?", now - 90000
      ).one().total;
      const todayCount = this.ctx.storage.sql.exec(
        "SELECT COUNT(*) AS total FROM daily_visits WHERE visit_day = ?", today
      ).one().total;
      return json({
        totalVisitors: total,
        todayVisitors: todayCount,
        currentlyOnline: online,
        onlineWindowSeconds: 90,
        timezone: "Asia/Dhaka"
      });
    }
    if(url.pathname==="/diagnostics"&&request.method==="GET"){
      const configRows=this.ctx.storage.sql.exec("SELECT config_key,updated_at FROM site_config ORDER BY config_key").toArray();
      let pageCount=0,homepagePresent=false;
      for(const row of configRows){
        if(row.config_key==="page_cms"){
          try{pageCount=Object.keys(JSON.parse(this.ctx.storage.sql.exec("SELECT config_value FROM site_config WHERE config_key='page_cms'").one().config_value)||{}).length}catch{}
        }
        if(row.config_key==="homepage_content")homepagePresent=true;
      }
      const counts={
        siteConfig:configRows.length,
        cmsPages:pageCount,
        homepageContent:homepagePresent,
        visitors:this.ctx.storage.sql.exec("SELECT COUNT(*) AS total FROM visitors").one().total,
        dailyVisits:this.ctx.storage.sql.exec("SELECT COUNT(*) AS total FROM daily_visits").one().total,
        audit:this.ctx.storage.sql.exec("SELECT COUNT(*) AS total FROM admin_audit").one().total
      };
      return json({ok:true,checkedAt:now,timezone:"Asia/Dhaka",counts,configKeys:configRows.map(x=>x.config_key)});
    }
    if(url.pathname==="/audit-event"&&request.method==="POST"){
      let event;try{event=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const action=String(event.action||"ADMIN_ACTION").slice(0,80);
      const configKey=String(event.config_key||"admin").slice(0,120);
      const summary=String(event.summary||"Admin action").slice(0,500);
      const actor=String(event.actor||"owner").slice(0,80);
      this.ctx.storage.sql.exec("INSERT INTO admin_audit(action,config_key,changed_at,summary,actor,before_value,after_value) VALUES(?,?,?,?,?,?,?)",action,configKey,Date.now(),summary,actor,event.before_value==null?null:JSON.stringify(event.before_value),event.after_value==null?null:JSON.stringify(event.after_value));
      return json({ok:true});
    }
    if(url.pathname==="/audit"&&request.method==="GET"){const rows=this.ctx.storage.sql.exec("SELECT id,action,config_key,changed_at,summary,actor,before_value,after_value FROM admin_audit ORDER BY id DESC LIMIT 200").toArray();return json({items:rows});}
    if(url.pathname==="/backup"&&request.method==="GET"){
      const siteConfig=this.ctx.storage.sql.exec("SELECT config_key,config_value,updated_at FROM site_config ORDER BY config_key").toArray();
      const visitors=this.ctx.storage.sql.exec("SELECT visitor_id,first_seen,last_seen FROM visitors ORDER BY visitor_id").toArray();
      const dailyVisits=this.ctx.storage.sql.exec("SELECT visitor_id,visit_day FROM daily_visits ORDER BY visit_day,visitor_id").toArray();
      const appDownloadClicks=this.ctx.storage.sql.exec("SELECT id,app_id,app_name,clicked_at,download_day FROM app_download_clicks ORDER BY id").toArray();
      const audit=this.ctx.storage.sql.exec("SELECT id,action,config_key,changed_at,summary,actor,before_value,after_value FROM admin_audit ORDER BY id").toArray();
      return json({format:"sjp-website-backup-v2",createdAt:now,timezone:"Asia/Dhaka",scope:["site_config","visitors","daily_visits","app_download_clicks","admin_audit"],siteConfig,visitors,dailyVisits,appDownloadClicks,audit});
    }
    if(url.pathname==="/restore"&&request.method==="POST"){
      let b;try{b=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      if(b.format!=="sjp-website-backup-v2"||!Array.isArray(b.siteConfig)||!Array.isArray(b.visitors)||!Array.isArray(b.dailyVisits)||!Array.isArray(b.audit)||!(b.appDownloadClicks===undefined||Array.isArray(b.appDownloadClicks)))return json({error:"Backup format invalid or incomplete"},400);
      const appDownloadClicks=b.appDownloadClicks||[];
      if(b.siteConfig.length>500||b.visitors.length>200000||b.dailyVisits.length>500000||appDownloadClicks.length>500000||b.audit.length>100000)return json({error:"Backup exceeds safe limits"},413);
      for(const x of b.siteConfig)if(typeof x.config_key!=="string"||typeof x.config_value!=="string"||!Number.isFinite(Number(x.updated_at)))return json({error:"Invalid site config row"},400);
      for(const x of b.visitors)if(typeof x.visitor_id!=="string"||!Number.isFinite(Number(x.first_seen))||!Number.isFinite(Number(x.last_seen)))return json({error:"Invalid visitor row"},400);
      for(const x of b.dailyVisits)if(typeof x.visitor_id!=="string"||typeof x.visit_day!=="string")return json({error:"Invalid daily visit row"},400);
      for(const x of appDownloadClicks)if(typeof x.app_id!=="string"||typeof x.app_name!=="string"||!Number.isFinite(Number(x.clicked_at))||typeof x.download_day!=="string")return json({error:"Invalid app download click row"},400);
      for(const x of b.audit)if(typeof x.action!=="string"||typeof x.config_key!=="string"||!Number.isFinite(Number(x.changed_at))||typeof x.summary!=="string")return json({error:"Invalid audit row"},400);
      if(b.dryRun===true){
        return json({ok:true,dryRun:true,validated:true,counts:{siteConfig:b.siteConfig.length,visitors:b.visitors.length,dailyVisits:b.dailyVisits.length,appDownloadClicks:appDownloadClicks.length,audit:b.audit.length},message:"Backup validated; no database rows were changed."});
      }
      try{
        this.ctx.storage.sql.exec("BEGIN");
        this.ctx.storage.sql.exec("DELETE FROM site_config");this.ctx.storage.sql.exec("DELETE FROM visitors");this.ctx.storage.sql.exec("DELETE FROM daily_visits");this.ctx.storage.sql.exec("DELETE FROM app_download_clicks");this.ctx.storage.sql.exec("DELETE FROM admin_audit");
        for(const x of b.siteConfig)this.ctx.storage.sql.exec("INSERT INTO site_config(config_key,config_value,updated_at) VALUES(?,?,?)",x.config_key,x.config_value,Number(x.updated_at));
        for(const x of b.visitors)this.ctx.storage.sql.exec("INSERT INTO visitors(visitor_id,first_seen,last_seen) VALUES(?,?,?)",x.visitor_id,Number(x.first_seen),Number(x.last_seen));
        for(const x of b.dailyVisits)this.ctx.storage.sql.exec("INSERT INTO daily_visits(visitor_id,visit_day) VALUES(?,?)",x.visitor_id,x.visit_day);
        for(const x of appDownloadClicks)this.ctx.storage.sql.exec("INSERT INTO app_download_clicks(id,app_id,app_name,clicked_at,download_day) VALUES(?,?,?,?,?)",Number(x.id||0)||null,x.app_id,x.app_name,Number(x.clicked_at),x.download_day);
        for(const x of b.audit)this.ctx.storage.sql.exec("INSERT INTO admin_audit(action,config_key,changed_at,summary,actor,before_value,after_value) VALUES(?,?,?,?,?,?,?)",x.action,x.config_key,Number(x.changed_at),x.summary,String(x.actor||"owner"),x.before_value??null,x.after_value??null);
        this.ctx.storage.sql.exec("COMMIT");
        this.ctx.storage.sql.exec("INSERT INTO admin_audit(action,config_key,changed_at,summary,actor,after_value) VALUES(?,?,?,?,?,?)","RESTORE","full_database",now,"Full website database restored from v2 backup","owner",JSON.stringify({siteConfig:b.siteConfig.length,visitors:b.visitors.length,dailyVisits:b.dailyVisits.length,audit:b.audit.length}));
        return json({ok:true,restored:{siteConfig:b.siteConfig.length,visitors:b.visitors.length,dailyVisits:b.dailyVisits.length,appDownloadClicks:appDownloadClicks.length,audit:b.audit.length}});
      }catch(e){try{this.ctx.storage.sql.exec("ROLLBACK")}catch{};return json({error:"Restore failed; database rollback attempted"},500)}
    }
    if(url.pathname==="/pages"&&request.method==="GET"){
      const row=this.ctx.storage.sql.exec("SELECT config_value,updated_at FROM site_config WHERE config_key='page_cms'").toArray()[0];
      let pages={};if(row){try{pages=JSON.parse(row.config_value)}catch{}}
      return json({pages,updatedAt:row?.updated_at||null});
    }
    if(url.pathname==="/pages"&&request.method==="POST"){
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const allowed=["index","about","apps","advertise","battle-of-brains","contact","resources","upcoming"];
      if(!body||typeof body.page!=="string"||!allowed.includes(body.page))return json({error:"Invalid page"},400);
      const fields=["title","heroText","introText","heroImage","primaryButtonText","primaryButtonUrl","secondaryButtonText","secondaryButtonUrl","sectionTitle","sectionText","section2Title","section2Text","seoDescription"];
      const row=this.ctx.storage.sql.exec("SELECT config_value FROM site_config WHERE config_key='page_cms'").toArray()[0];
      let pages={};if(row){try{pages=JSON.parse(row.config_value)}catch{}}
      const before=pages[body.page]||null;
      const content={};for(const f of fields){const v=String(body[f]??"").trim();if(v.length>1200)return json({error:f+" সর্বোচ্চ ১২০০ অক্ষর"},400);if((f.endsWith("Url")||f==="heroImage")&&v&&!/^https:\/\//i.test(v))return json({error:f+"-এ https URL দিতে হবে"},400);content[f]=v;}
      pages[body.page]=content;const value=JSON.stringify(pages);
      this.ctx.storage.sql.exec("INSERT INTO admin_audit(action,config_key,changed_at,summary,actor,before_value,after_value) VALUES(?,?,?,?,?,?,?)","UPDATE","page_cms:"+body.page,now,"Page CMS updated: "+body.page,"owner",before===null?null:JSON.stringify(before),JSON.stringify(content));
      this.ctx.storage.sql.exec("INSERT INTO site_config(config_key,config_value,updated_at) VALUES('page_cms',?,?) ON CONFLICT(config_key) DO UPDATE SET config_value=excluded.config_value,updated_at=excluded.updated_at",value,now);
      return json({ok:true,page:body.page,content,updatedAt:now});
    }
    if(url.pathname==="/config"&&request.method==="GET"){
      const row=this.ctx.storage.sql.exec("SELECT config_value, updated_at FROM site_config WHERE config_key = 'announcement'").toArray()[0];
      let announcement={enabled:false,text:"",updatedAt:null};
      if(row){try{announcement={...JSON.parse(row.config_value),updatedAt:row.updated_at}}catch{}}
      return json({announcement});
    }
    if(url.pathname==="/config"&&request.method==="POST"){
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const text=String(body.text||"").trim();
      const enabled=body.enabled===true;
      if(text.length>300)return json({error:"নোটিশ সর্বোচ্চ ৩০০ অক্ষরের হতে পারবে"},400);
      const value=JSON.stringify({enabled,text});
      const previous=this.ctx.storage.sql.exec("SELECT config_value FROM site_config WHERE config_key = 'announcement'").toArray()[0]?.config_value??null;
      this.ctx.storage.sql.exec("INSERT INTO admin_audit(action,config_key,changed_at,summary,actor,before_value,after_value) VALUES(?,?,?,?,?,?,?)","UPDATE","announcement",now,"Notice updated","owner",previous,value);
      this.ctx.storage.sql.exec("INSERT INTO site_config(config_key,config_value,updated_at) VALUES('announcement',?,?) ON CONFLICT(config_key) DO UPDATE SET config_value=excluded.config_value,updated_at=excluded.updated_at",value,now);
      return json({ok:true,announcement:{enabled,text,updatedAt:now}});
    }
    if(url.pathname==="/content"&&request.method==="GET"){
      const row=this.ctx.storage.sql.exec("SELECT config_value, updated_at FROM site_config WHERE config_key = 'homepage_content'").toArray()[0];
      let content={};
      if(row){try{content={...JSON.parse(row.config_value),updatedAt:row.updated_at}}catch{}}
      return json({content});
    }
    if(url.pathname==="/content"&&request.method==="POST"){
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400)}
      const fields=["heroTitle","heroSubtitle","heroPrimaryButton","heroSecondaryButton","featuredTitle","featuredDescription","appDescription"];
      const content={};
      for(const field of fields){
        const value=String(body[field]??"").trim();
        if(value.length>500)return json({error:field+" সর্বোচ্চ ৫০০ অক্ষর হতে পারবে"},400);
        content[field]=value;
      }
      const value=JSON.stringify(content);
      const previous=this.ctx.storage.sql.exec("SELECT config_value FROM site_config WHERE config_key = 'homepage_content'").toArray()[0]?.config_value??null;
      this.ctx.storage.sql.exec("INSERT INTO admin_audit(action,config_key,changed_at,summary,actor,before_value,after_value) VALUES(?,?,?,?,?,?,?)","UPDATE","homepage_content",now,"Homepage CMS updated","owner",previous,value);
      this.ctx.storage.sql.exec("INSERT INTO site_config(config_key,config_value,updated_at) VALUES('homepage_content',?,?) ON CONFLICT(config_key) DO UPDATE SET config_value=excluded.config_value,updated_at=excluded.updated_at",value,now);
      return json({ok:true,content:{...content,updatedAt:now}});
    }
    return json({ error: "Not found" }, 404);
  }
}

// Deployment checkpoint: additive backup and verified-detail routes are ready for Production.

// Code-only deployment checkpoint after detail-route validation ordering fix.

// Deployment trigger: expose expanded medicine detail fields in production.

// Diagnostic redeploy trigger: medicine API failures are being isolated via the production workflow.

// Diagnostic trigger: capture exact search-route database error from production.

// Re-run production diagnostics with detailed search error output enabled.

// Production verification checkpoint: test complete generic medicine detail payloads.

// Production code-only deployment trigger: activate the already-applied doctor data updates.

// 2026-12-17: trigger code-only production deployment after owner-approved doctor batch 0236; no schema changes.

// Production code-only deployment trigger: BMDC editor constraint normalization.
