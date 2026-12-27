const enc = new TextEncoder();
const APPS = {
  medhar: "app_com_medhar_lorai",
  medisondhan: "app_com_sjptechnologies_medisondhan",
  medisondhan_debug: "app_com_sjptechnologies_medisondhan_debug",
  sjp_entertainment_mobile: "app_com_sjp_entertainment_mobile_debug",
  sjp_entertainment_tv: "app_com_sjp_entertainment_tv_debug"
};
let tokenCache = { token: "", expiresAt: 0 };
function b64url(bytes) {
  let s = ""; for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s).replace(/=/g, "").replace(/\+/g, "-").replace(/\//g, "_");
}
function pemBytes(pem) {
  const clean = pem.replace(/-----BEGIN PRIVATE KEY-----|-----END PRIVATE KEY-----|\\s/g, "");
  return Uint8Array.from(atob(clean), c => c.charCodeAt(0));
}
async function accessToken(account) {
  if (tokenCache.token && tokenCache.expiresAt > Date.now() + 60000) return tokenCache.token;
  const now = Math.floor(Date.now() / 1000);
  const header = b64url(enc.encode(JSON.stringify({ alg: "RS256", typ: "JWT" })));
  const claims = b64url(enc.encode(JSON.stringify({
    iss: account.client_email,
    scope: "https://www.googleapis.com/auth/firebase.messaging",
    aud: "https://oauth2.googleapis.com/token",
    iat: now, exp: now + 3600
  })));
  const unsigned = header + "." + claims;
  const key = await crypto.subtle.importKey("pkcs8", pemBytes(account.private_key),
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" }, false, ["sign"]);
  const sig = new Uint8Array(await crypto.subtle.sign("RSASSA-PKCS1-v1_5", key, enc.encode(unsigned)));
  const assertion = unsigned + "." + b64url(sig);
  const response = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST", headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({ grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer", assertion })
  });
  const data = await response.json();
  if (!response.ok || !data.access_token) throw new Error("Firebase OAuth failed: " + (data.error_description || data.error || response.status));
  tokenCache = { token: data.access_token, expiresAt: Date.now() + Number(data.expires_in || 3600) * 1000 };
  return data.access_token;
}
function reply(data, status = 200) {
  return new Response(JSON.stringify(data), { status, headers: { "Content-Type": "application/json; charset=utf-8", "Cache-Control": "no-store" } });
}
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (request.method === "GET" && url.pathname === "/health") return reply({ ok: true, service: "sjp-fcm-api", project: "medhar-lorai" });
    if (request.method !== "POST" || url.pathname !== "/admin/send") return reply({ error: "Not found" }, 404);
    if (!env.FCM_ADMIN_TOKEN || request.headers.get("Authorization") !== "Bearer " + env.FCM_ADMIN_TOKEN) return reply({ error: "Unauthorized" }, 401);
    if (!env.FIREBASE_SERVICE_ACCOUNT_JSON) return reply({ error: "Firebase service account is not configured" }, 503);
    let body;
    try { body = await request.json(); } catch { return reply({ error: "Invalid JSON" }, 400); }
    const app = String(body.app || "");
    const topic = APPS[app];
    const title = String(body.title || "").trim();
    const message = String(body.body || "").trim();
    if (!topic) return reply({ error: "Unknown app. Allowed: " + Object.keys(APPS).join(", ") }, 400);
    if (!title || title.length > 100 || !message || message.length > 500) return reply({ error: "Title (1-100) and body (1-500) are required" }, 400);
    try {
      const account = JSON.parse(env.FIREBASE_SERVICE_ACCOUNT_JSON);
      if (account.project_id !== "medhar-lorai" || !account.client_email || !account.private_key) return reply({ error: "Service account must belong to Firebase project medhar-lorai" }, 400);
      const bearer = await accessToken(account);
      const response = await fetch("https://fcm.googleapis.com/v1/projects/medhar-lorai/messages:send", {
        method: "POST",
        headers: { Authorization: "Bearer " + bearer, "Content-Type": "application/json" },
        body: JSON.stringify({ message: {
          topic,
          notification: { title, body: message },
          data: { title, body: message, app },
          android: { priority: "HIGH", notification: { channel_id: "sjp_app_updates", sound: "default" } }
        }})
      });
      const result = await response.json().catch(() => ({}));
      if (!response.ok) return reply({ error: "FCM send failed", status: response.status, details: result.error?.message || result }, 502);
      return reply({ ok: true, app, topic, messageName: result.name || null });
    } catch (error) {
      return reply({ error: "Notification send failed", details: String(error.message || error) }, 502);
    }
  }
};