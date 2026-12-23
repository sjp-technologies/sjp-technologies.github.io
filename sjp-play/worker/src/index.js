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
  const headers = { "Vary":"Origin", "Access-Control-Allow-Methods":"GET,POST,PUT,PATCH,OPTIONS", "Access-Control-Allow-Headers":"Content-Type,Authorization,X-Upload-Token", "Access-Control-Max-Age":"86400" };
  if (allowed.includes(origin)) headers["Access-Control-Allow-Origin"] = origin;
  return headers;
}
function admin(request, env) {
  const auth = request.headers.get("Authorization") || "";
  return !!env.ADMIN_TOKEN && auth === "Bearer " + env.ADMIN_TOKEN;
}
function safeName(name) { return (name || "video").replace(/[^a-zA-Z0-9._-]/g,"_").slice(0,120); }

function hex(bytes) { return [...new Uint8Array(bytes)].map(b=>b.toString(16).padStart(2,"0")).join(""); }
async function hmac(key, value) {
 const k = await crypto.subtle.importKey("raw", key, {name:"HMAC",hash:"SHA-256"}, false, ["sign"]);
 return new Uint8Array(await crypto.subtle.sign("HMAC", k, new TextEncoder().encode(value)));
}
function awsEncode(value) { return encodeURIComponent(value).replace(/[!'()*]/g,c=>"%"+c.charCodeAt(0).toString(16).toUpperCase()); }
async function b2Request(env, method, key, body=null, extraHeaders={}) {
 const endpoint = new URL(env.B2_ENDPOINT);
 const region = env.B2_REGION || "us-east-005";
 const bucket = env.B2_BUCKET_NAME;
 if (!env.B2_KEY_ID || !env.B2_APPLICATION_KEY || !bucket || !env.B2_ENDPOINT) throw new Error("B2_CONFIGURATION_MISSING");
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
   if (path === "/api/health" && request.method === "GET") return json({ok:true,service:"sjp-play-api"},200,headers);

   if (path === "/api/submissions" && request.method === "POST") {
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
    let received = 0;
    const cappedBody = request.body.pipeThrough(new TransformStream({
      transform(chunk, controller) {
        received += chunk.byteLength;
        if (received > MAX_BYTES || received > row.file_size) throw new Error("UPLOAD_TOO_LARGE_OR_MISMATCH");
        controller.enqueue(chunk);
      }
    }));
    await b2Put(env,key,cappedBody,{httpMetadata:{contentType:row.mime_type,cacheControl:"public, max-age=3600"}});
    if (received !== row.file_size) { await b2Delete(env,key); return json({error:"ফাইলের প্রকৃত সাইজ জমার তথ্যের সঙ্গে মেলেনি।"},400,headers); }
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
   console.error("SJP Play API error",err);
   if (String(err && err.message || "").includes("UPLOAD_TOO_LARGE_OR_MISMATCH")) return json({error:"ফাইল ৯০ MB সীমা অতিক্রম করেছে বা সাইজ মেলেনি।"},413,headers);
   return json({error:"সার্ভারে সাময়িক সমস্যা হয়েছে।"},500,headers);
  }
 }
};
