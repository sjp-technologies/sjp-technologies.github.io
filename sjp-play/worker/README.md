# SJP Play Upload API (free-tier-first scaffold)

This API is designed for Cloudflare Workers + D1 + R2. It is **not live** until the account resources, secrets, and deployment are configured.

## Current safety limits
- One video per submission; MP4, WebM, MOV.
- 90 MB maximum per file. Cloudflare Free/Pro zones have a 100 MB incoming request-body cap; the smaller app cap leaves room for headers/metadata. Larger uploads require a different multipart/direct-to-R2 upload flow and must not be advertised as supported yet.
- New uploads stay private in R2 and in D1 as `pending_review`; only published items can be listed or streamed.
- Admin API requires a secret `ADMIN_TOKEN`; never put it in frontend code or Git.
- No public direct publishing, no anonymous access to the admin endpoints.
- The uploader must own the video or have explicit distribution/display permission.

## One-time Cloudflare setup (account owner action required)
1. Create a D1 database named `sjp-play-db`.
2. Create an R2 bucket named `sjp-play-videos`.
3. Put the returned D1 database ID into `wrangler.toml`.
4. Run `npx wrangler d1 execute sjp-play-db --file=./schema.sql`. For an existing database created with the earlier schema, apply `npx wrangler d1 execute sjp-play-db --file=./migrations/0002_media_management.sql` instead.
5. Set a strong secret: `npx wrangler secret put ADMIN_TOKEN`.
6. Deploy from this directory with `npx wrangler deploy`.
7. Set `API_BASE_URL` in the static frontend config to the deployed Worker URL and add that exact website origin to `ALLOWED_ORIGIN`.
8. Test a small owned/licensed video, verify it appears as pending review, approve it in the admin page, and verify public playback.

## Free-tier constraints
Cloudflare Workers Free currently includes 100,000 requests/day and 10 ms CPU per request. D1 and R2 have separate free quotas/limits; storage and request volume must be monitored. The app must stop accepting uploads when quotas are reached rather than silently enabling paid usage. The 90 MB limit is an app-side guard, not a promise of unlimited free storage or bandwidth.

## Not yet included
Creator accounts, email verification, automated copyright fingerprinting, multipart uploads, transcoding/adaptive streaming, and abuse-rate limiting. Thumbnail upload/display, admin metadata editing and permanent deletion, and a basic watch-page view counter are now included in the prototype. View counts are approximate page-open counts, not unique viewers; automated abuse filtering is not yet implemented. These features still require D1 migration and live end-to-end testing.
