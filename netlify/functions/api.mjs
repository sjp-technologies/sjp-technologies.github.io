import { createClient } from "@libsql/client";
import worker from "../../worker/src/index.js";
import { createD1Compat } from "../../worker/src/libsql-d1-adapter.js";
import { createTursoVisitorStore, createTursoVisitorStoreBinding } from "../../worker/src/turso-visitor-store.js";

let runtime;

function getRuntime() {
  if (runtime) return runtime;
  const url = process.env.TURSO_DATABASE_URL || "";
  const authToken = process.env.TURSO_AUTH_TOKEN || "";
  if (!url) throw new Error("TURSO_DATABASE_URL is not configured");
  if (!url.startsWith(":memory:") && !authToken) throw new Error("TURSO_AUTH_TOKEN is not configured");

  const client = createClient({ url, ...(authToken ? { authToken } : {}) });
  const db = createD1Compat(client);
  const visitorStore = createTursoVisitorStore(client);
  const env = {
    MEDISONDHAN_DB: db,
    VISITOR_STORE: createTursoVisitorStoreBinding(visitorStore),
    ADMIN_PASSWORD: process.env.ADMIN_PASSWORD || "",
    MEDISONDHAN_ADMIN_PASSWORD: process.env.MEDISONDHAN_ADMIN_PASSWORD || "",
    GA4_PROPERTY_ID: process.env.GA4_PROPERTY_ID || "",
    GA4_SERVICE_ACCOUNT_JSON: process.env.GA4_SERVICE_ACCOUNT_JSON || "",
  };
  runtime = { client, env };
  return runtime;
}

export default async (request, context) => {
  try {
    const { env } = getRuntime();
    // The existing Worker reads CF-Connecting-IP. Never trust a client-supplied
    // copy on this host: overwrite it with Netlify's trusted context.ip value.
    const headers = new Headers(request.headers);
    headers.delete("CF-Connecting-IP");
    if (context?.ip) headers.set("CF-Connecting-IP", context.ip);
    const routedRequest = new Request(request, { headers });
    return await worker.fetch(routedRequest, env);
  } catch (error) {
    const message = String(error?.message || error);
    const status = /not configured/.test(message) ? 503 : 500;
    return new Response(JSON.stringify({ ok: false, error: "Independent API is not ready", detail: message.slice(0, 200) }), {
      status,
      headers: { "Content-Type": "application/json; charset=utf-8", "Access-Control-Allow-Origin": "*" },
    });
  }
};

export const config = {
  // This is a dedicated API-only Netlify site. The static website remains on
  // GitHub Pages and is not served or modified by this function.
  path: "/*",
};
