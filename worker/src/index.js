const SITE_ORIGINS = new Set(["https://sjp-technologies.github.io", "https://medisondhan.github.io"]);
const enc = new TextEncoder();
// Public MediSondhan catalogue/search endpoints are intentionally readable cross-origin.
// Admin mutations remain protected by server-side bearer-token validation.
const corsHeaders = (_request) => ({
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Access-Control-Allow-Headers": "Accept, Content-Type, Authorization",
  "Access-Control-Max-Age": "86400",
  "Content-Type": "application/json; charset=utf-8"
});
function json(data,status=200,request=null) { const headers=request?corsHeaders(request):{"Access-Control-Allow-Origin":"*","Content-Type":"application/json; charset=utf-8"}; return new Response(JSON.stringify(data),{status,headers}); }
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
  try{
    await db.prepare("CREATE TABLE IF NOT EXISTS medisondhan_sso_sessions (token_hash TEXT PRIMARY KEY, expires_at TEXT NOT NULL, created_at TEXT NOT NULL, scope TEXT NOT NULL)").run();
    const digest=new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(token)));
    const hash=[...digest].map(b=>b.toString(16).padStart(2,"0")).join("");
    const row=await db.prepare("SELECT expires_at FROM medisondhan_sso_sessions WHERE token_hash=? AND scope='medisondhan-dev-admin'").bind(hash).first();
    return !!row&&Date.parse(row.expires_at)>Date.now();
  }catch{return false}
}
async function verificationAccessEnabled(db) {
  await db.prepare("CREATE TABLE IF NOT EXISTS admin_settings (setting_key TEXT PRIMARY KEY, setting_value TEXT NOT NULL, updated_at TEXT NOT NULL, updated_by TEXT NOT NULL)").run();
  const row=await db.prepare("SELECT setting_value FROM admin_settings WHERE setting_key='medisondhan_verification_enabled'").first();
  return row?.setting_value!=="false";
}
let ga4TokenCache = { token: "", expiresAt: 0 };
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

