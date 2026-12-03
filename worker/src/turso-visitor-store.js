/**
 * Turso-backed replacement for the Cloudflare VisitorStore Durable Object.
 *
 * Each former Durable Object ID is retained as a store_id namespace so
 * MediSondhan and the main SJP website remain isolated.
 */
const enc = new TextEncoder();

function json(data, status = 200) {
  return new Response(JSON.stringify(data), {
    status,
    headers: { "Content-Type": "application/json; charset=utf-8" },
  });
}

function objects(result) {
  const columns = result?.columns || [];
  return (result?.rows || []).map((row) => {
    const out = {};
    columns.forEach((column, index) => {
      const name = typeof column === "string" ? column : column.name;
      if (name) out[name] = row[name] !== undefined ? row[name] : row[index];
    });
    return out;
  });
}

async function rows(client, sql, args = []) {
  return objects(await client.execute({ sql, args }));
}
async function one(client, sql, args = []) {
  return (await rows(client, sql, args))[0] ?? null;
}
async function txOne(tx, sql, args = []) {
  return objects(await tx.execute({ sql, args }))[0] ?? null;
}
async function readBody(request) {
  try { return await request.json(); } catch { return null; }
}
function dhakaDay(now = Date.now()) {
  const parts = new Intl.DateTimeFormat("en-CA", {
    timeZone: "Asia/Dhaka", year: "numeric", month: "2-digit", day: "2-digit",
  }).formatToParts(new Date(now));
  const value = Object.fromEntries(parts.map((part) => [part.type, part.value]));
  return value.year + "-" + value.month + "-" + value.day;
}
function validDate(value) {
  return /^\d{4}-\d{2}-\d{2}$/.test(value) && !Number.isNaN(Date.parse(value + "T00:00:00Z"));
}
function safeNumber(value) { return Number(value || 0); }

const SCHEMA = [
  `CREATE TABLE IF NOT EXISTS visitor_store_visitors (
    store_id TEXT NOT NULL, visitor_id TEXT NOT NULL,
    first_seen INTEGER NOT NULL, last_seen INTEGER NOT NULL,
    PRIMARY KEY (store_id, visitor_id)
  )`,
  `CREATE TABLE IF NOT EXISTS visitor_store_daily_visits (
    store_id TEXT NOT NULL, visitor_id TEXT NOT NULL, visit_day TEXT NOT NULL,
    PRIMARY KEY (store_id, visitor_id, visit_day)
  )`,
  `CREATE TABLE IF NOT EXISTS visitor_store_download_clicks (
    id INTEGER PRIMARY KEY AUTOINCREMENT, store_id TEXT NOT NULL,
    app_id TEXT NOT NULL, app_name TEXT NOT NULL,
    clicked_at INTEGER NOT NULL, download_day TEXT NOT NULL
  )`,
  `CREATE INDEX IF NOT EXISTS idx_visitor_store_downloads ON visitor_store_download_clicks(store_id, download_day)`,
  `CREATE TABLE IF NOT EXISTS visitor_store_config (
    store_id TEXT NOT NULL, config_key TEXT NOT NULL,
    config_value TEXT NOT NULL, updated_at INTEGER NOT NULL,
    PRIMARY KEY (store_id, config_key)
  )`,
  `CREATE TABLE IF NOT EXISTS visitor_store_audit (
    id INTEGER PRIMARY KEY AUTOINCREMENT, store_id TEXT NOT NULL,
    action TEXT NOT NULL, config_key TEXT NOT NULL, changed_at INTEGER NOT NULL,
    summary TEXT NOT NULL, actor TEXT NOT NULL DEFAULT 'owner',
    before_value TEXT, after_value TEXT
  )`,
  `CREATE INDEX IF NOT EXISTS idx_visitor_store_audit ON visitor_store_audit(store_id, id DESC)`,
  `CREATE TABLE IF NOT EXISTS visitor_store_login_attempts (
    store_id TEXT NOT NULL, client_key TEXT NOT NULL, failures INTEGER NOT NULL DEFAULT 0,
    window_started_at INTEGER NOT NULL, blocked_until INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (store_id, client_key)
  )`,
];

