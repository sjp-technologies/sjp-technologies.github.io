const ADMIN_HTML = "<!doctype html><html lang=\"bn\"><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width,initial-scale=1\"><meta name=\"robots\" content=\"noindex,nofollow\"><meta name=\"theme-color\" content=\"#e60046\"><title>SJP Play · Admin Review</title><style>\n*{box-sizing:border-box}body{margin:0;background:#f7f5f8;color:#241a25;font-family:Arial,sans-serif}.wrap{max-width:1000px;margin:auto;padding:22px 16px 60px}header{background:linear-gradient(105deg,#d9003f,#ed176b,#fa438b);color:white;padding:18px max(16px,calc((100vw - 968px)/2));margin:-22px calc((968px - 100vw)/2) 24px;display:flex;justify-content:space-between;align-items:center}h1{font-size:25px;margin:8px 0}.muted{color:#756a78;font-size:13px;line-height:1.6}.box,.item{background:#fff;border:1px solid #f0dce5;border-radius:16px;padding:18px;margin:14px 0;box-shadow:0 5px 20px #6a17300a}input,select,button,textarea{font:inherit;border-radius:10px;padding:11px;border:1px solid #ead8e1}input{width:100%;margin:7px 0}button{cursor:pointer;background:linear-gradient(100deg,#e60046,#f12b83);color:#fff;border:0;font-weight:700;margin:5px 5px 5px 0}.secondary{background:#fff;color:#b52b68;border:1px solid #efb4cb}.danger{background:#6f243f}.row{display:flex;gap:10px;flex-wrap:wrap;align-items:center}.row select{min-width:170px}.item h3{margin:0 0 7px}.item video{width:100%;max-height:330px;background:#18121a;border-radius:10px;margin-top:10px}.meta{font-size:12px;color:#756a78;margin:8px 0}.status{color:#b52b68;font-size:13px;white-space:pre-wrap}\n</style></head><body><main class=\"wrap\"><header><div><b>▶ SJP PLAY</b><div style=\"font-size:11px;opacity:.85;margin-top:4px\">ADMIN CONTENT REVIEW</div></div><a href=\"https://sjp-technologies.github.io/sjp-play/\" style=\"color:white\">হোম</a></header>\n<h1>ভিডিও অনুমোদন ও প্রকাশনা</h1><p class=\"muted\">শুধু অনুমোদিত ভিডিও প্রকাশ করুন। এই প্যানেলে প্রবেশের জন্য Worker-এর ADMIN_TOKEN প্রয়োজন। টোকেন এই ব্রাউজারের localStorage-এ রাখা হয় না।</p>\n<section class=\"box\"><label for=\"api\">API Base URL</label><input id=\"api\" value=\"\" placeholder=\"এই প্যানেলের API স্বয়ংক্রিয়ভাবে ব্যবহৃত হবে\"><label for=\"token\">Admin Token</label><input id=\"token\" type=\"password\" autocomplete=\"off\" placeholder=\"Cloudflare secret ADMIN_TOKEN\"><div class=\"row\"><select id=\"filter\"><option value=\"pending_review\">পর্যালোচনার অপেক্ষায়</option><option value=\"published\">প্রকাশিত</option><option value=\"rejected\">বাতিল</option><option value=\"draft\">খসড়া</option><option value=\"all\">সব জমা</option></select><button id=\"load\">তালিকা দেখুন</button><button id=\"storageTest\" class=\"secondary\" type=\"button\">B2 Storage Test</button></div><div class=\"status\" id=\"status\"></div></section>\n<div id=\"list\"></div></main><script>\nconst $=x=>document.getElementById(x);const api=()=> ($('api').value.trim()||location.origin).replace(/\\/$/,'');const auth=()=>({Authorization:'Bearer '+$('token').value.trim()});\nasync function load(){if(!api()||!$('token').value.trim()){$('status').textContent='Admin Token দিন।';return;}$('status').textContent='লোড হচ্ছে…';$('list').replaceChildren();try{const r=await fetch(api()+'/api/admin/submissions?status='+encodeURIComponent($('filter').value),{headers:auth()});const d=await r.json();if(!r.ok)throw Error(d.error||'তথ্য আনা যায়নি');$('status').textContent='মোট '+d.items.length+'টি রেকর্ড';for(const x of d.items){const card=document.createElement('article');card.className='item';const title=document.createElement('h3');title.textContent=x.title;const desc=document.createElement('p');desc.className='muted';desc.textContent=x.description;const meta=document.createElement('div');meta.className='meta';meta.textContent=x.category+' · '+x.language+' · '+(x.file_size/1024/1024).toFixed(1)+' MB · '+x.status+' · '+x.created_at;card.append(title,desc,meta);if(x.status!=='uploading'){const v=document.createElement('video');v.controls=true;v.preload='metadata';v.poster='';v.dataset.submission=x.id;v.style.width='100%';v.textContent='ভিডিও প্রিভিউ লোড হচ্ছে…';fetch(api()+'/api/admin/submissions/'+x.id+'/preview',{headers:auth()}).then(r=>{if(!r.ok)throw Error('প্রিভিউ পাওয়া যায়নি');return r.blob()}).then(blob=>{v.src=URL.createObjectURL(blob)}).catch(()=>{v.textContent='এই স্ট্যাটাসে প্রিভিউ পাওয়া যাচ্ছে না।'});card.append(v);}const thumbBox=document.createElement('div');thumbBox.className='row';const thumbInput=document.createElement('input');thumbInput.type='file';thumbInput.accept='image/jpeg,image/png,image/webp';thumbInput.style.maxWidth='260px';const thumbBtn=document.createElement('button');thumbBtn.className='secondary';thumbBtn.textContent='থাম্বনেইল আপলোড';thumbBtn.onclick=async()=>{const f=thumbInput.files[0];if(!f){$('status').textContent='আগে একটি ছবি নির্বাচন করুন।';return;}if(f.size>2*1024*1024){$('status').textContent='ছবি ২ MB-এর মধ্যে হতে হবে।';return;}try{const r=await fetch(api()+'/api/admin/submissions/'+x.id+'/thumbnail',{method:'PUT',headers:{...auth(),'Content-Type':f.type},body:f});const d=await r.json();if(!r.ok)throw Error(d.error||'থাম্বনেইল আপলোড ব্যর্থ');$('status').textContent=d.message;load();}catch(e){$('status').textContent='সমস্যা: '+e.message;}};thumbBox.append(thumbInput,thumbBtn);card.append(thumbBox);const controls=document.createElement('div');controls.className='row';const edit=document.createElement('button');edit.className='secondary';edit.textContent='তথ্য সম্পাদনা';edit.onclick=()=>editMetadata(x);controls.append(edit);if(x.status!=='published'){const approve=document.createElement('button');approve.textContent='অনুমোদন ও প্রকাশ';approve.onclick=()=>decision(x.id,'published');controls.append(approve);}if(x.status!=='rejected'){const reject=document.createElement('button');reject.className='danger';reject.textContent='বাতিল';reject.onclick=()=>decision(x.id,'rejected');controls.append(reject);}if(x.status!=='draft'){const draft=document.createElement('button');draft.className='secondary';draft.textContent='খসড়া করুন';draft.onclick=()=>decision(x.id,'draft');controls.append(draft);}const del=document.createElement('button');del.className='danger';del.textContent='স্থায়ীভাবে মুছুন';del.onclick=()=>removeVideo(x.id);controls.append(del);card.append(controls);$('list').append(card);}}catch(e){$('status').textContent='সমস্যা: '+e.message;}}\nasync function editMetadata(x){const title=prompt('ভিডিওর শিরোনাম',x.title);if(title===null)return;const description=prompt('বিবরণ',x.description);if(description===null)return;const category=prompt('ক্যাটাগরি',x.category);if(category===null)return;const language=prompt('ভাষা',x.language);if(language===null)return;try{const r=await fetch(api()+'/api/admin/submissions/'+x.id,{method:'PATCH',headers:{...auth(),'Content-Type':'application/json'},body:JSON.stringify({title,description,category,language})});const d=await r.json();if(!r.ok)throw Error(d.error||'তথ্য সংরক্ষণ ব্যর্থ');$('status').textContent='ভিডিওর তথ্য আপডেট হয়েছে।';load();}catch(e){$('status').textContent='সমস্যা: '+e.message;}}\nasync function removeVideo(id){if(!confirm('ভিডিও ও থাম্বনেইল স্থায়ীভাবে মুছে ফেলবেন? এই কাজ ফেরানো যাবে না।'))return;try{const r=await fetch(api()+'/api/admin/submissions/'+id,{method:'DELETE',headers:auth()});const d=await r.json();if(!r.ok)throw Error(d.error||'মুছে ফেলা যায়নি');$('status').textContent=d.message;load();}catch(e){$('status').textContent='সমস্যা: '+e.message;}}\nasync function decision(id,status){let reason='';if(status==='rejected')reason=prompt('বাতিলের কারণ লিখুন:')||'অ্যাডমিন অনুমোদন করেননি।';try{const r=await fetch(api()+'/api/admin/submissions/'+id,{method:'PATCH',headers:{...auth(),'Content-Type':'application/json'},body:JSON.stringify({status,reason})});const d=await r.json();if(!r.ok)throw Error(d.error||'পরিবর্তন ব্যর্থ');load();}catch(e){$('status').textContent='সমস্যা: '+e.message;}}\n$('load').onclick=load;\n$('storageTest').onclick=async()=>{if(!api()||!$('token').value.trim()){$('status').textContent='Admin Token দিন।';return;}const b=$('storageTest');b.disabled=true;$('status').textContent='B2-তে অস্থায়ী ফাইল আপলোড, ডাউনলোড ও মুছে পরীক্ষা চলছে…';try{const r=await fetch(api()+'/api/admin/storage-test',{method:'POST',headers:auth()});const d=await r.json();if(!r.ok||!d.ok)throw Error(d.error||'Storage test failed');$('status').textContent='সফল: Backblaze B2 upload ✓ download ✓ delete ✓ ('+d.bytes+' bytes)। অস্থায়ী টেস্ট ফাইল মুছে ফেলা হয়েছে।';}catch(e){$('status').textContent='Storage test ব্যর্থ: '+e.message;}finally{b.disabled=false;}};\n</script></body></html>";
const MAX_BYTES = 90 * 1024 * 1024;
const ALLOWED_TYPES = new Set(["video/mp4", "video/webm", "video/quicktime"]);
const json = (data, status = 200, headers = {}) =>
  new Response(JSON.stringify(data), { status, headers: { "content-type": "application/json; charset=utf-8", ...headers } });
