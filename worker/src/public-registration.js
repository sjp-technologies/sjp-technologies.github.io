import { generateEntityId } from "./entity-identity.js";
const enc = new TextEncoder();
const ORIGIN_ALLOWLIST = new Set(["https://medisondhan.github.io", "https://sjp-technologies.github.io"]);
const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
// Cloudflare Workers WebCrypto rejects PBKDF2 iteration counts above 100,000.
const PBKDF2_ITERATIONS = 100000;

function hex(bytes) { return [...bytes].map(x => x.toString(16).padStart(2, "0")).join(""); }
function b64url(bytes) { let s=""; for (const b of bytes) s += String.fromCharCode(b); return btoa(s).replace(/=/g,"").replace(/\+/g,"-").replace(/\//g,"_"); }
function fromB64url(value) { const s=value.replace(/-/g,"+").replace(/_/g,"/"); return Uint8Array.from(atob(s+"=".repeat((4-s.length%4)%4)),c=>c.charCodeAt(0)); }
async function sha256(value) { return hex(new Uint8Array(await crypto.subtle.digest("SHA-256", typeof value==="string" ? enc.encode(value) : value))); }
function response(json, status, request, corsHeaders) { return new Response(JSON.stringify(json), {status, headers:{...corsHeaders(request), "Cache-Control":"no-store"}}); }
function cleanString(v, max=300) { return String(v ?? "").trim().slice(0,max); }
function normalizeEmail(v) { return cleanString(v,254).toLowerCase(); }
function uuid() { return crypto.randomUUID(); }

async function passwordHash(password) {
  const salt=crypto.getRandomValues(new Uint8Array(16));
  const key=await crypto.subtle.importKey("raw",enc.encode(password),"PBKDF2",false,["deriveBits"]);
  const bits=new Uint8Array(await crypto.subtle.deriveBits({name:"PBKDF2",salt,iterations:PBKDF2_ITERATIONS,hash:"SHA-256"},key,256));
  return "pbkdf2-sha256$"+PBKDF2_ITERATIONS+"$"+b64url(salt)+"$"+b64url(bits);
}
async function passwordMatches(password, stored) {
  try {
    const [algo, rounds, saltText, expectedText]=String(stored||"").split("$");
    if(algo!=="pbkdf2-sha256" || Number(rounds)!==PBKDF2_ITERATIONS || !saltText || !expectedText) return false;
    const key=await crypto.subtle.importKey("raw",enc.encode(password),"PBKDF2",false,["deriveBits"]);
    const actual=new Uint8Array(await crypto.subtle.deriveBits({name:"PBKDF2",salt:fromB64url(saltText),iterations:PBKDF2_ITERATIONS,hash:"SHA-256"},key,256));
    const expected=fromB64url(expectedText);
    if(actual.length!==expected.length)return false;
    let diff=0;for(let i=0;i<actual.length;i++)diff|=actual[i]^expected[i];
    return diff===0;
  } catch { return false; }
}
async function enforceRateLimit(db, scope, key, max, windowSeconds=900) {
  const now=Date.now(), start=new Date(Math.floor(now/(windowSeconds*1000))*windowSeconds*1000).toISOString();
  const keyHash=await sha256(key);
  await db.prepare("INSERT INTO public_auth_rate_limits(scope,key_hash,window_started_at,request_count,updated_at) VALUES(?,?,?,?,?) ON CONFLICT(scope,key_hash,window_started_at) DO UPDATE SET request_count=request_count+1,updated_at=excluded.updated_at")
    .bind(scope,keyHash,start,1,new Date(now).toISOString()).run();
  const row=await db.prepare("SELECT request_count FROM public_auth_rate_limits WHERE scope=? AND key_hash=? AND window_started_at=?").bind(scope,keyHash,start).first();
  return Number(row?.request_count||0)<=max;
}

// Registration checks both rate-limit buckets in one journaled write batch.
// This avoids two separate durable-journal/database write cycles per signup.
async function enforceRegistrationRateLimits(db, ip, email) {
  const now=Date.now(), startedAt=new Date(Math.floor(now/900000)*900000).toISOString();
  const updatedAt=new Date(now).toISOString();
  const [ipHash,emailHash]=await Promise.all([sha256(ip),sha256(email)]);
  const upsert="INSERT INTO public_auth_rate_limits(scope,key_hash,window_started_at,request_count,updated_at) VALUES(?,?,?,?,?) ON CONFLICT(scope,key_hash,window_started_at) DO UPDATE SET request_count=request_count+1,updated_at=excluded.updated_at";
  await db.batch([
    db.prepare(upsert).bind("register_ip",ipHash,startedAt,1,updatedAt),
    db.prepare(upsert).bind("register_email",emailHash,startedAt,1,updatedAt)
  ]);
  const [ipRow,emailRow]=await Promise.all([
    db.prepare("SELECT request_count FROM public_auth_rate_limits WHERE scope=? AND key_hash=? AND window_started_at=?").bind("register_ip",ipHash,startedAt).first(),
    db.prepare("SELECT request_count FROM public_auth_rate_limits WHERE scope=? AND key_hash=? AND window_started_at=?").bind("register_email",emailHash,startedAt).first()
  ]);
  return Number(ipRow?.request_count||0)<=8 && Number(emailRow?.request_count||0)<=4;
}
function originAllowed(request) {
  const origin=request.headers.get("Origin");
  return !!origin && ORIGIN_ALLOWLIST.has(origin);
}
function ipOf(request) { return cleanString(request.headers.get("CF-Connecting-IP")||"unknown",80); }
async function getSession(request, db) {
  const auth=request.headers.get("Authorization")||"";
  const token=auth.startsWith("Bearer ")?auth.slice(7):"";
  if(!token || token.length>200)return null;
  const hash=await sha256(token);
  const row=await db.prepare("SELECT s.user_id,s.expires_at,u.email,u.account_status,u.email_verified_at FROM public_user_sessions s JOIN public_users u ON u.id=s.user_id WHERE s.session_token_hash=? AND s.revoked_at IS NULL").bind(hash).first();
  if(!row || row.account_status!=="active" || Date.parse(row.expires_at)<=Date.now())return null;
  await db.prepare("UPDATE public_user_sessions SET last_seen_at=? WHERE session_token_hash=?").bind(new Date().toISOString(),hash).run();
  return {id:row.user_id,email:row.email,emailVerified:!!row.email_verified_at,sessionHash:hash};
}
function safeJson(value) { try { const v=JSON.parse(value||"{}"); return v&&typeof v==="object"&&!Array.isArray(v)?v:{}; } catch { return {}; } }

export async function handlePublicRegistrationRequest({request, env, db, corsHeaders, isAdmin}) {
  const url=new URL(request.url), path=url.pathname, method=request.method;
  const routes=new Set([
    "/health-platform/auth/register","/health-platform/auth/login","/health-platform/auth/session","/health-platform/auth/logout",
    "/health-platform/doctor-submissions","/health-platform/medicine-submissions",
    "/health-platform/my-doctor-submissions","/health-platform/my-medicine-submissions",
    "/admin/doctor-submissions","/admin/doctor-submission-review",
    "/admin/medicine-submissions","/admin/medicine-submission-review",
    "/admin/doctor-verification-checks","/admin/doctor-submission-verification",
    "/admin/doctor-submission-approve","/admin/medicine-submission-approve","/admin/master-data-identity"
  ]);
  if(!routes.has(path))return null;
  if(!db || !env.MEDISONDHAN_JOURNAL)return response({ok:false,error:"Registration service temporarily unavailable"},503,request,corsHeaders);
  if(!originAllowed(request))return response({ok:false,error:"Forbidden origin"},403,request,corsHeaders);
  if(method==="OPTIONS")return new Response(null,{status:204,headers:corsHeaders(request)});
  const now=new Date().toISOString();

  if(path==="/health-platform/auth/register" && method==="POST") {
    let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
    const email=normalizeEmail(body.email), password=String(body.password||"");
    if(!EMAIL_RE.test(email)||email.length>254||password.length<10||password.length>128||body.terms_accepted!==true)
      return response({ok:false,error:"সঠিক ইমেইল এবং অন্তত ১০ অক্ষরের পাসওয়ার্ড দিন।"},400,request,corsHeaders);
    try {
      if(!await enforceRegistrationRateLimits(db,ipOf(request),email))
        return response({ok:false,error:"অনেকবার চেষ্টা হয়েছে। কিছুক্ষণ পরে আবার চেষ্টা করুন।"},429,request,corsHeaders);
      const existing=await db.prepare("SELECT id FROM public_users WHERE email_normalized=?").bind(email).first();
      if(existing)return response({ok:false,error:"এই ইমেইলে অ্যাকাউন্ট আছে। লগইন করুন অথবা পাসওয়ার্ড রিসেট সহায়তা নিন।"},409,request,corsHeaders);
      const id=uuid(), hash=await passwordHash(password);
      await db.prepare("INSERT INTO public_users(id,email,email_normalized,password_hash,terms_accepted_at,account_status,email_verified_at,created_at) VALUES(?,?,?,?,?, 'active', NULL, ?)")
        .bind(id,email,email,hash,now,now).run();
      return response({ok:true,message:"অ্যাকাউন্ট তৈরি হয়েছে। এখন লগইন করুন।",user:{id,email}},201,request,corsHeaders);
    } catch(error) {
      const detail=String(error?.message||error).slice(0,300);
      if(detail.toLowerCase().includes("unique"))return response({ok:false,error:"এই ইমেইলে অ্যাকাউন্ট আছে। লগইন করুন।"},409,request,corsHeaders);
      console.error("Public account registration database operation failed",detail);
      return response({ok:false,error:"রেজিস্ট্রেশন সার্ভারে সাময়িক সমস্যা হয়েছে। অনুগ্রহ করে কিছুক্ষণ পরে আবার চেষ্টা করুন।"},503,request,corsHeaders);
    }
  }

  if(path==="/health-platform/auth/login" && method==="POST") {
    let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
    const email=normalizeEmail(body.email), password=String(body.password||"");
    if(!EMAIL_RE.test(email)||password.length>128)return response({ok:false,error:"ইমেইল অথবা পাসওয়ার্ড সঠিক নয়।"},401,request,corsHeaders);
    if(!await enforceRateLimit(db,"login_ip",ipOf(request),15)||!await enforceRateLimit(db,"login_email",email,8))
      return response({ok:false,error:"অনেকবার চেষ্টা হয়েছে। ১৫ মিনিট পরে আবার চেষ্টা করুন।"},429,request,corsHeaders);
    const user=await db.prepare("SELECT id,email,password_hash,account_status,email_verified_at FROM public_users WHERE email_normalized=?").bind(email).first();
    if(!user || user.account_status!=="active" || !await passwordMatches(password,user.password_hash))
      return response({ok:false,error:"ইমেইল অথবা পাসওয়ার্ড সঠিক নয়।"},401,request,corsHeaders);
    if(env.PUBLIC_EMAIL_VERIFICATION_REQUIRED==="true" && !user.email_verified_at)return response({ok:false,error:"লগইনের আগে ইমেইল ভেরিফিকেশন সম্পন্ন করুন।"},403,request,corsHeaders);
    const raw=b64url(crypto.getRandomValues(new Uint8Array(32))), tokenHash=await sha256(raw), expires=new Date(Date.now()+14*86400000).toISOString();
    await db.prepare("INSERT INTO public_user_sessions(session_token_hash,user_id,expires_at,created_at,last_seen_at) VALUES(?,?,?,?,?)")
      .bind(tokenHash,user.id,expires,now,now).run();
    await db.prepare("UPDATE public_users SET last_login_at=? WHERE id=?").bind(now,user.id).run();
    return response({ok:true,token:raw,expiresAt:expires,user:{id:user.id,email:user.email,emailVerified:!!user.email_verified_at}},200,request,corsHeaders);
  }

  if(path==="/health-platform/auth/session" && method==="GET") {
    const session=await getSession(request,db);
    return session?response({ok:true,user:{id:session.id,email:session.email,emailVerified:session.emailVerified}},200,request,corsHeaders)
      :response({ok:false,error:"লগইন সেশন পাওয়া যায়নি। আবার লগইন করুন।"},401,request,corsHeaders);
  }

  if(path==="/health-platform/auth/logout" && method==="POST") {
    const session=await getSession(request,db);
    if(session)await db.prepare("UPDATE public_user_sessions SET revoked_at=? WHERE session_token_hash=?").bind(now,session.sessionHash).run();
    return response({ok:true},200,request,corsHeaders);
  }

  if(path==="/health-platform/doctor-submissions" && method==="POST") {
    const session=await getSession(request,db);if(!session)return response({ok:false,error:"প্রথমে লগইন করুন।"},401,request,corsHeaders);
    if(env.PUBLIC_EMAIL_VERIFICATION_REQUIRED==="true"&&!session.emailVerified)return response({ok:false,error:"তথ্য জমা দেওয়ার আগে ইমেইল ভেরিফিকেশন সম্পন্ন করুন।"},403,request,corsHeaders);
    let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
    const category=cleanString(body.professional_category,20).toLowerCase();
    const authority=({mbbs:"bmdc",bds:"bmdc",unani:"bbuasm",ayurvedic:"bbuasm",homeopathic:"bhmec"})[category];
    const name=cleanString(body.full_name,160), degree=cleanString(body.qualification,240), specialty=cleanString(body.specialty,160);
    const phone=cleanString(body.contact_phone,40), designation=cleanString(body.designation,160), institution=cleanString(body.institution,240);
    const registration=cleanString(body.registration_number,100).replace(/\s+/g,"").toUpperCase();
    const workplaces=Array.isArray(body.workplaces)?body.workplaces.map(x=>cleanString(x,240)).filter(Boolean).slice(0,10):[];
    if(!authority||!name||!degree||!specialty||!phone||!designation||!institution||!registration||!workplaces.length)
      return response({ok:false,error:"নাম, চিকিৎসক শ্রেণি, যোগ্যতা, বিশেষজ্ঞতা, ফোন, পদবি, সরকারি রেজিস্ট্রেশন নম্বর ও অন্তত একটি কর্মস্থল আবশ্যক।"},400,request,corsHeaders);
    if(!/^[+0-9()\- ]{7,25}$/.test(phone))return response({ok:false,error:"সঠিক যোগাযোগ নম্বর দিন।"},400,request,corsHeaders);
    const duplicate=await db.prepare("SELECT id FROM doctor_submissions WHERE registration_authority=? AND registration_number_normalized=? AND status<>'rejected' LIMIT 1").bind(authority,registration).first();
    if(duplicate)return response({ok:false,error:"এই পেশাগত রেজিস্ট্রেশন নম্বর দিয়ে একটি আবেদন আগে জমা হয়েছে।"},409,request,corsHeaders);
    const id=uuid(), role=body.submitter_role==="representative"?"representative":"doctor";
    const payload={full_name:name,professional_category:category,qualification:degree,specialty,contact_phone:phone,institution,designation,registration_authority:authority,registration_number:registration,workplaces,submitter_role:role,consent:body.consent===true};
    if(!payload.consent)return response({ok:false,error:"তথ্য জমা দেওয়ার আগে সম্মতি প্রদান করুন।"},400,request,corsHeaders);
    await db.prepare("INSERT INTO doctor_submissions(id,submitted_by_user_id,submitter_role,professional_category,registration_authority,registration_number_normalized,designation,workplaces_json,payload_json,status,created_at,updated_at) VALUES(?,?,?,?,?,?,?,?,?,'pending_review',?,?)")
      .bind(id,session.id,role,category,authority,registration,designation,JSON.stringify(workplaces),JSON.stringify(payload),now,now).run();
    return response({ok:true,id,status:"pending_review",message:"আবেদন গ্রহণ করা হয়েছে। যাচাই ও অনুমোদনের আগে এটি প্রকাশিত হবে না।"},201,request,corsHeaders);
  }

  if(path==="/health-platform/medicine-submissions" && method==="POST") {
    const session=await getSession(request,db);if(!session)return response({ok:false,error:"প্রথমে লগইন করুন।"},401,request,corsHeaders);
    if(env.PUBLIC_EMAIL_VERIFICATION_REQUIRED==="true"&&!session.emailVerified)return response({ok:false,error:"তথ্য জমা দেওয়ার আগে ইমেইল ভেরিফিকেশন সম্পন্ন করুন।"},403,request,corsHeaders);
    let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
    const fields={generic_name:cleanString(body.generic_name,160),brand_name:cleanString(body.brand_name,160),manufacturer:cleanString(body.manufacturer,180),composition:cleanString(body.composition,500),strength:cleanString(body.strength,120),dosage_form:cleanString(body.dosage_form,100),route:cleanString(body.route,100),pack_size:cleanString(body.pack_size,120),price_unit:cleanString(body.price_unit,80),dgda_registration_number:cleanString(body.dgda_registration_number,100)};
    const min=Number(body.price_min_amount), max=body.price_max_amount===""||body.price_max_amount==null?null:Number(body.price_max_amount);
    if(Object.entries(fields).some(([k,v])=>!v&&k!=="dgda_registration_number")||!Number.isFinite(min)||min<=0||(max!==null&&(!Number.isFinite(max)||max<min)))
      return response({ok:false,error:"Generic, Brand, Manufacturer, Composition, Strength, Dosage Form, Route, Pack Size ও বৈধ Price Min আবশ্যক।"},400,request,corsHeaders);
    if(body.consent!==true)return response({ok:false,error:"তথ্য জমা দেওয়ার আগে সম্মতি প্রদান করুন।"},400,request,corsHeaders);
    const payload={...fields,price_min_amount:min,price_max_amount:max,submitted_note:cleanString(body.note,500)};
    const id=uuid();
    await db.prepare("INSERT INTO medicine_submissions(id,submitted_by_user_id,payload_json,dgda_match_status,status,created_at,updated_at) VALUES(?,?,?,'not_checked','pending_review',?,?)")
      .bind(id,session.id,JSON.stringify(payload),now,now).run();
    return response({ok:true,id,status:"pending_review",message:"ওষুধের তথ্য গ্রহণ করা হয়েছে। Admin যাচাইয়ের আগে প্রকাশিত হবে না।"},201,request,corsHeaders);
  }

  if((path==="/health-platform/my-doctor-submissions"||path==="/health-platform/my-medicine-submissions") && method==="GET") {
    const session=await getSession(request,db);if(!session)return response({ok:false,error:"প্রথমে লগইন করুন।"},401,request,corsHeaders);
    const table=path.includes("doctor")?"doctor_submissions":"medicine_submissions";
    const rows=await db.prepare("SELECT id,status,created_at,updated_at,review_note FROM "+table+" WHERE submitted_by_user_id=? ORDER BY created_at DESC LIMIT 100").bind(session.id).all();
    return response({ok:true,results:rows.results||[]},200,request,corsHeaders);
  }

  if(path.startsWith("/admin/")) {
    if(!await isAdmin(request,db,env))return response({ok:false,error:"Unauthorized"},401,request,corsHeaders);
    if(path==="/admin/master-data-identity" && method==="GET") {
      const counts=await db.prepare("WITH entity_types(entity_type) AS (VALUES ('doctor'),('medicine_generic'),('medicine_brand'),('medicine_product'),('hospital'),('clinic'),('diagnostic_center'),('diagnostic_test')) SELECT t.entity_type,COUNT(i.entity_id) AS total_records FROM entity_types t LEFT JOIN master_data_identity i ON i.entity_type=t.entity_type GROUP BY t.entity_type ORDER BY t.entity_type").all();
      const duplicates=await db.prepare("SELECT entity_type,canonical_key,matching_records,entity_ids,names FROM master_data_identity_duplicate_candidates ORDER BY matching_records DESC,entity_type,canonical_key LIMIT 100").all();
      const aliases=await db.prepare("SELECT entity_type,COUNT(*) AS total_aliases FROM master_data_identity_aliases GROUP BY entity_type ORDER BY entity_type").all();
      return response({ok:true,counts:counts.results||[],duplicate_candidates:duplicates.results||[],aliases:aliases.results||[]},200,request,corsHeaders);
    }
    if(path==="/admin/doctor-verification-checks" && method==="GET") {
      const id=cleanString(url.searchParams.get("id"),80);
      if(!id)return response({ok:false,error:"Doctor submission ID required"},400,request,corsHeaders);
      const rows=await db.prepare("SELECT id,doctor_submission_id,authority_code,method,result,source_reference,checked_by,checked_at,discrepancy_note,admin_decision,admin_decided_by,admin_decided_at FROM doctor_verification_checks WHERE doctor_submission_id=? ORDER BY checked_at DESC LIMIT 50").bind(id).all();
      return response({ok:true,results:rows.results||[]},200,request,corsHeaders);
    }
    if(path==="/admin/doctor-submission-verification" && method==="POST") {
      let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
      const id=cleanString(body.id,80);
      const methodName=cleanString(body.method,40);
      const result=cleanString(body.result,30);
      const sourceReference=cleanString(body.source_reference,500);
      const discrepancy=cleanString(body.discrepancy_note,1000);
      const decision=cleanString(body.admin_decision,30);
      const allowedMethods=["official_public_register","official_written_response","official_document_review","manual_contact"];
      const allowedResults=["match_candidate","no_match","ambiguous","unavailable","confirmed","failed"];
      if(!id||!allowedMethods.includes(methodName)||!allowedResults.includes(result)||!["verified","failed","manual_review"].includes(decision))
        return response({ok:false,error:"Invalid verification details"},400,request,corsHeaders);
      if(decision==="verified"&&result!=="confirmed")
        return response({ok:false,error:"Verified সিদ্ধান্তের জন্য নিশ্চিত professional identity match আবশ্যক।"},400,request,corsHeaders);
      if(decision==="verified"&&(!sourceReference||!discrepancy))
        return response({ok:false,error:"Verified সিদ্ধান্তের জন্য প্রমাণের রেফারেন্স ও যাচাই নোট আবশ্যক।"},400,request,corsHeaders);
      if(decision==="failed"&&!["no_match","failed"].includes(result))
        return response({ok:false,error:"Failed সিদ্ধান্তের জন্য no_match বা failed ফলাফল আবশ্যক।"},400,request,corsHeaders);
      const submission=await db.prepare("SELECT id,professional_category,registration_authority FROM doctor_submissions WHERE id=?").bind(id).first();
      if(!submission)return response({ok:false,error:"Doctor submission not found"},404,request,corsHeaders);
      const expected=({mbbs:"bmdc",bds:"bmdc",unani:"bbuasm",ayurvedic:"bbuasm",homeopathic:"bhmec"})[submission.professional_category];
      if(!expected||expected!==submission.registration_authority)
        return response({ok:false,error:"Professional authority/category mismatch; verification blocked."},409,request,corsHeaders);
      const checkId=uuid();
      await db.prepare("INSERT INTO doctor_verification_checks(id,doctor_submission_id,authority_code,method,result,source_reference,checked_by,checked_at,discrepancy_note,admin_decision,admin_decided_by,admin_decided_at) VALUES(?,?,?,?,?,?,?,?,?,?,?,?)")
        .bind(checkId,id,expected,methodName,result,sourceReference,"admin",now,discrepancy,decision,"admin",now).run();
      const nextStatus=decision==="verified"?"verified":decision==="failed"?"failed":"manual_review";
      await db.prepare("UPDATE doctor_submissions SET professional_verification_status=?,updated_at=? WHERE id=?")
        .bind(nextStatus,now,id).run();
      return response({ok:true,id,checkId,professional_verification_status:nextStatus,submission_status:"pending_review"},200,request,corsHeaders);
    }
    if(path==="/admin/doctor-submission-approve" && method==="POST") {
      let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
      const id=cleanString(body.id,80), note=cleanString(body.note,1000);
      if(!id||note.length<10)return response({ok:false,error:"Submission ID এবং কমপক্ষে ১০ অক্ষরের অনুমোদন নোট দিন।"},400,request,corsHeaders);
      const sub=await db.prepare("SELECT * FROM doctor_submissions WHERE id=?").bind(id).first();
      if(!sub)return response({ok:false,error:"Doctor submission পাওয়া যায়নি।"},404,request,corsHeaders);
      if(sub.status==="approved")return response({ok:false,error:"এই আবেদন ইতিমধ্যে প্রকাশিত হয়েছে।"},409,request,corsHeaders);
      if(!["pending_review","reviewing","needs_changes"].includes(sub.status))return response({ok:false,error:"Rejected বা অনুপযুক্ত অবস্থার আবেদন প্রকাশ করা যাবে না।"},409,request,corsHeaders);
      if(sub.professional_verification_status!=="verified")return response({ok:false,error:"সরকারি পেশাগত নিবন্ধন Verified না হওয়া পর্যন্ত প্রকাশ করা যাবে না।"},409,request,corsHeaders);
      const payload=safeJson(sub.payload_json), workplaces=JSON.parse(sub.workplaces_json||"[]");
      const fullName=cleanString(payload.full_name,160), qualification=cleanString(payload.qualification,240);
      const specialty=cleanString(payload.specialty,160), designation=cleanString(sub.designation,160);
      const institution=cleanString(payload.institution,240), phone=cleanString(payload.contact_phone,40);
      if(!fullName||!qualification||!specialty||!designation||!institution||!phone||!workplaces.length)
        return response({ok:false,error:"প্রকাশের জন্য প্রয়োজনীয় চিকিৎসক প্রোফাইলের তথ্য অসম্পূর্ণ।"},409,request,corsHeaders);
      const existing=await db.prepare("SELECT id FROM doctors WHERE registration_authority=? AND registration_number_normalized=? LIMIT 1").bind(sub.registration_authority,sub.registration_number_normalized).first();
      if(existing)return response({ok:false,error:"এই সরকারি নিবন্ধন নম্বরের চিকিৎসক প্রোফাইল আগে থেকেই আছে।"},409,request,corsHeaders);
      const doctorId=generateEntityId("doctor");
      const specialties=JSON.stringify([specialty]);
      const chambers=JSON.stringify(workplaces.map(name=>({name,designation,institution})));
      const statements=[
        db.prepare("INSERT INTO doctors(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,appointment_phone_public,verification_status,source_refs_json,last_verified_at,created_at,updated_at,created_by,updated_by,data_version,professional_category,registration_authority,registration_number_normalized,designation,institution,contact_phone,qualification,specialty,profile_source_submission_id) VALUES(?,?,?,?,?,?,?,?,?,'verified','[]',?,?,?,?,?,1,?,?,?,?,?,?,?,?,?)")
          .bind(doctorId,fullName,fullName,null,qualification,specialties,"[]",chambers,phone,now,now,now,"admin","admin",sub.professional_category,sub.registration_authority,sub.registration_number_normalized,designation,institution,phone,qualification,specialty,id),
        db.prepare("INSERT INTO search_index(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text,updated_at) VALUES('doctor',?,?,?,'[]',?,?,?, ?,?,?)")
          .bind(doctorId,fullName,fullName,JSON.stringify([fullName]),JSON.stringify([fullName.toLowerCase()]),[fullName,qualification,specialty,designation,institution,sub.registration_number_normalized].join(" "),specialty,[fullName,qualification,specialty,designation,institution].join(" "),now),
        db.prepare("UPDATE doctor_submissions SET status='approved',reviewer_uid='admin',review_note=?,reviewed_at=?,updated_at=? WHERE id=? AND status IN ('pending_review','reviewing','needs_changes') AND professional_verification_status='verified'")
          .bind(note,now,now,id),
        db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot) VALUES('admin','approve_and_publish_doctor','doctor',?,?)")
          .bind(doctorId,JSON.stringify({submission_id:id,registration_authority:sub.registration_authority,registration_number:sub.registration_number_normalized,doctor_id:doctorId}))
      ];
      try{await db.batch(statements);}catch(error){console.error("Doctor publication failed",String(error?.message||error).slice(0,250));return response({ok:false,error:"Doctor profile প্রকাশ করা যায়নি; কোনো সফল প্রকাশনা নিশ্চিত হয়নি।"},409,request,corsHeaders);}
      return response({ok:true,id,doctor_id:doctorId,status:"approved",published:true},200,request,corsHeaders);
    }
    if(path==="/admin/medicine-submission-approve" && method==="POST") {
      let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
      const id=cleanString(body.id,80), note=cleanString(body.note,1000);
      if(!id||note.length<10)return response({ok:false,error:"Submission ID এবং কমপক্ষে ১০ অক্ষরের অনুমোদন নোট দিন।"},400,request,corsHeaders);
      const sub=await db.prepare("SELECT * FROM medicine_submissions WHERE id=?").bind(id).first();
      if(!sub)return response({ok:false,error:"Medicine submission পাওয়া যায়নি।"},404,request,corsHeaders);
      if(sub.status==="approved")return response({ok:false,error:"এই আবেদন ইতিমধ্যে প্রকাশিত হয়েছে।"},409,request,corsHeaders);
      if(!["pending_review","reviewing","needs_changes"].includes(sub.status))return response({ok:false,error:"Rejected বা অনুপযুক্ত অবস্থার আবেদন প্রকাশ করা যাবে না।"},409,request,corsHeaders);
      const p=safeJson(sub.payload_json);
      const generic=cleanString(p.generic_name,200), brand=cleanString(p.brand_name,160), manufacturer=cleanString(p.manufacturer,200);
      const composition=cleanString(p.composition,500), strength=cleanString(p.strength,100), form=cleanString(p.dosage_form,100);
      const route=cleanString(p.route,100), pack=cleanString(p.pack_size,120), priceUnit=cleanString(p.price_unit,40);
      const min=Number(p.price_min_amount), max=p.price_max_amount==null||p.price_max_amount===""?null:Number(p.price_max_amount);
      if(!generic||!brand||!manufacturer||!composition||!strength||!form||!route||!pack||!priceUnit||!Number.isFinite(min)||min<=0||(max!==null&&(!Number.isFinite(max)||max<min)))
        return response({ok:false,error:"Brand, manufacturer, composition, strength, dosage form, route, pack size এবং বৈধ price তথ্য সম্পূর্ণ করুন।"},409,request,corsHeaders);
      const medicine=await db.prepare("SELECT id,generic_name_en,verification_status FROM medicines WHERE lower(trim(generic_name_en))=lower(trim(?)) ORDER BY CASE WHEN verification_status='verified' THEN 0 ELSE 1 END LIMIT 1").bind(generic).first();
      if(!medicine||medicine.verification_status!=="verified")
        return response({ok:false,error:"এই Generic-এর Verified clinical profile নেই। আগে MediSondhan-এর clinical profile প্রস্তুত ও যাচাই করতে হবে; আবেদন প্রকাশ করা হয়নি।"},409,request,corsHeaders);
      const brandId=generateEntityId("medicine_product");
      const details={composition:{value:composition},strength:{value:strength},dosage_form:{value:form},route_of_administration:{value:route},pack_size:{value:pack},price_unit:{value:priceUnit},dgda_registration_number:{value:cleanString(p.dgda_registration_number,100)||null},clinical_profile_source:{value:"generic"},submission_id:{value:id}};
      const existing=await db.prepare("SELECT id FROM medicine_brands WHERE medicine_id=? AND lower(trim(brand_name_en))=lower(trim(?)) AND lower(trim(COALESCE(strength,'')))=lower(trim(?)) AND lower(trim(COALESCE(dosage_form,'')))=lower(trim(?)) LIMIT 1").bind(medicine.id,brand,strength,form).first();
      if(existing)return response({ok:false,error:"একই Generic/Brand/Strength/Form আগে থেকেই রয়েছে। Duplicate প্রকাশ করা হয়নি।"},409,request,corsHeaders);
      const statements=[
        db.prepare("INSERT INTO medicine_brands(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,dosage_form,strength,registration_number,verification_status,source_refs_json,last_verified_at,created_at,updated_at,product_details_json,price_min_amount,price_max_amount,price_pack_size,price_checked_at,currency) VALUES(?,?,?, ?,NULL,?,?,?,?,'verified','[]',?,?,?,?,?,?,?,?,?)")
          .bind(brandId,medicine.id,brand,brand,manufacturer,form,strength,cleanString(p.dgda_registration_number,100)||null,now,now,now,JSON.stringify(details),min,max,pack,now,"BDT"),
        db.prepare("UPDATE medicine_submissions SET status='approved',reviewer_uid='admin',review_note=?,reviewed_at=?,updated_at=? WHERE id=? AND status IN ('pending_review','reviewing','needs_changes')")
          .bind(note,now,now,id),
        db.prepare("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot) VALUES('admin','approve_and_publish_medicine_brand','medicine_brand',?,?)")
          .bind(brandId,JSON.stringify({submission_id:id,medicine_id:medicine.id,brand_name:brand,price_min_amount:min,price_max_amount:max}))
      ];
      try{await db.batch(statements);}catch(error){console.error("Medicine publication failed",String(error?.message||error).slice(0,250));return response({ok:false,error:"Medicine brand প্রকাশ করা যায়নি; কোনো সফল প্রকাশনা নিশ্চিত হয়নি।"},409,request,corsHeaders);}
      return response({ok:true,id,medicine_id:medicine.id,brand_id:brandId,status:"approved",published:true},200,request,corsHeaders);
    }
    if(path==="/admin/doctor-submissions" && method==="GET") {
      const status=cleanString(url.searchParams.get("status")||"pending_review",30);
      const rows=await db.prepare("SELECT * FROM doctor_submissions WHERE status=? ORDER BY created_at ASC LIMIT 100").bind(status).all();
      return response({ok:true,results:(rows.results||[]).map(r=>({...r,payload:safeJson(r.payload_json),workplaces:JSON.parse(r.workplaces_json||"[]")}))},200,request,corsHeaders);
    }
    if(path==="/admin/medicine-submissions" && method==="GET") {
      const status=cleanString(url.searchParams.get("status")||"pending_review",30);
      const rows=await db.prepare("SELECT * FROM medicine_submissions WHERE status=? ORDER BY created_at ASC LIMIT 100").bind(status).all();
      return response({ok:true,results:(rows.results||[]).map(r=>({...r,payload:safeJson(r.payload_json)}))},200,request,corsHeaders);
    }
    if((path==="/admin/doctor-submission-review"||path==="/admin/medicine-submission-review") && method==="POST") {
      let body;try{body=await request.json()}catch{return response({ok:false,error:"Invalid request"},400,request,corsHeaders);}
      const doctor=path.includes("doctor"), table=doctor?"doctor_submissions":"medicine_submissions";
      const id=cleanString(body.id,80), status=cleanString(body.status,30), note=cleanString(body.note,500);
      if(!id||!["reviewing","needs_changes","rejected"].includes(status))return response({ok:false,error:"Invalid review decision"},400,request,corsHeaders);
      if(doctor) {
        await db.prepare("UPDATE doctor_submissions SET status=?,reviewer_uid='admin',review_note=?,reviewed_at=?,updated_at=? WHERE id=?")
          .bind(status,note,now,now,id).run();
      } else {
        await db.prepare("UPDATE medicine_submissions SET status=?,reviewer_uid='admin',review_note=?,reviewed_at=?,updated_at=? WHERE id=?")
          .bind(status,note,now,now,id).run();
      }
      return response({ok:true,id,status},200,request,corsHeaders);
    }
  }
  return response({ok:false,error:"Method not allowed"},405,request,corsHeaders);
}