export function createTursoVisitorStore(client) {
  if (!client || typeof client.execute !== "function" || typeof client.batch !== "function") {
    throw new TypeError("A compatible @libsql/client instance is required");
  }

  let schemaReady;
  async function ensureSchema() {
    if (!schemaReady) {
      schemaReady = client.batch(SCHEMA.map((sql) => ({ sql, args: [] })), "write")
        .catch((error) => { schemaReady = undefined; throw error; });
    }
    await schemaReady;
  }

  async function audit(tx, storeId, action, configKey, summary, beforeValue = null, afterValue = null) {
    await tx.execute({
      sql: `INSERT INTO visitor_store_audit
        (store_id,action,config_key,changed_at,summary,actor,before_value,after_value)
        VALUES(?,?,?,?,?,?,?,?)`,
      args: [storeId, action, configKey, Date.now(), summary, "owner",
        beforeValue === null ? null : JSON.stringify(beforeValue),
        afterValue === null ? null : JSON.stringify(afterValue)],
    });
  }

  async function fetchForStore(storeId, request) {
    await ensureSchema();
    const url = new URL(request.url);
    const path = url.pathname;
    const now = Date.now();
    const today = dhakaDay(now);

    if (path === "/login-rate-limit" && request.method === "POST") {
      const body = await readBody(request);
      if (!body) return json({ error: "Invalid JSON" }, 400);
      const clientKey = String(body.clientKey || "");
      const action = String(body.action || "");
      if (!/^[a-f0-9]{64}$/.test(clientKey) || !["check", "failure", "success"].includes(action)) {
        return json({ error: "Invalid rate-limit request" }, 400);
      }
      const tx = await client.transaction("write");
      try {
        const current = await txOne(tx,
          "SELECT failures,window_started_at,blocked_until FROM visitor_store_login_attempts WHERE store_id=? AND client_key=?",
          [storeId, clientKey]);
        if (action === "success") {
          await tx.execute({ sql: "DELETE FROM visitor_store_login_attempts WHERE store_id=? AND client_key=?", args: [storeId, clientKey] });
          await tx.commit();
          return json({ ok: true, allowed: true, reset: true });
        }
        if (action === "check") {
          if (current && Number(current.blocked_until) > now) {
            await tx.commit();
            return json({ ok: true, allowed: false, retryAfterSeconds: Math.ceil((Number(current.blocked_until) - now) / 1000) }, 429);
          }
          if (current && now - Number(current.window_started_at) >= 900000) {
            await tx.execute({ sql: "DELETE FROM visitor_store_login_attempts WHERE store_id=? AND client_key=?", args: [storeId, clientKey] });
          }
          await tx.commit();
          return json({ ok: true, allowed: true });
        }
        let failures = current && now - Number(current.window_started_at) < 900000 ? Number(current.failures) : 0;
        const started = failures ? Number(current.window_started_at) : now;
        failures += 1;
        const blocked = failures >= 5 ? now + 900000 : 0;
        await tx.execute({
          sql: `INSERT INTO visitor_store_login_attempts(store_id,client_key,failures,window_started_at,blocked_until)
            VALUES(?,?,?,?,?) ON CONFLICT(store_id,client_key) DO UPDATE SET
            failures=excluded.failures,window_started_at=excluded.window_started_at,blocked_until=excluded.blocked_until`,
          args: [storeId, clientKey, failures, started, blocked],
        });
        await tx.commit();
        return json({ ok: true, allowed: blocked === 0, failures, retryAfterSeconds: blocked ? 900 : 0 }, blocked ? 429 : 200);
      } catch (error) {
        try { await tx.rollback(); } catch {}
        throw error;
      }
    }

    if (path === "/download-click" && request.method === "POST") {
      const body = await readBody(request);
      if (!body) return json({ error: "Invalid JSON" }, 400);
      const appId = String(body.appId || "").trim().toLowerCase();
      const appName = String(body.appName || "").trim().slice(0, 100);
      if (!/^[a-z0-9][a-z0-9_-]{1,59}$/.test(appId) || !appName) {
        return json({ error: "Valid appId and appName required" }, 400);
      }
      await client.execute({
        sql: "INSERT INTO visitor_store_download_clicks(store_id,app_id,app_name,clicked_at,download_day) VALUES(?,?,?,?,?)",
        args: [storeId, appId, appName, now, today],
      });
      return json({ ok: true, tracked: true });
    }

    if (path === "/download-report" && request.method === "GET") {
      const startDate = String(url.searchParams.get("startDate") || "2000-01-01");
      const endDate = String(url.searchParams.get("endDate") || today);
      if (!validDate(startDate) || !validDate(endDate) || startDate > endDate) return json({ error: "Invalid date range" }, 400);
      const apps = await rows(client,
        `SELECT app_id AS appId,app_name AS appName,COUNT(*) AS clicks
         FROM visitor_store_download_clicks WHERE store_id=? AND download_day>=? AND download_day<=?
         GROUP BY app_id,app_name ORDER BY clicks DESC,app_name ASC`,
        [storeId, startDate, endDate]);
      const total = await one(client,
        "SELECT COUNT(*) AS total FROM visitor_store_download_clicks WHERE store_id=? AND download_day>=? AND download_day<=?",
        [storeId, startDate, endDate]);
      return json({ ok: true, startDate, endDate, total: safeNumber(total?.total),
        apps: apps.map((item) => ({ ...item, clicks: safeNumber(item.clicks) })),
        metric: "download_button_clicks",
        note: "Counts website download-button clicks, not confirmed completed downloads or installs." });
    }

    if (path === "/visit" && request.method === "POST") {
      const body = await readBody(request);
      if (!body) return json({ error: "Invalid JSON" }, 400);
      const visitorId = String(body.visitorId || "").slice(0, 100);
      if (!/^[a-zA-Z0-9_-]{8,100}$/.test(visitorId)) return json({ error: "Valid visitorId required" }, 400);
      const tx = await client.transaction("write");
      try {
        const found = await txOne(tx, "SELECT visitor_id FROM visitor_store_visitors WHERE store_id=? AND visitor_id=?", [storeId, visitorId]);
        await tx.execute({
          sql: `INSERT INTO visitor_store_visitors(store_id,visitor_id,first_seen,last_seen) VALUES(?,?,?,?)
            ON CONFLICT(store_id,visitor_id) DO UPDATE SET last_seen=excluded.last_seen`,
          args: [storeId, visitorId, now, now],
        });
        await tx.execute({
          sql: "INSERT OR IGNORE INTO visitor_store_daily_visits(store_id,visitor_id,visit_day) VALUES(?,?,?)",
          args: [storeId, visitorId, today],
        });
        await tx.commit();
        return json({ ok: true, newVisitor: !found });
      } catch (error) { try { await tx.rollback(); } catch {} throw error; }
    }

    if (path === "/heartbeat" && request.method === "POST") {
      const body = await readBody(request);
      if (!body) return json({ error: "Invalid JSON" }, 400);
      const visitorId = String(body.visitorId || "").slice(0, 100);
      if (!/^[a-zA-Z0-9_-]{8,100}$/.test(visitorId)) return json({ error: "Valid visitorId required" }, 400);
      await client.execute({
        sql: "UPDATE visitor_store_visitors SET last_seen=? WHERE store_id=? AND visitor_id=?",
        args: [now, storeId, visitorId],
      });
      return json({ ok: true });
    }

    if (path === "/stats" && request.method === "GET") {
      const [total, online, daily] = await Promise.all([
        one(client, "SELECT COUNT(*) AS total FROM visitor_store_visitors WHERE store_id=?", [storeId]),
        one(client, "SELECT COUNT(*) AS total FROM visitor_store_visitors WHERE store_id=? AND last_seen>=?", [storeId, now - 90000]),
        one(client, "SELECT COUNT(*) AS total FROM visitor_store_daily_visits WHERE store_id=? AND visit_day=?", [storeId, today]),
      ]);
      return json({ totalVisitors: safeNumber(total?.total), todayVisitors: safeNumber(daily?.total),
        currentlyOnline: safeNumber(online?.total), onlineWindowSeconds: 90, timezone: "Asia/Dhaka" });
    }

    if (path === "/diagnostics" && request.method === "GET") {
      const configRows = await rows(client, "SELECT config_key,updated_at FROM visitor_store_config WHERE store_id=? ORDER BY config_key", [storeId]);
      const pagesRow = await one(client, "SELECT config_value FROM visitor_store_config WHERE store_id=? AND config_key='page_cms'", [storeId]);
      let pageCount = 0;
      try { pageCount = Object.keys(JSON.parse(pagesRow?.config_value || "{}") || {}).length; } catch {}
      const counts = {
        siteConfig: configRows.length,
        cmsPages: pageCount,
        homepageContent: configRows.some((row) => row.config_key === "homepage_content"),
        visitors: safeNumber((await one(client, "SELECT COUNT(*) AS total FROM visitor_store_visitors WHERE store_id=?", [storeId]))?.total),
        dailyVisits: safeNumber((await one(client, "SELECT COUNT(*) AS total FROM visitor_store_daily_visits WHERE store_id=?", [storeId]))?.total),
        audit: safeNumber((await one(client, "SELECT COUNT(*) AS total FROM visitor_store_audit WHERE store_id=?", [storeId]))?.total),
      };
      return json({ ok: true, checkedAt: now, timezone: "Asia/Dhaka", counts, configKeys: configRows.map((row) => row.config_key) });
    }

    if (path === "/audit-event" && request.method === "POST") {
      const event = await readBody(request);
      if (!event) return json({ error: "Invalid JSON" }, 400);
      const action = String(event.action || "ADMIN_ACTION").slice(0, 80);
      const configKey = String(event.config_key || "admin").slice(0, 120);
      const summary = String(event.summary || "Admin action").slice(0, 500);
      const actor = String(event.actor || "owner").slice(0, 80);
      await client.execute({
        sql: `INSERT INTO visitor_store_audit(store_id,action,config_key,changed_at,summary,actor,before_value,after_value)
          VALUES(?,?,?,?,?,?,?,?)`,
        args: [storeId, action, configKey, now, summary, actor,
          event.before_value == null ? null : JSON.stringify(event.before_value),
          event.after_value == null ? null : JSON.stringify(event.after_value)],
      });
      return json({ ok: true });
    }

    if (path === "/audit" && request.method === "GET") {
      const items = await rows(client,
        "SELECT id,action,config_key,changed_at,summary,actor,before_value,after_value FROM visitor_store_audit WHERE store_id=? ORDER BY id DESC LIMIT 200",
        [storeId]);
      return json({ items });
    }

    if (path === "/backup" && request.method === "GET") {
      const [siteConfig, visitors, dailyVisits, appDownloadClicks, audit] = await Promise.all([
        rows(client, "SELECT config_key,config_value,updated_at FROM visitor_store_config WHERE store_id=? ORDER BY config_key", [storeId]),
        rows(client, "SELECT visitor_id,first_seen,last_seen FROM visitor_store_visitors WHERE store_id=? ORDER BY visitor_id", [storeId]),
        rows(client, "SELECT visitor_id,visit_day FROM visitor_store_daily_visits WHERE store_id=? ORDER BY visit_day,visitor_id", [storeId]),
        rows(client, "SELECT id,app_id,app_name,clicked_at,download_day FROM visitor_store_download_clicks WHERE store_id=? ORDER BY id", [storeId]),
        rows(client, "SELECT id,action,config_key,changed_at,summary,actor,before_value,after_value FROM visitor_store_audit WHERE store_id=? ORDER BY id", [storeId]),
      ]);
      return json({ format: "sjp-website-backup-v2", storeId, createdAt: now, timezone: "Asia/Dhaka",
        scope: ["site_config", "visitors", "daily_visits", "app_download_clicks", "admin_audit"],
        siteConfig, visitors, dailyVisits, appDownloadClicks, audit });
    }

    if (path === "/restore" && request.method === "POST") {
      const backup = await readBody(request);
      if (!backup) return json({ error: "Invalid JSON" }, 400);
      if (backup.format !== "sjp-website-backup-v2" || !Array.isArray(backup.siteConfig) ||
          !Array.isArray(backup.visitors) || !Array.isArray(backup.dailyVisits) ||
          !Array.isArray(backup.audit) || !(backup.appDownloadClicks === undefined || Array.isArray(backup.appDownloadClicks))) {
        return json({ error: "Backup format invalid or incomplete" }, 400);
      }
      if (backup.storeId && backup.storeId !== storeId) return json({ error: "Backup belongs to a different store namespace" }, 400);
      const clicks = backup.appDownloadClicks || [];
      if (backup.siteConfig.length > 500 || backup.visitors.length > 200000 || backup.dailyVisits.length > 500000 ||
          clicks.length > 500000 || backup.audit.length > 100000) return json({ error: "Backup exceeds safe limits" }, 413);
      for (const item of backup.siteConfig) if (typeof item.config_key !== "string" || typeof item.config_value !== "string" || !Number.isFinite(Number(item.updated_at))) return json({ error: "Invalid site config row" }, 400);
      for (const item of backup.visitors) if (typeof item.visitor_id !== "string" || !Number.isFinite(Number(item.first_seen)) || !Number.isFinite(Number(item.last_seen))) return json({ error: "Invalid visitor row" }, 400);
      for (const item of backup.dailyVisits) if (typeof item.visitor_id !== "string" || typeof item.visit_day !== "string") return json({ error: "Invalid daily visit row" }, 400);
      for (const item of clicks) if (typeof item.app_id !== "string" || typeof item.app_name !== "string" || !Number.isFinite(Number(item.clicked_at)) || typeof item.download_day !== "string") return json({ error: "Invalid app download click row" }, 400);
      for (const item of backup.audit) if (typeof item.action !== "string" || typeof item.config_key !== "string" || !Number.isFinite(Number(item.changed_at)) || typeof item.summary !== "string") return json({ error: "Invalid audit row" }, 400);
      const counts = { siteConfig: backup.siteConfig.length, visitors: backup.visitors.length,
        dailyVisits: backup.dailyVisits.length, appDownloadClicks: clicks.length, audit: backup.audit.length };
      if (backup.dryRun === true) return json({ ok: true, dryRun: true, validated: true, counts,
        message: "Backup validated; no database rows were changed." });

      const tx = await client.transaction("write");
      try {
        for (const table of ["visitor_store_config", "visitor_store_visitors", "visitor_store_daily_visits",
          "visitor_store_download_clicks", "visitor_store_audit"]) {
          await tx.execute({ sql: "DELETE FROM " + table + " WHERE store_id=?", args: [storeId] });
        }
        for (const item of backup.siteConfig) await tx.execute({
          sql: "INSERT INTO visitor_store_config(store_id,config_key,config_value,updated_at) VALUES(?,?,?,?)",
          args: [storeId, item.config_key, item.config_value, Number(item.updated_at)],
        });
        for (const item of backup.visitors) await tx.execute({
          sql: "INSERT INTO visitor_store_visitors(store_id,visitor_id,first_seen,last_seen) VALUES(?,?,?,?)",
          args: [storeId, item.visitor_id, Number(item.first_seen), Number(item.last_seen)],
        });
        for (const item of backup.dailyVisits) await tx.execute({
          sql: "INSERT INTO visitor_store_daily_visits(store_id,visitor_id,visit_day) VALUES(?,?,?)",
          args: [storeId, item.visitor_id, item.visit_day],
        });
        for (const item of clicks) await tx.execute({
          sql: "INSERT INTO visitor_store_download_clicks(id,store_id,app_id,app_name,clicked_at,download_day) VALUES(?,?,?,?,?,?)",
          args: [Number(item.id || 0) || null, storeId, item.app_id, item.app_name, Number(item.clicked_at), item.download_day],
        });
        for (const item of backup.audit) await tx.execute({
          sql: `INSERT INTO visitor_store_audit(store_id,action,config_key,changed_at,summary,actor,before_value,after_value)
            VALUES(?,?,?,?,?,?,?,?)`,
          args: [storeId, item.action, item.config_key, Number(item.changed_at), item.summary,
            String(item.actor || "owner"), item.before_value ?? null, item.after_value ?? null],
        });
        await tx.commit();
      } catch (error) { try { await tx.rollback(); } catch {} return json({ error: "Restore failed; transaction rolled back" }, 500); }
      const auditTx = await client.transaction("write");
      try {
        await audit(auditTx, storeId, "RESTORE", "full_database", "Full website database restored from v2 backup", null, counts);
        await auditTx.commit();
      } catch (error) { try { await auditTx.rollback(); } catch {} }
      return json({ ok: true, restored: counts });
    }

    if (path === "/pages" && request.method === "GET") {
      const item = await one(client, "SELECT config_value,updated_at FROM visitor_store_config WHERE store_id=? AND config_key='page_cms'", [storeId]);
      let pages = {};
      if (item) { try { pages = JSON.parse(item.config_value); } catch {} }
      return json({ pages, updatedAt: item?.updated_at || null });
    }

    if (path === "/pages" && request.method === "POST") {
      const body = await readBody(request);
      if (!body) return json({ error: "Invalid JSON" }, 400);
      const allowed = ["index", "about", "apps", "advertise", "battle-of-brains", "contact", "resources", "upcoming"];
      if (typeof body.page !== "string" || !allowed.includes(body.page)) return json({ error: "Invalid page" }, 400);
      const fields = ["title", "heroText", "introText", "heroImage", "primaryButtonText", "primaryButtonUrl",
        "secondaryButtonText", "secondaryButtonUrl", "sectionTitle", "sectionText", "section2Title", "section2Text", "seoDescription"];
      const content = {};
      for (const field of fields) {
        const value = String(body[field] ?? "").trim();
        if (value.length > 1200) return json({ error: field + " সর্বোচ্চ ১২০০ অক্ষর" }, 400);
        if ((field.endsWith("Url") || field === "heroImage") && value && !/^https:\/\//i.test(value)) return json({ error: field + "-এ https URL দিতে হবে" }, 400);
        content[field] = value;
      }
      const tx = await client.transaction("write");
      try {
        const row = await txOne(tx, "SELECT config_value FROM visitor_store_config WHERE store_id=? AND config_key='page_cms'", [storeId]);
        let pages = {}; if (row) { try { pages = JSON.parse(row.config_value); } catch {} }
        const before = pages[body.page] || null;
        pages[body.page] = content;
        const value = JSON.stringify(pages);
        await audit(tx, storeId, "UPDATE", "page_cms:" + body.page, "Page CMS updated: " + body.page, before, content);
        await tx.execute({
          sql: `INSERT INTO visitor_store_config(store_id,config_key,config_value,updated_at) VALUES(?,'page_cms',?,?)
            ON CONFLICT(store_id,config_key) DO UPDATE SET config_value=excluded.config_value,updated_at=excluded.updated_at`,
          args: [storeId, value, now],
        });
        await tx.commit();
        return json({ ok: true, page: body.page, content, updatedAt: now });
      } catch (error) { try { await tx.rollback(); } catch {} throw error; }
    }

    if (path === "/config" && request.method === "GET") {
      const row = await one(client, "SELECT config_value,updated_at FROM visitor_store_config WHERE store_id=? AND config_key='announcement'", [storeId]);
      let announcement = { enabled: false, text: "", updatedAt: null };
      if (row) { try { announcement = { ...JSON.parse(row.config_value), updatedAt: row.updated_at }; } catch {} }
      return json({ announcement });
    }

    if (path === "/config" && request.method === "POST") {
      const body = await readBody(request);
      if (!body) return json({ error: "Invalid JSON" }, 400);
      const text = String(body.text || "").trim();
      const enabled = body.enabled === true;
      if (text.length > 300) return json({ error: "নোটিশ সর্বোচ্চ ৩০০ অক্ষরের হতে পারবে" }, 400);
      const value = JSON.stringify({ enabled, text });
      const tx = await client.transaction("write");
      try {
        const previous = (await txOne(tx, "SELECT config_value FROM visitor_store_config WHERE store_id=? AND config_key='announcement'", [storeId]))?.config_value ?? null;
        await audit(tx, storeId, "UPDATE", "announcement", "Notice updated", previous, value);
        await tx.execute({
          sql: `INSERT INTO visitor_store_config(store_id,config_key,config_value,updated_at) VALUES(?,'announcement',?,?)
            ON CONFLICT(store_id,config_key) DO UPDATE SET config_value=excluded.config_value,updated_at=excluded.updated_at`,
          args: [storeId, value, now],
        });
        await tx.commit();
        return json({ ok: true, announcement: { enabled, text, updatedAt: now } });
      } catch (error) { try { await tx.rollback(); } catch {} throw error; }
    }

    if (path === "/content" && request.method === "GET") {
      const row = await one(client, "SELECT config_value,updated_at FROM visitor_store_config WHERE store_id=? AND config_key='homepage_content'", [storeId]);
      let content = {};
      if (row) { try { content = { ...JSON.parse(row.config_value), updatedAt: row.updated_at }; } catch {} }
      return json({ content });
    }

    if (path === "/content" && request.method === "POST") {
      const body = await readBody(request);
      if (!body) return json({ error: "Invalid JSON" }, 400);
      const fields = ["heroTitle", "heroSubtitle", "heroPrimaryButton", "heroSecondaryButton", "featuredTitle", "featuredDescription", "appDescription"];
      const content = {};
      for (const field of fields) {
        const value = String(body[field] ?? "").trim();
        if (value.length > 500) return json({ error: field + " সর্বোচ্চ ৫০০ অক্ষর হতে পারবে" }, 400);
        content[field] = value;
      }
      const value = JSON.stringify(content);
      const tx = await client.transaction("write");
      try {
        const previous = (await txOne(tx, "SELECT config_value FROM visitor_store_config WHERE store_id=? AND config_key='homepage_content'", [storeId]))?.config_value ?? null;
        await audit(tx, storeId, "UPDATE", "homepage_content", "Homepage CMS updated", previous, value);
        await tx.execute({
          sql: `INSERT INTO visitor_store_config(store_id,config_key,config_value,updated_at) VALUES(?,'homepage_content',?,?)
            ON CONFLICT(store_id,config_key) DO UPDATE SET config_value=excluded.config_value,updated_at=excluded.updated_at`,
          args: [storeId, value, now],
        });
        await tx.commit();
        return json({ ok: true, content: { ...content, updatedAt: now } });
      } catch (error) { try { await tx.rollback(); } catch {} throw error; }
    }

    return json({ error: "Not found" }, 404);
  }

  return {
    async fetch(storeId, request) {
      const allowedStores = new Set(["global-visitor-store", "medisondhan-visitor-store"]);
      if (!allowedStores.has(storeId)) return json({ error: "Unknown visitor store namespace" }, 404);
      try { return await fetchForStore(storeId, request); }
      catch (error) {
        console.error("Turso visitor store error", String(error?.message || error).slice(0, 300));
        return json({ error: "Visitor store temporarily unavailable" }, 502);
      }
    },
  };
}

/** Adapter matching the subset of Cloudflare's Durable Object namespace API
 * used by the existing Worker: idFromName() and get(id).fetch(request).
 */
export function createTursoVisitorStoreBinding(store) {
  if (!store || typeof store.fetch !== "function") throw new TypeError("Turso VisitorStore instance required");
  return {
    idFromName(name) { return { name: String(name) }; },
    get(id) {
      const storeId = typeof id === "string" ? id : String(id?.name || "");
      return { fetch(request) { return store.fetch(storeId, request); } };
    },
  };
}