const now = () => new Date().toISOString();
const id = () => crypto.randomUUID();
const b64url = (bytes) => btoa(String.fromCharCode(...new Uint8Array(bytes))).replace(/\+/g,"-").replace(/\//g,"_").replace(/=+$/,"");
async function sha(value) { return b64url(await crypto.subtle.digest("SHA-256", new TextEncoder().encode(value))); }
function cors(request, env) {
  const origin = request.headers.get("Origin") || "";
  const allowed = (env.ALLOWED_ORIGIN || "").split(",").map(x=>x.trim()).filter(Boolean);
  const headers = { "Vary":"Origin", "Access-Control-Allow-Methods":"GET,POST,PUT,PATCH,DELETE,OPTIONS", "Access-Control-Allow-Headers":"Content-Type,Authorization,X-Upload-Token", "Access-Control-Max-Age":"86400" };
  // Keep the original site origin(s) and explicitly allow the new standalone Pages site.
  if (allowed.includes(origin) || origin === "https://sjpentertainment.github.io") headers["Access-Control-Allow-Origin"] = origin;
  return headers;
}
function admin(request, env) {
  const auth = request.headers.get("Authorization") || "";
  return !!env.ADMIN_TOKEN && auth === "Bearer " + env.ADMIN_TOKEN;
}
function safeName(name) { return (name || "video").replace(/[^a-zA-Z0-9._-]/g,"_").slice(0,120); }

async function ensureSubmissionSchema(env) {
  // Repair older D1 installations safely before accepting a new submission.
  await env.DB.prepare(`CREATE TABLE IF NOT EXISTS submissions (
    id TEXT PRIMARY KEY, title TEXT NOT NULL DEFAULT '', description TEXT NOT NULL DEFAULT '',
    category TEXT NOT NULL DEFAULT '', language TEXT NOT NULL DEFAULT 'বাংলা',
    original_filename TEXT NOT NULL DEFAULT 'video', mime_type TEXT NOT NULL DEFAULT 'application/octet-stream',
    file_size INTEGER NOT NULL DEFAULT 0, object_key TEXT, thumbnail_key TEXT,
    view_count INTEGER NOT NULL DEFAULT 0, rights_confirmed INTEGER NOT NULL DEFAULT 0,
    permission_evidence TEXT, upload_token_hash TEXT NOT NULL DEFAULT '',
    submission_mode TEXT NOT NULL DEFAULT 'review', status TEXT NOT NULL DEFAULT 'pending_review',
    rejection_reason TEXT, created_at TEXT NOT NULL DEFAULT '', updated_at TEXT NOT NULL DEFAULT '',
    published_at TEXT
  )`).run();
  const info = await env.DB.prepare("PRAGMA table_info(submissions)").all();
  const existing = new Set((info.results || []).map(column => column.name));
  const required = {
    title: "TEXT NOT NULL DEFAULT ''",
    description: "TEXT NOT NULL DEFAULT ''",
    category: "TEXT NOT NULL DEFAULT ''",
    language: "TEXT NOT NULL DEFAULT 'বাংলা'",
    original_filename: "TEXT NOT NULL DEFAULT 'video'",
    mime_type: "TEXT NOT NULL DEFAULT 'application/octet-stream'",
    file_size: "INTEGER NOT NULL DEFAULT 0",
    object_key: "TEXT",
    thumbnail_key: "TEXT",
    view_count: "INTEGER NOT NULL DEFAULT 0",
    rights_confirmed: "INTEGER NOT NULL DEFAULT 0",
    permission_evidence: "TEXT",
    upload_token_hash: "TEXT NOT NULL DEFAULT ''",
    submission_mode: "TEXT NOT NULL DEFAULT 'review'",
    status: "TEXT NOT NULL DEFAULT 'pending_review'",
    rejection_reason: "TEXT",
    created_at: "TEXT NOT NULL DEFAULT ''",
    updated_at: "TEXT NOT NULL DEFAULT ''",
    published_at: "TEXT"
  };
  for (const [name, definition] of Object.entries(required)) {
    if (!existing.has(name)) {
      await env.DB.prepare("ALTER TABLE submissions ADD COLUMN " + name + " " + definition).run();
    }
  }
  await env.DB.prepare("CREATE INDEX IF NOT EXISTS idx_submissions_status_created ON submissions(status, created_at DESC)").run();
  await env.DB.prepare("CREATE INDEX IF NOT EXISTS idx_submissions_published ON submissions(published_at DESC)").run();
}

function hex(bytes) { return [...new Uint8Array(bytes)].map(b=>b.toString(16).padStart(2,"0")).join(""); }
async function hmac(key, value) {
 const k = await crypto.subtle.importKey("raw", key, {name:"HMAC",hash:"SHA-256"}, false, ["sign"]);
 return new Uint8Array(await crypto.subtle.sign("HMAC", k, new TextEncoder().encode(value)));
}
function awsEncode(value) { return encodeURIComponent(value).replace(/[!'()*]/g,c=>"%"+c.charCodeAt(0).toString(16).toUpperCase()); }
async function b2Request(env, method, key, body=null, extraHeaders={}) {
 const region = String(env.B2_REGION || "us-east-005").trim();
 const bucket = String(env.B2_BUCKET_NAME || "").trim();
 const endpointValue = String(env.B2_ENDPOINT || ("https://s3." + region + ".backblazeb2.com")).trim();
 if (!env.B2_KEY_ID || !env.B2_APPLICATION_KEY || !bucket) throw new Error("B2_CONFIGURATION_MISSING: check B2_KEY_ID, B2_APPLICATION_KEY and B2_BUCKET_NAME Worker secrets/vars");
 let endpoint;
 try { endpoint = new URL(endpointValue); } catch (_) { throw new Error("B2_ENDPOINT_INVALID: set B2_ENDPOINT to a valid HTTPS Backblaze S3 endpoint"); }
 if (endpoint.protocol !== "https:") throw new Error("B2_ENDPOINT_INVALID: HTTPS is required");
 const path = "/" + awsEncode(bucket) + "/" + key.split("/").map(awsEncode).join("/");
 const url = new URL(endpoint.origin + path);
 const date = new Date().toISOString().replace(/[:-]|\.\d{3}/g,"");
 const day = date.slice(0,8);
 const payloadHash = method === "PUT" ? "UNSIGNED-PAYLOAD" : hex(await crypto.subtle.digest("SHA-256", new Uint8Array()));
 const headers = new Headers(extraHeaders);
 headers.set("x-amz-content-sha256", payloadHash);
 headers.set("x-amz-date", date);
 const signedHeaders = "host;x-amz-content-sha256;x-amz-date";
 const canonicalHeaders = "host:" + url.host + "\n" + "x-amz-content-sha256:" + payloadHash + "\n" + "x-amz-date:" + date + "\n";
 const canonicalRequest = [method, url.pathname, "", canonicalHeaders, signedHeaders, payloadHash].join("\n");
 const scope = day + "/" + region + "/s3/aws4_request";
 const toSign = ["AWS4-HMAC-SHA256",date,scope,hex(await crypto.subtle.digest("SHA-256",new TextEncoder().encode(canonicalRequest)))].join("\n");
 const secret = new TextEncoder().encode("AWS4" + env.B2_APPLICATION_KEY);
 const kDate = await hmac(secret,day), kRegion = await hmac(kDate,region), kService = await hmac(kRegion,"s3"), kSigning = await hmac(kService,"aws4_request");
 const signature = hex(await crypto.subtle.sign("HMAC", await crypto.subtle.importKey("raw",kSigning,{name:"HMAC",hash:"SHA-256"},false,["sign"]), new TextEncoder().encode(toSign)));
 headers.set("Authorization","AWS4-HMAC-SHA256 Credential="+env.B2_KEY_ID+"/"+scope+", SignedHeaders="+signedHeaders+", Signature="+signature);
 const init = {method,headers};
 if (body !== null) init.body = body;
 const response = await fetch(url.toString(),init);
 if (!response.ok) {
   const detail = await response.text().catch(()=> "");
   throw new Error("B2_"+method+"_FAILED_"+response.status+":"+detail.slice(0,300));
 }
 return response;
}
async function b2Put(env,key,body,options={}) {
 const headers = {};
 if (options.httpMetadata?.contentType) headers["Content-Type"] = options.httpMetadata.contentType;
 if (options.httpMetadata?.cacheControl) headers["Cache-Control"] = options.httpMetadata.cacheControl;
 // Pass a fixed-size ArrayBuffer/typed array so the Workers runtime supplies Content-Length.
 return b2Request(env,"PUT",key,body,headers);
}
async function b2Get(env,key,range) {
 const headers = range ? {Range:range} : {};
 const response = await b2Request(env,"GET",key,null,headers);
 return {body:response.body,size:Number(response.headers.get("Content-Length")||0),httpMetadata:{contentType:response.headers.get("Content-Type")||"application/octet-stream"},headers:response.headers};
}
async function b2Head(env,key) {
 const response = await b2Request(env,"HEAD",key);
 return {size:Number(response.headers.get("Content-Length")||0),httpMetadata:{contentType:response.headers.get("Content-Type")||"application/octet-stream"}};
}
async function b2Delete(env,key) { return b2Request(env,"DELETE",key); }
export default {
 async fetch(request, env) {
  const headers = cors(request, env);
  if (request.method === "OPTIONS") return new Response(null,{status:204,headers});
  const url = new URL(request.url), path = url.pathname;
  try {
   if (path === "/admin" || path === "/admin/") {
    return new Response(ADMIN_HTML,{status:200,headers:{"Content-Type":"text/html; charset=utf-8","Cache-Control":"no-store","X-Content-Type-Options":"nosniff","Referrer-Policy":"no-referrer"}});
   }

   if (path === "/api/health" && request.method === "GET") return json({ok:true,service:"sjp-play-api"},200,headers);

   if (path === "/api/submissions" && request.method === "POST") {
    await ensureSubmissionSchema(env);
    const body = await request.json();
    const title = String(body.title || "").trim(), description = String(body.description || "").trim();
    const category = String(body.category || "").trim(), language = String(body.language || "বাংলা").trim();
    const filename = safeName(body.filename), mime = String(body.mime_type || ""), mode = body.submission_mode === "draft" ? "draft" : "review";
    const size = Number(body.file_size);
    if (!title || title.length > 100 || !description || description.length > 1500 || !category) return json({error:"শিরোনাম, বিবরণ ও ক্যাটাগরি সঠিকভাবে দিন।"},400,headers);
    if (body.rights_confirmed !== true) return json({error:"ভিডিওর অধিকার/অনুমতি নিশ্চিত করতে হবে।"},400,headers);
    if (!ALLOWED_TYPES.has(mime) || !Number.isSafeInteger(size) || size < 1 || size > MAX_BYTES) return json({error:"MP4, WebM বা MOV ভিডিও সর্বোচ্চ ৯০ MB হতে পারবে।"},400,headers);
    const submissionId = id(), token = b64url(crypto.getRandomValues(new Uint8Array(32))), stamp = now();
    await env.DB.prepare("INSERT INTO submissions (id,title,description,category,language,original_filename,mime_type,file_size,rights_confirmed,permission_evidence,upload_token_hash,submission_mode,status,created_at,updated_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)")
      .bind(submissionId,title,description,category,language,filename,mime,size,1,String(body.permission_evidence||"").slice(0,500),await sha(token),mode,"uploading",stamp,stamp).run();
    return json({id:submissionId,upload_token:token,message:"তথ্য গৃহীত। এখন ভিডিও ফাইল পাঠান।"},201,headers);
   }

   const uploadMatch = path.match(/^\/api\/submissions\/([a-f0-9-]+)\/file$/i);
   if (uploadMatch && request.method === "PUT") {
    const submissionId = uploadMatch[1], token = request.headers.get("X-Upload-Token") || "";
    const row = await env.DB.prepare("SELECT * FROM submissions WHERE id=? AND status='uploading'").bind(submissionId).first();
    if (!row || !token || await sha(token) !== row.upload_token_hash) return json({error:"আপলোড অনুমোদন পাওয়া যায়নি।"},403,headers);
    if (Number(request.headers.get("Content-Length") || 0) > MAX_BYTES) return json({error:"ফাইল ৯০ MB সীমা অতিক্রম করেছে।"},413,headers);
    const key = "videos/" + submissionId + "/" + row.original_filename;
    // Backblaze S3 PutObject requires a fixed Content-Length. Buffer the bounded
    // upload into an ArrayBuffer; Workers then sets the exact length on fetch.
    const fileBytes = await request.arrayBuffer();
    if (fileBytes.byteLength > MAX_BYTES || fileBytes.byteLength !== Number(row.file_size)) {
      return json({error:"ফাইলের প্রকৃত সাইজ জমার তথ্যের সঙ্গে মেলেনি।"},400,headers);
    }
    await b2Put(env,key,new Uint8Array(fileBytes),{httpMetadata:{contentType:row.mime_type,cacheControl:"public, max-age=3600"}});
    const status = row.submission_mode === "draft" ? "draft" : "pending_review";
    await env.DB.prepare("UPDATE submissions SET object_key=?,status=?,upload_token_hash='',updated_at=? WHERE id=?").bind(key,status,now(),submissionId).run();
    return json({ok:true,status,message:status === "draft" ? "ভিডিও খসড়া হিসেবে সংরক্ষিত হয়েছে।" : "ভিডিও জমা হয়েছে; অ্যাডমিন অনুমোদনের অপেক্ষায়।"},200,headers);
   }

   const adminThumb = path.match(/^\/api\/admin\/submissions\/([a-f0-9-]+)\/thumbnail$/i);
   if (adminThumb && request.method === "PUT") {
    if (!admin(request,env)) return json({error:"অ্যাডমিন অনুমতি প্রয়োজন।"},401,headers);
    const mime = request.headers.get("Content-Type") || "";
    const allowed = new Set(["image/jpeg","image/png","image/webp"]);
    const length = Number(request.headers.get("Content-Length") || 0);
    if (!allowed.has(mime) || !Number.isSafeInteger(length) || length < 1 || length > 2*1024*1024) return json({error:"JPG, PNG বা WebP থাম্বনেইল সর্বোচ্চ ২ MB হতে পারবে।"},400,headers);
    const row = await env.DB.prepare("SELECT id,status FROM submissions WHERE id=?").bind(adminThumb[1]).first();
    if (!row) return json({error:"ভিডিও পাওয়া যায়নি।"},404,headers);
    const key = "thumbnails/" + row.id + "/" + id();
    await b2Put(env,key,request.body,{httpMetadata:{contentType:mime,cacheControl:"public, max-age=3600"}});
    await env.DB.prepare("UPDATE submissions SET thumbnail_key=?,updated_at=? WHERE id=?").bind(key,now(),row.id).run();
    return json({ok:true,message:"থাম্বনেইল সংরক্ষিত হয়েছে।"},200,headers);
   }

   const adminPreview = path.match(/^\/api\/admin\/submissions\/([a-f0-9-]+)\/preview$/i);
   if (adminPreview && request.method === "GET") {
    if (!admin(request,env)) return json({error:"অ্যাডমিন অনুমতি প্রয়োজন।"},401,headers);
    const row = await env.DB.prepare("SELECT object_key,mime_type FROM submissions WHERE id=? AND object_key IS NOT NULL").bind(adminPreview[1]).first();
    if (!row) return new Response("Not found",{status:404,headers});
    const object = await b2Get(env,row.object_key);
    if (!object) return new Response("Not found",{status:404,headers});
    const out = new Headers(headers); out.set("Content-Type",row.mime_type); out.set("Cache-Control","private, no-store");
    return new Response(object.body,{headers:out});
   }

   if (path === "/api/admin/storage-test" && request.method === "POST") {
    if (!admin(request,env)) return json({error:"অ্যাডমিন অনুমতি প্রয়োজন।"},401,headers);
    const key = "diagnostics/test-" + id() + ".txt";
    const payload = "SJP-PLAY-B2-TEST-" + id();
    let stage = "upload";
    try {
      await b2Put(env,key,payload,{httpMetadata:{contentType:"text/plain; charset=utf-8",cacheControl:"no-store"}});
      stage = "download";
      const object = await b2Get(env,key);
      const received = await new Response(object.body).text();
      if (received !== payload) throw new Error("B2_READBACK_MISMATCH");
      stage = "delete";
      await b2Delete(env,key);
      return json({ok:true,storage:"backblaze-b2",upload:true,download:true,delete:true,bytes:new TextEncoder().encode(payload).length},200,headers);
    } catch (err) {
      console.error("SJP Play B2 diagnostic failed",stage,err);
      try { await b2Delete(env,key); } catch (_) {}
      return json({ok:false,storage:"backblaze-b2",stage,error:String(err && err.message || "UNKNOWN").slice(0,400)},502,headers);
    }
   }

   if (path === "/api/admin/submissions" && request.method === "GET") {
    if (!admin(request,env)) return json({error:"অ্যাডমিন অনুমতি প্রয়োজন।"},401,headers);
    const status = url.searchParams.get("status") || "pending_review";
    const allowed = new Set(["uploading","pending_review","draft","published","rejected","all"]);
    if (!allowed.has(status)) return json({error:"অবৈধ ফিল্টার।"},400,headers);
    const query = status === "all" ? "SELECT id,title,description,category,language,original_filename,mime_type,file_size,status,rejection_reason,created_at,published_at,thumbnail_key,view_count FROM submissions ORDER BY created_at DESC LIMIT 200" : "SELECT id,title,description,category,language,original_filename,mime_type,file_size,status,rejection_reason,created_at,published_at FROM submissions WHERE status=? ORDER BY created_at DESC LIMIT 200";
    const result = status === "all" ? await env.DB.prepare(query).all() : await env.DB.prepare(query).bind(status).all();
    return json({items:result.results || []},200,headers);
   }

   const reviewMatch = path.match(/^\/api\/admin\/submissions\/([a-f0-9-]+)$/i);
   if (reviewMatch && request.method === "PATCH") {
    if (!admin(request,env)) return json({error:"অ্যাডমিন অনুমতি প্রয়োজন।"},401,headers);
    const body = await request.json();
    const row = await env.DB.prepare("SELECT id,object_key,status,title,description,category,language,published_at FROM submissions WHERE id=?").bind(reviewMatch[1]).first();
    if (!row || !row.object_key) return json({error:"ভিডিও জমা পাওয়া যায়নি বা ফাইল অসম্পূর্ণ।"},404,headers);
    const status = body.status === undefined ? row.status : String(body.status);
    if (!["published","rejected","draft","pending_review"].includes(status)) return json({error:"অবৈধ সিদ্ধান্ত।"},400,headers);
    const title = body.title === undefined ? row.title : String(body.title).trim();
    const description = body.description === undefined ? row.description : String(body.description).trim();
    const category = body.category === undefined ? row.category : String(body.category).trim();
    const language = body.language === undefined ? row.language : String(body.language).trim();
    if (!title || title.length > 100 || !description || description.length > 1500 || !category || category.length > 60 || !language || language.length > 30) return json({error:"শিরোনাম, বিবরণ, ক্যাটাগরি বা ভাষার তথ্য সঠিক নয়।"},400,headers);
    const publishedAt = status === "published" ? (row.published_at || now()) : null;
    await env.DB.prepare("UPDATE submissions SET title=?,description=?,category=?,language=?,status=?,rejection_reason=?,published_at=?,updated_at=? WHERE id=?")
      .bind(title,description,category,language,status,status==="rejected"?String(body.reason||"অ্যাডমিন অনুমোদন করেননি।").slice(0,500):null,publishedAt,now(),row.id).run();
    return json({ok:true,status,title,description,category,language},200,headers);
   }

   const deleteMatch = path.match(/^\/api\/admin\/submissions\/([a-f0-9-]+)$/i);
   if (deleteMatch && request.method === "DELETE") {
    if (!admin(request,env)) return json({error:"অ্যাডমিন অনুমতি প্রয়োজন।"},401,headers);
    const row = await env.DB.prepare("SELECT object_key,thumbnail_key FROM submissions WHERE id=?").bind(deleteMatch[1]).first();
    if (!row) return json({error:"ভিডিও পাওয়া যায়নি।"},404,headers);
    if (row.object_key) await b2Delete(env,row.object_key);
    if (row.thumbnail_key) await b2Delete(env,row.thumbnail_key);
    await env.DB.prepare("DELETE FROM submissions WHERE id=?").bind(deleteMatch[1]).run();
    return json({ok:true,message:"ভিডিও ও থাম্বনেইল মুছে ফেলা হয়েছে।"},200,headers);
   }

   if (path === "/api/site-visits" && request.method === "POST") {
    const body = await request.json().catch(() => null);
    const visitorId = String(body?.visitorId || "");
    if (!/^[a-f0-9-]{36}$/i.test(visitorId)) return json({error:"অবৈধ visitor ID"},400,headers);
    await env.DB.prepare("CREATE TABLE IF NOT EXISTS site_visitors (visitor_id TEXT PRIMARY KEY, first_seen_at TEXT NOT NULL, last_seen_at TEXT NOT NULL)").run();
    await env.DB.prepare("CREATE TABLE IF NOT EXISTS site_daily_visitors (visit_day TEXT NOT NULL, visitor_id TEXT NOT NULL, PRIMARY KEY (visit_day, visitor_id))").run();
    await env.DB.prepare("CREATE TABLE IF NOT EXISTS site_page_views (id INTEGER PRIMARY KEY AUTOINCREMENT, visit_day TEXT NOT NULL, visitor_id TEXT NOT NULL, viewed_at TEXT NOT NULL)").run();
    const stamp = now();
    const visitDay = new Intl.DateTimeFormat("en-CA",{timeZone:"Asia/Dhaka",year:"numeric",month:"2-digit",day:"2-digit"}).format(new Date());
    await env.DB.prepare("INSERT OR IGNORE INTO site_visitors (visitor_id,first_seen_at,last_seen_at) VALUES (?,?,?)").bind(visitorId,stamp,stamp).run();
    await env.DB.prepare("UPDATE site_visitors SET last_seen_at=? WHERE visitor_id=?").bind(stamp,visitorId).run();
    await env.DB.prepare("INSERT OR IGNORE INTO site_daily_visitors (visit_day,visitor_id) VALUES (?,?)").bind(visitDay,visitorId).run();
    // Every page load counts, including repeat visits from the same browser.
    await env.DB.prepare("INSERT INTO site_page_views (visit_day,visitor_id,viewed_at) VALUES (?,?,?)").bind(visitDay,visitorId,stamp).run();
    const totalVisits = await env.DB.prepare("SELECT COUNT(*) AS count FROM site_page_views").first();
    const todayVisits = await env.DB.prepare("SELECT COUNT(*) AS count FROM site_page_views WHERE visit_day=?").bind(visitDay).first();
    const uniqueVisitors = await env.DB.prepare("SELECT COUNT(*) AS count FROM site_visitors").first();
    const todayUniqueVisitors = await env.DB.prepare("SELECT COUNT(*) AS count FROM site_daily_visitors WHERE visit_day=?").bind(visitDay).first();
    return json({ok:true,totalVisits:Number(totalVisits?.count||0),todayVisits:Number(todayVisits?.count||0),uniqueVisitors:Number(uniqueVisitors?.count||0),todayUniqueVisitors:Number(todayUniqueVisitors?.count||0),totalVisitors:Number(uniqueVisitors?.count||0),todayVisitors:Number(todayUniqueVisitors?.count||0),visitDay},200,headers);
   }

   if (path === "/api/videos" && request.method === "GET") {
    const result = await env.DB.prepare("SELECT id,title,description,category,language,published_at,thumbnail_key,view_count FROM submissions WHERE status='published' ORDER BY published_at DESC LIMIT 100").all();
    return json({items:(result.results||[]).map(x=>({...x,video_url:"/media/"+x.id,thumbnail_url:x.thumbnail_key?"/thumbnails/"+x.id:null}))},200,headers);
   }

   const viewMatch = path.match(/^\/api\/videos\/([a-f0-9-]+)\/view$/i);
   if (viewMatch && request.method === "POST") {
    const result = await env.DB.prepare("UPDATE submissions SET view_count=view_count+1 WHERE id=? AND status='published'").bind(viewMatch[1]).run();
    if (!result.meta || result.meta.changes !== 1) return json({error:"ভিডিও পাওয়া যায়নি।"},404,headers);
    return json({ok:true},200,headers);
   }

   const thumbPublic = path.match(/^\/thumbnails\/([a-f0-9-]+)$/i);
   if (thumbPublic && request.method === "GET") {
    const row = await env.DB.prepare("SELECT thumbnail_key FROM submissions WHERE id=? AND status='published' AND thumbnail_key IS NOT NULL").bind(thumbPublic[1]).first();
    if (!row) return new Response("Not found",{status:404,headers});
    const object = await b2Get(env,row.thumbnail_key);
    if (!object) return new Response("Not found",{status:404,headers});
    const out = new Headers(headers); out.set("Content-Type",object.httpMetadata?.contentType || "image/jpeg"); out.set("Cache-Control","public, max-age=3600"); out.set("X-Content-Type-Options","nosniff");
    return new Response(object.body,{headers:out});
   }

   const mediaMatch = path.match(/^\/media\/([a-f0-9-]+)$/i);
   if (mediaMatch && request.method === "GET") {
    const row = await env.DB.prepare("SELECT object_key,mime_type FROM submissions WHERE id=? AND status='published'").bind(mediaMatch[1]).first();
    if (!row) return new Response("Not found",{status:404,headers});
    const rangeHeader = request.headers.get("Range");
    let object, status = 200;
    if (rangeHeader) {
      const match = rangeHeader.match(/^bytes=(\d*)-(\d*)$/);
      if (!match) return new Response("Invalid range",{status:416,headers});
      const head = await b2Head(env,row.object_key);
      if (!head) return new Response("Not found",{status:404,headers});
      const start = match[1] ? Number(match[1]) : Math.max(0,head.size - Number(match[2]));
      const end = match[2] && match[1] ? Math.min(Number(match[2]),head.size-1) : head.size-1;
      if (!Number.isSafeInteger(start) || !Number.isSafeInteger(end) || start < 0 || end < start || start >= head.size) return new Response("Range not satisfiable",{status:416,headers:{"Content-Range":"bytes */"+head.size,...headers}});
      object = await b2Get(env,row.object_key,"bytes="+start+"-"+end);
      status = 206;
      const out = new Headers(headers); out.set("Content-Type",row.mime_type); out.set("Accept-Ranges","bytes"); out.set("Content-Range","bytes "+start+"-"+end+"/"+head.size); out.set("Content-Length",String(end-start+1)); out.set("Cache-Control","public, max-age=3600");
      return new Response(object.body,{status,headers:out});
    }
    object = await b2Get(env,row.object_key);
    if (!object) return new Response("Not found",{status:404,headers});
    const out = new Headers(headers); out.set("Content-Type",row.mime_type); out.set("Accept-Ranges","bytes"); out.set("Content-Length",String(object.size)); out.set("Cache-Control","public, max-age=3600");
    return new Response(object.body,{headers:out});
   }
   return json({error:"Not found"},404,headers);
  } catch (err) {
   const message = String(err && err.message || "UNKNOWN").slice(0,240);
   console.error("SJP Play API error", message, err && err.stack);
   if (message.includes("UPLOAD_TOO_LARGE_OR_MISMATCH")) return json({error:"ফাইল ৯০ MB সীমা অতিক্রম করেছে বা সাইজ মেলেনি।"},413,headers);
   // Return a bounded diagnostic code so the upload page can distinguish D1, stream and B2 failures.
   const diagnostic = message.replace(/(AWS4-HMAC-SHA256 Credential=)[^/ ]+/g,"$1[redacted]").replace(/(Signature=)[a-f0-9]+/ig,"$1[redacted]");
   return json({error:"সার্ভারে সাময়িক সমস্যা হয়েছে।",diagnostic},500,headers);
  }
 }
};