export default {
 async fetch(request,env) {
  const url=new URL(request.url);
  // Normalize trailing slashes so browser/proxy URL variants reach the same API routes.
  url.pathname=url.pathname.replace(/\/+$/,"")||"/";
  // Normalize API routes even if a browser, cached page, or hosting layer adds
  // an unexpected prefix to the Worker path. Search requests are identified by
  // their allow-listed type plus q parameter; no data is exposed by this rewrite.
  const searchTypes = ["doctor","facility","diagnostic_test","medicine","health_article","emergency_service"];
  if (request.method === "GET" && url.searchParams.has("q") && searchTypes.includes(String(url.searchParams.get("type") || ""))) {
    url.pathname = "/health-platform/search";
  } else if (request.method === "GET" && url.searchParams.has("id") && ["doctor","facility","diagnostic_test","medicine","health_article","emergency_service"].includes(String(url.searchParams.get("type") || "")) && url.pathname.endsWith("/detail")) {
    url.pathname = "/health-platform/detail";
  }
  if(url.pathname==="/"&&env.ASSETS){
    return env.ASSETS.fetch(request);
  }
  if(url.pathname==="/medisondhan-preview.html"&&env.ASSETS){
    return env.ASSETS.fetch(new Request(new URL("/",request.url),{
      method:"GET",
      headers:request.headers
    }));
  }
  if(request.method==="OPTIONS")return new Response(null,{headers:corsHeaders(request)});
  if(url.pathname==="/__route_probe")return json({ok:true,path:url.pathname,method:request.method,hasDatabase:!!env.MEDISONDHAN_DB,build:"route-probe-20261202"},200,request);
  if(url.pathname==="/health")return json({ok:true,service:"sjp-website-api"},200,request);
  if(url.pathname==="/health-platform/diagnostics"&&request.method==="GET"){
    if(!env.MEDISONDHAN_DB)return json({ok:false,error:"D1 binding missing"},503,request);
    try{
      const tables=await env.MEDISONDHAN_DB.prepare("SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name").all();
      const expected=["facilities","doctors","diagnostic_tests","medicines","medicine_brands","health_articles","emergency_services","search_index","admin_users","audit_logs"];
      const found=(tables.results||[]).map(x=>x.name);
      const missing=expected.filter(x=>!found.includes(x));
      const geoRows=await env.MEDISONDHAN_DB.prepare("SELECT node_type,COUNT(*) AS count FROM geography_nodes GROUP BY node_type").all();
      const geoCounts=Object.fromEntries((geoRows.results||[]).map(row=>[row.node_type,Number(row.count)]));
      const mappedFacilities=await env.MEDISONDHAN_DB.prepare("SELECT COUNT(*) AS n FROM facilities WHERE geography_node_id IS NOT NULL").first();
      const mappedDoctors=await env.MEDISONDHAN_DB.prepare("SELECT COUNT(*) AS n FROM doctors WHERE geography_node_id IS NOT NULL").first();
      const unmappedChattogramFacilities=await env.MEDISONDHAN_DB.prepare("SELECT COUNT(*) AS n FROM facilities WHERE district='Chattogram' AND geography_node_id IS NULL").first();
      const unmappedCmcDoctors=await env.MEDISONDHAN_DB.prepare("SELECT COUNT(*) AS n FROM doctors WHERE workplace_ids_json LIKE '%dghs-facility-10000756%' AND geography_node_id IS NULL").first();
      const geography={counts:geoCounts,mapped:{facilities:Number(mappedFacilities?.n||0),doctors:Number(mappedDoctors?.n||0)},unmapped:{chattogramFacilities:Number(unmappedChattogramFacilities?.n||0),cmcDoctors:Number(unmappedCmcDoctors?.n||0)}};
      // Read-only content inventory. Table names are fixed/allowlisted; status
      // breakdowns are included only when the table actually has that column.
      const contentTables=["facilities","doctors","diagnostic_tests","medicines","medicine_brands","health_articles","emergency_services","medicine_registry_staging"];
      const inventory={};
      for(const table of contentTables){
        if(!found.includes(table))continue;
        const columns=await env.MEDISONDHAN_DB.prepare("PRAGMA table_info("+table+")").all();
        const columnNames=(columns.results||[]).map(c=>c.name);
        const total=await env.MEDISONDHAN_DB.prepare("SELECT COUNT(*) AS n FROM "+table).first();
        const item={total:Number(total?.n||0)};
        if(columnNames.includes("verification_status")){
          const rows=await env.MEDISONDHAN_DB.prepare("SELECT verification_status,COUNT(*) AS count FROM "+table+" GROUP BY verification_status ORDER BY verification_status").all();
          item.byVerificationStatus=Object.fromEntries((rows.results||[]).map(row=>[String(row.verification_status??"NULL"),Number(row.count)]));
        }
        if(table==="medicine_registry_staging"){
          const statusColumn=["review_status","status","import_status"].find(name=>columnNames.includes(name));
          if(statusColumn){
            const rows=await env.MEDISONDHAN_DB.prepare("SELECT "+statusColumn+" AS status,COUNT(*) AS count FROM medicine_registry_staging GROUP BY "+statusColumn+" ORDER BY "+statusColumn).all();
            item.byStatus=Object.fromEntries((rows.results||[]).map(row=>[String(row.status??"NULL"),Number(row.count)]));
          }
        }
        inventory[table]=item;
      }
      const indexRows=await env.MEDISONDHAN_DB.prepare("SELECT entity_type,COUNT(*) AS count FROM search_index GROUP BY entity_type ORDER BY entity_type").all();
      const searchIndex={total:(indexRows.results||[]).reduce((sum,row)=>sum+Number(row.count||0),0),byEntityType:Object.fromEntries((indexRows.results||[]).map(row=>[row.entity_type,Number(row.count)]))};
      return json({ok:missing.length===0,tableCount:found.length,tables:found,missing,geography,dataInventory:inventory,searchIndex},200,request);
    }catch(e){console.error("MediSondhan D1 diagnostics failed",e);return json({ok:false,error:"D1 diagnostics failed",detail:String(e?.message||e).slice(0,300)},502,request)}
  }
  if(url.pathname==="/health-platform/detail"&&request.method==="GET"){
    if(!env.MEDISONDHAN_DB)return json({ok:false,error:"MediSondhan D1 binding is not configured"},503,request);
    const type=String(url.searchParams.get("type")||"");
    const id=String(url.searchParams.get("id")||"").trim();
    const tables={
      doctor:{table:"doctors",fields:"id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,appointment_phone_public,profile_image,last_verified_at"},
      facility:{table:"facilities",fields:"id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,phone_public_json,website,services_json,opening_hours_json,latitude,longitude,last_verified_at"},
      diagnostic_test:{table:"diagnostic_tests",fields:"id,name_bn,name_en,category_id,description_bn,description_en,preparation_bn,preparation_en,price_amount,currency,price_source,price_checked_at,available_facility_ids_json,last_verified_at"},
      medicine:{table:"medicines",fields:"id,generic_name_bn,generic_name_en,dosage_form,strength,general_information_bn,general_information_en,warnings_bn,warnings_en,last_verified_at"}
    };
    if(!tables[type]||!id||id.length>160||!/^[a-zA-Z0-9._:-]+$/.test(id))return json({ok:false,error:"Invalid record type or id"},400,request);
    try{
      const spec=tables[type];
      const record=await env.MEDISONDHAN_DB.prepare("SELECT "+spec.fields+" FROM "+spec.table+" WHERE id=? AND verification_status='verified'").bind(id).first();
      if(!record)return json({ok:false,error:"Verified record not found"},404,request);
      if(type==="medicine"){
        const brands=await env.MEDISONDHAN_DB.prepare("SELECT id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,dosage_form,strength,registration_number,last_verified_at FROM medicine_brands WHERE medicine_id=? AND verification_status='verified' ORDER BY brand_name_bn").bind(id).all();
        record.verified_brands=brands.results||[];
      }
      return json({ok:true,type,record},200,request);
    }catch(e){console.error("MediSondhan detail lookup failed",e);return json({ok:false,error:"Detail service temporarily unavailable"},502,request)}
  }
  if(url.pathname==="/health-platform/search"&&request.method==="GET"){
    if(!env.MEDISONDHAN_DB)return json({error:"MediSondhan D1 binding is not configured"},503,request);
    const raw=String(url.searchParams.get("q")||"").trim();
    if(raw.length<2||raw.length>100)return json({error:"অনুসন্ধানে ২ থেকে ১০০ অক্ষর দিন"},400,request);
    const allowedTypes=["doctor","facility","diagnostic_test","medicine","health_article","emergency_service"];
    const type=String(url.searchParams.get("type")||"");
    if(type&&!allowedTypes.includes(type))return json({error:"Invalid entity type"},400,request);
    const district=String(url.searchParams.get("district")||"").trim().slice(0,80);
    // Normalize common Bengali spelling variants and ignore doctor-title words
    // so queries such as "ডাক্তার বিনয় পাল" match the indexed name "বিনয় পাল".
    const normalizedRaw=raw.toLocaleLowerCase().normalize("NFC").replace(/য়/g,"য়").replace(/[।.,]+/g," ");
    const ignoredTerms=new Set(["ডাক্তার","ডা","ডা.","ডক্টর","অধ্যাপক","প্রফেসর","প্রফ","doctor","dr","dr.","prof","prof.","professor"]);
    const allTokens=normalizedRaw.split(/[\s,;|]+/).filter(Boolean);
    const meaningfulTokens=allTokens.filter(token=>!ignoredTerms.has(token));
    const tokens=(meaningfulTokens.length?meaningfulTokens:allTokens).slice(0,8);
    if(!tokens.length)return json({error:"অনুসন্ধানের জন্য বৈধ শব্দ দিন"},400,request);
    const searchable="LOWER(COALESCE(si.searchable_text,'')||' '||si.display_bn||' '||COALESCE(si.display_en,'')||' '||COALESCE(si.aliases_bn_json,'')||' '||COALESCE(si.aliases_en_json,'')||' '||COALESCE(si.aliases_banglish_json,''))";
    const match=tokens.map(()=>"instr("+searchable+",?)>0").join(" AND ");
    const brandSearchable="LOWER(COALESCE(mb.brand_name_bn,'')||' '||COALESCE(mb.brand_name_en,'')||' '||COALESCE(mb.manufacturer_name_bn,'')||' '||COALESCE(mb.manufacturer_name_en,'')||' '||COALESCE(mb.aliases_bn_json,'')||' '||COALESCE(mb.aliases_en_json,'')||' '||COALESCE(mb.aliases_banglish_json,''))";
    const brandMatch=tokens.map(()=>"instr("+brandSearchable+",?)>0").join(" AND ");
    const typeClause=type?" AND si.entity_type = ?":"";
    const districtClause=district?" AND LOWER(COALESCE(si.district,'')) = LOWER(?)":"";
    const verified=[
      ["doctor","doctors"],["facility","facilities"],["diagnostic_test","diagnostic_tests"],
      ["medicine","medicines"],["health_article","health_articles"],["emergency_service","emergency_services"]
    ];
    // Keep this as one SELECT with EXISTS checks. D1/SQLite enforces a lower
    // compound-SELECT term limit than desktop SQLite, so a six-way UNION fails.
    const verifiedClause=verified.map(([kind,table])=>"(si.entity_type='"+kind+"' AND EXISTS (SELECT 1 FROM "+table+" e WHERE e.id=si.entity_id AND e.verification_status='verified'))").join(" OR ");
    const args=[];
    for(const token of tokens)args.push(token);
    for(const token of tokens)args.push(token);
    if(type)args.push(type);
    if(district)args.push(district);
    const limit=Math.min(30,Math.max(1,Number.parseInt(url.searchParams.get("limit")||"20",10)||20));
    try{
      const sql="SELECT si.entity_type,si.entity_id,si.display_bn,si.display_en,si.district,si.area,si.specialty_or_category,CASE WHEN si.entity_type='medicine' THEN COALESCE((SELECT json_group_array(json_object('id',mb.id,'brand_name_bn',mb.brand_name_bn,'brand_name_en',mb.brand_name_en,'manufacturer_name_bn',mb.manufacturer_name_bn,'manufacturer_name_en',mb.manufacturer_name_en,'dosage_form',mb.dosage_form,'strength',mb.strength,'registration_number',mb.registration_number)) FROM medicine_brands mb WHERE mb.medicine_id=si.entity_id AND mb.verification_status='verified'),'[]') ELSE '[]' END AS alternatives_json FROM search_index si WHERE ("+verifiedClause+") AND ("+match+" OR (si.entity_type='medicine' AND EXISTS (SELECT 1 FROM medicine_brands mb WHERE mb.medicine_id=si.entity_id AND mb.verification_status='verified' AND "+brandMatch+")))"+typeClause+districtClause+" ORDER BY si.display_bn LIMIT ?";
      const result=await env.MEDISONDHAN_DB.prepare(sql).bind(...args,limit).all();
      const results=(result.results||[]).map(row=>{let alternatives=[];try{alternatives=JSON.parse(row.alternatives_json||"[]")}catch{}const {alternatives_json,...item}=row;return {...item,alternatives}});
      return json({ok:true,query:raw,count:results.length,results},200,request);
    }catch(e){console.error("MediSondhan search SQL failed",e);return json({error:"Search service temporarily unavailable",...(url.searchParams.get("debug")==="1"?{detail:String(e?.message||e).slice(0,300)}:{})},502,request)}
  }
  if(url.pathname==="/admin/medicine-registry/import"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    if(!env.MEDISONDHAN_DB)return json({error:"MediSondhan D1 binding is not configured"},503,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const page=Number(body.page||1),limit=Number(body.limit||50);
    if(!Number.isInteger(page)||page<1||page>10000||!Number.isInteger(limit)||limit<1||limit>100)return json({error:"page must be 1–10000 and limit 1–100"},400,request);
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
        statements.push(env.MEDISONDHAN_DB.prepare("INSERT INTO medicine_registry_staging(registry_code,display_name,concept_class,source_name,owner_name,concept_reference_url,source_url,raw_concept_json,import_status,imported_at) VALUES(?,?,?,?,?,?,?,?, 'pending_review',?) ON CONFLICT(registry_code) DO UPDATE SET display_name=excluded.display_name,concept_class=excluded.concept_class,source_name=excluded.source_name,owner_name=excluded.owner_name,concept_reference_url=excluded.concept_reference_url,source_url=excluded.source_url,raw_concept_json=excluded.raw_concept_json,imported_at=excluded.imported_at WHERE medicine_registry_staging.import_status='pending_review'")
          .bind(code,display,conceptClass,source,owner,reference,sourceUrl,JSON.stringify(c),now));
      }
      if(statements.length)await env.MEDISONDHAN_DB.batch(statements);
      const count=await env.MEDISONDHAN_DB.prepare("SELECT COUNT(*) AS total FROM medicine_registry_staging").first();
      const pending=await env.MEDISONDHAN_DB.prepare("SELECT COUNT(*) AS total FROM medicine_registry_staging WHERE import_status='pending_review'").first();
      await env.MEDISONDHAN_DB.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot) VALUES(?,?,?,?,?)")
        .bind("owner","DGDA_REGISTRY_PAGE_IMPORTED","medicine_registry_staging","page:"+page,JSON.stringify({received:concepts.length,staged:statements.length,skipped,total:count?.total||0,pending:pending?.total||0,sourceUrl})).run();
      return json({ok:true,source:"DGHS OCL / DGDA Registered Drugs ValueSet",page,limit,received:concepts.length,staged:statements.length,skipped,totalStaged:count?.total||0,pendingReview:pending?.total||0,nextPage:concepts.length===limit?page+1:null,publiclyVisible:false,message:"সব রেকর্ড pending_review অবস্থায় রাখা হয়েছে; কোনো বিকল্প ব্র্যান্ড পাবলিক সার্চে প্রকাশ করা হয়নি।"},200,request);
    }catch(e){console.error("DGDA registry import failed",e);return json({error:"Registry import failed",detail:String(e?.message||e).slice(0,300)},502,request)}
  }
  if(url.pathname==="/admin/medisondhan-login"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Forbidden origin"},403,request);
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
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
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
    let loginStage="parse_request";
    try{
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
      const centralToken=String(body.centralToken||"");
      if(!centralToken||centralToken.length>1000)return json({error:"Central Admin session token required"},400,request);
      loginStage="validate_central_session_signature";
      // Verify the Central Admin token inside its existing Worker.
      // The signing secret stays only on that Worker; Dev uses an in-account service binding.
      if(!env.CENTRAL_ADMIN)return json({error:"Central Admin verifier service binding is not configured"},503,request);
      const verifyRequest=new Request("https://sjp-website-api.internal/__internal/admin/session-check",{
        method:"POST",
        headers:{Authorization:"Bearer "+centralToken}
      });
      const verifyResponse=await env.CENTRAL_ADMIN.fetch(verifyRequest);
      let verifyPayload;
      try{verifyPayload=await verifyResponse.json()}catch{throw new Error("Central Admin verifier returned non-JSON (HTTP "+verifyResponse.status+")")}
      if(verifyResponse.status===401)return json({error:"Central Admin session is invalid or expired"},401,request);
      if(!verifyResponse.ok||verifyPayload?.ok!==true||verifyPayload?.scope!=="admin"){
        throw new Error("Central Admin verifier unavailable or returned an unexpected response (HTTP "+verifyResponse.status+")");
      }
      loginStage="create_dev_session";
      const bytes=crypto.getRandomValues(new Uint8Array(32));
      const token=b64url(bytes);
      const digest=new Uint8Array(await crypto.subtle.digest("SHA-256",enc.encode(token)));
      const hash=[...digest].map(b=>b.toString(16).padStart(2,"0")).join("");
      const now=new Date(),expiresAt=new Date(now.getTime()+8*60*60*1000).toISOString();
      await env.MEDISONDHAN_DB.prepare("CREATE TABLE IF NOT EXISTS medisondhan_sso_sessions (token_hash TEXT PRIMARY KEY, expires_at TEXT NOT NULL, created_at TEXT NOT NULL, scope TEXT NOT NULL)").run();
      await env.MEDISONDHAN_DB.prepare("DELETE FROM medisondhan_sso_sessions WHERE expires_at<=?").bind(now.toISOString()).run();
      await env.MEDISONDHAN_DB.prepare("INSERT INTO medisondhan_sso_sessions(token_hash,expires_at,created_at,scope) VALUES(?,?,?,'medisondhan-dev-admin')").bind(hash,expiresAt,now.toISOString()).run();
      return json({ok:true,token,expiresIn:28800,scope:"medisondhan-dev-admin"},200,request);
    }catch(e){return json({error:"Central Admin session verification failed",detail:"Stage: "+loginStage+"; "+String(e?.message||e).slice(0,180)},502,request)}
  }
  if(url.pathname==="/admin/verification-access"&&(request.method==="GET"||request.method==="POST")){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Unauthorized"},401,request);
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
    if(!(await validMediAdminToken(request,env.MEDISONDHAN_DB,env)))return json({error:"Unauthorized or expired MediSondhan session"},401,request);
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
    try{
      await env.MEDISONDHAN_DB.prepare("CREATE TABLE IF NOT EXISTS admin_settings (setting_key TEXT PRIMARY KEY, setting_value TEXT NOT NULL, updated_at TEXT NOT NULL, updated_by TEXT NOT NULL)").run();
      if(request.method==="POST"){
        let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
        if(typeof body.enabled!=="boolean")return json({error:"enabled must be true or false"},400,request);
        const before=await verificationAccessEnabled(env.MEDISONDHAN_DB),now=new Date().toISOString(),value=body.enabled?"true":"false";
        await env.MEDISONDHAN_DB.prepare("INSERT INTO admin_settings(setting_key,setting_value,updated_at,updated_by) VALUES('medisondhan_verification_enabled',?,?, 'owner') ON CONFLICT(setting_key) DO UPDATE SET setting_value=excluded.setting_value,updated_at=excluded.updated_at,updated_by=excluded.updated_by").bind(value,now).run();
        await env.MEDISONDHAN_DB.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)").bind("owner","VERIFICATION_ACCESS_CHANGED","admin_settings","medisondhan_verification_enabled",JSON.stringify({enabled:before}),JSON.stringify({enabled:body.enabled,updatedAt:now})).run();
      }
      const enabled=await verificationAccessEnabled(env.MEDISONDHAN_DB);
      return json({ok:true,enabled},200,request);
    }catch(e){return json({error:"Verification access setting failed",detail:String(e?.message||e).slice(0,250)},502,request)}
  }
  // Owner-only universal content editor for the isolated Dev database.
  // All table names are fixed by an allowlist and all editable columns come
  // from PRAGMA metadata; record IDs and ownership timestamps stay immutable.
  if(url.pathname==="/admin/content-records"&&(request.method==="GET"||request.method==="POST")){
    const database=env.MEDISONDHAN_DB;
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!database||
       !(await validMediAdminToken(request,database,env))){
      return json({error:"Unauthorized or Dev database unavailable"},401,request);
    }
    const allowedTables=new Set(["doctors","facilities","diagnostic_tests","medicines","medicine_brands","health_articles","emergency_services","geography_nodes"]);
    const type=String(url.searchParams.get("type")||"");
    if(!allowedTables.has(type))return json({error:"Unsupported content type"},400,request);
    try{
      const schema=await database.prepare("PRAGMA table_info("+type+")").all();
      const schemaRows=schema.results||[];
      const columns=schemaRows.map(x=>x.name);
      if(!columns.includes("id"))return json({error:"This Dev content type is not present or has no stable ID column"},404,request);
      if(request.method==="GET"){
        const q=String(url.searchParams.get("q")||"").trim().slice(0,120);
        const limit=Math.min(100,Math.max(1,Number.parseInt(url.searchParams.get("limit")||"30",10)||30));
        const offset=Math.max(0,Number.parseInt(url.searchParams.get("offset")||"0",10)||0);
        const searchable=["id","name_bn","name_en","generic_name_bn","generic_name_en","brand_name_bn","brand_name_en","facility_name_bn","facility_name_en","title_bn","title_en","service_name_bn","service_name_en","node_name_bn","node_name_en","node_type"].filter(x=>columns.includes(x));
        let where="",args=[];
        if(q&&searchable.length){
          where=" WHERE ("+searchable.map(x=>x+" LIKE ?").join(" OR ")+")";
          args=searchable.map(()=>"%" + q + "%");
        }
        const includeArchived=url.searchParams.get("includeArchived")==="true";
        if(!includeArchived){
          where+=(where?" AND ":" WHERE ")+"NOT EXISTS (SELECT 1 FROM admin_content_state acs WHERE acs.entity_type='"+type+"' AND acs.entity_id="+type+".id AND acs.state='archived')";
        }
        const order=columns.includes("updated_at")?"updated_at DESC, id":"id";
        const [rows,count,archivedRows]=await Promise.all([
          database.prepare("SELECT * FROM "+type+where+" ORDER BY "+order+" LIMIT ? OFFSET ?").bind(...args,limit,offset).all(),
          database.prepare("SELECT COUNT(*) AS total FROM "+type+where).bind(...args).first(),
          database.prepare("SELECT entity_id FROM admin_content_state WHERE entity_type=? AND state='archived'").bind(type).all()
        ]);
        const archived=new Set((archivedRows.results||[]).map(x=>String(x.entity_id)));
        const visible=(rows.results||[]).map(row=>({...row,_admin_archived:archived.has(String(row.id))}));
        return json({
          ok:true,type,total:Number(count?.total||0),limit,offset,
          columns,
          schema:schemaRows.map(x=>({name:x.name,type:x.type,notnull:x.notnull,pk:x.pk,defaultValue:x.dflt_value})),
          results:visible
        },200,request);
      }
      let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
      const fields=body.fields&&typeof body.fields==="object"&&!Array.isArray(body.fields)?body.fields:{};
      const action=String(body.action||"save");
      const protectedColumns=new Set(["id","created_at","created_by","updated_at","updated_by","data_version"]);
      const editable=Object.entries(fields).filter(([key,value])=>
        columns.includes(key)&&!protectedColumns.has(key)&&value!==undefined
      );
      if(action==="create"){
        const id=String(body.id||type.replace(/s$/,"")+"-"+crypto.randomUUID()).trim();
        if(!id||id.length>160||!/^[a-zA-Z0-9._:-]+$/.test(id))return json({error:"Invalid record ID"},400,request);
        const insertFields=[["id",id],...editable.filter(([key])=>key!=="verification_status")];
        if(columns.includes("verification_status"))insertFields.push(["verification_status","draft"]);
        if(columns.includes("created_by"))insertFields.push(["created_by","owner"]);
        if(columns.includes("updated_by"))insertFields.push(["updated_by","owner"]);
        const keys=insertFields.map(([key])=>key);
        const values=insertFields.map(([,value])=>typeof value==="object"&&value!==null?JSON.stringify(value):value);
        const now=new Date().toISOString();
        if(columns.includes("created_at")){keys.push("created_at");values.push(now)}
        if(columns.includes("updated_at")){keys.push("updated_at");values.push(now)}
        const created=Object.fromEntries(insertFields);
        try{
          const result=await database.batch([
            database.prepare("INSERT INTO "+type+"("+keys.join(",")+") VALUES("+keys.map(()=>" ?").join(",")+")").bind(...values),
            database.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)")
              .bind("owner","ADMIN_CONTENT_CREATE",type,id,null,JSON.stringify(created))
          ]);
          if(Number(result[0]?.meta?.changes||0)!==1)return json({error:"Record creation did not complete"},409,request);
          return json({ok:true,type,id,action:"create",record:created},201,request);
        }catch(error){
          return json({error:"Record creation failed; required fields or constraints may be missing",detail:String(error?.message||error).slice(0,300)},400,request);
        }
      }
      const id=String(body.id||"").trim();
      if(!id||id.length>160)return json({error:"Valid immutable record ID required"},400,request);
      const current=await database.prepare("SELECT * FROM "+type+" WHERE id=?").bind(id).first();
      if(!current)return json({error:"Record not found"},404,request);
      if(action==="archive"||action==="restore"){
        if(!columns.includes("verification_status"))return json({error:"This record type cannot be safely archived"},400,request);
        const state=action==="archive"?"archived":"active",now=new Date().toISOString();
        const before=await database.prepare("SELECT * FROM admin_content_state WHERE entity_type=? AND entity_id=?").bind(type,id).first();
        const previousStatus=action==="archive"?String(current.verification_status||"draft"):String(before?.previous_status||"draft");
        if(action==="restore"&&(!before||before.state!=="archived"))return json({error:"Record is not archived"},409,request);
        const set=["verification_status=?","updated_at=?"];
        const values=[action==="archive"?"draft":previousStatus,now];
        if(columns.includes("updated_by")){set.push("updated_by=?");values.push("owner")}
        if(columns.includes("data_version"))set.push("data_version=data_version+1");
        values.push(id);
        const result=await database.batch([
          database.prepare("UPDATE "+type+" SET "+set.join(",")+" WHERE id=?").bind(...values),
          database.prepare("INSERT INTO admin_content_state(entity_type,entity_id,state,previous_status,updated_at,updated_by) VALUES(?,?,?,?,?,'owner') ON CONFLICT(entity_type,entity_id) DO UPDATE SET state=excluded.state,previous_status=excluded.previous_status,updated_at=excluded.updated_at,updated_by='owner'")
            .bind(type,id,state,action==="archive"?previousStatus:(before?.previous_status||"draft"),now),
          database.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)")
            .bind("owner","ADMIN_CONTENT_"+action.toUpperCase(),type,id,JSON.stringify(current),JSON.stringify({verification_status:action==="archive"?"draft":previousStatus,archive_state:state,updated_at:now}))
        ]);
        if(Number(result[0]?.meta?.changes||0)!==1)return json({error:"Archive state change did not complete"},409,request);
        return json({ok:true,type,id,action,state,updatedAt:now},200,request);
      }
      if(!["save","publish","unpublish"].includes(action))return json({error:"Unsupported action"},400,request);
      const updates=editable.filter(([key])=>key!=="verification_status");
      if(action!=="save"){
        if(!columns.includes("verification_status"))return json({error:"This record type has no publication status field"},400,request);
        updates.push(["verification_status",action==="publish"?"verified":"pending_review"]);
        if(columns.includes("last_verified_at"))updates.push(["last_verified_at",action==="publish"?new Date().toISOString():null]);
      }
      if(!updates.length)return json({error:"No editable fields supplied"},400,request);
      const unique=[...new Map(updates).entries()];
      const now=new Date().toISOString(),set=[];
      const values=[];
      for(const [key,value] of unique){
        set.push(key+"=?");
        values.push(typeof value==="object"&&value!==null?JSON.stringify(value):value);
      }
      if(columns.includes("updated_at")){set.push("updated_at=?");values.push(now)}
      if(columns.includes("updated_by")){set.push("updated_by=?");values.push("owner")}
      if(columns.includes("data_version"))set.push("data_version=data_version+1");
      values.push(id);
      const after={...current};for(const [key,value] of unique)after[key]=value;
      const result=await database.batch([
        database.prepare("UPDATE "+type+" SET "+set.join(",")+" WHERE id=?").bind(...values),
        database.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)")
          .bind("owner","ADMIN_CONTENT_"+action.toUpperCase(),type,id,JSON.stringify(current),JSON.stringify(after))
      ]);
      if(Number(result[0]?.meta?.changes||0)!==1)return json({error:"Record update did not complete"},409,request);
      return json({ok:true,type,id,action,updatedAt:now,record:after},200,request);
    }catch(error){
      console.error("Dev Admin content editor failed",String(error?.message||error).slice(0,350));
      return json({error:"Content editor request failed",detail:String(error?.message||error).slice(0,350)},502,request);
    }
  }

  // Owner-only verification workflow for facility and doctor records.
  if(url.pathname==="/admin/verification-queue"&&request.method==="GET"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin")))return json({error:"Unauthorized"},401,request);
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
    if(!(await validMediAdminToken(request,env.MEDISONDHAN_DB,env)))return json({error:"Unauthorized or expired MediSondhan session"},401,request);
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
    if(!(await verificationAccessEnabled(env.MEDISONDHAN_DB)))return json({error:"MediSondhan verification access is disabled by Central Admin"},403,request);
    const type=String(url.searchParams.get("type")||"all");
    const allowed={facilities:"facilities",doctors:"doctors"};
    if(type!=="all"&&!allowed[type])return json({error:"type must be facilities, doctors, or all"},400,request);
    const limit=Math.min(100,Math.max(1,Number.parseInt(url.searchParams.get("limit")||"50",10)||50));
    const offset=Math.max(0,Number.parseInt(url.searchParams.get("offset")||"0",10)||0);
    try{
      const tables=type==="all"?["facilities","doctors"]:[allowed[type]];
      const results=[];
      for(const table of tables){
        const rows=await env.MEDISONDHAN_DB.prepare("SELECT * FROM "+table+" WHERE verification_status='pending_review' ORDER BY created_at,id LIMIT ? OFFSET ?").bind(limit,offset).all();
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
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
    if(!(await validMediAdminToken(request,env.MEDISONDHAN_DB,env)))return json({error:"Unauthorized or expired MediSondhan session"},401,request);
    if(!env.MEDISONDHAN_DB)return json({error:"D1 binding missing"},503,request);
    if(!(await verificationAccessEnabled(env.MEDISONDHAN_DB)))return json({error:"MediSondhan verification access is disabled by Central Admin"},403,request);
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
      const current=await env.MEDISONDHAN_DB.prepare("SELECT * FROM "+table+" WHERE id=?").bind(id).first();
      if(!current)return json({error:"Record not found"},404,request);
      if(current.verification_status!=="pending_review")return json({error:"শুধু pending_review রেকর্ড পর্যালোচনা করা যাবে",currentStatus:current.verification_status},409,request);
      let oldRefs=[];try{oldRefs=JSON.parse(current.source_refs_json||"[]")}catch{}
      const refs=[...new Set([...oldRefs,...evidence])];
      const now=new Date().toISOString();
      const before=JSON.stringify({verification_status:current.verification_status,source_refs:oldRefs});
      const after=JSON.stringify({verification_status:decision,source_refs:refs,review_note:note,reviewed_at:now});
      const update=await env.MEDISONDHAN_DB.prepare("UPDATE "+table+" SET verification_status=?,source_refs_json=?,last_verified_at=?,updated_at=?,updated_by='owner',data_version=data_version+1 WHERE id=? AND verification_status='pending_review'").bind(decision,JSON.stringify(refs),decision==="verified"?now:null,now,id).run();
      if(Number(update.meta?.changes||0)!==1)return json({error:"Record changed during review; reload the queue"},409,request);
      await env.MEDISONDHAN_DB.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot) VALUES(?,?,?,?,?,?)").bind("owner",decision==="verified"?"RECORD_VERIFIED":"RECORD_REJECTED",table,id,before,after).run();
      return json({ok:true,id,entityType:table,verification_status:decision,sourceCount:refs.length,reviewedAt:now},200,request);
    }catch(e){return json({error:"Record review failed",detail:String(e?.message||e).slice(0,250)},502,request)}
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
  if(url.pathname==="/admin/restore"&&request.method==="POST"){
    if(!SITE_ORIGINS.has(request.headers.get("Origin"))||!env.ADMIN_PASSWORD||!(await validToken(request,env.ADMIN_PASSWORD)))return json({error:"Unauthorized"},401,request);
    let body;try{body=await request.json()}catch{return json({error:"Invalid JSON"},400,request)}
    const id=env.VISITOR_STORE.idFromName("global-visitor-store");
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
  const visitorRouteAliases={
    "/health-platform/visit":"/visit",
    "/health-platform/heartbeat":"/heartbeat",
    "/health-platform/stats":"/stats"
  };
  const visitorPath=visitorRouteAliases[url.pathname]||url.pathname;
  if(!["/visit","/heartbeat","/stats","/download-click","/download-report"].includes(visitorPath))return json({error:"Not found"},404,request);
  const id=env.VISITOR_STORE.idFromName("global-visitor-store");
  const visitorUrl=new URL(request.url);
  visitorUrl.pathname=visitorPath;
  return env.VISITOR_STORE.get(id).fetch(new Request(visitorUrl,request));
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
