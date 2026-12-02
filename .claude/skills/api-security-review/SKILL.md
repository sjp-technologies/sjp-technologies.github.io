---
name: api-security-review
description: Audit MediSondhan Worker and API security, public/private boundaries, D1 queries and admin authorization.
---

# API security review

- Map every route and HTTP method.
- Treat public client routes as read-only.
- Review SQL parameterization, schema constraints, input bounds, rate limits, CORS and error leakage.
- Any admin write must enforce server-side authentication and authorization; client-side hiding is insufficient.
- Review secrets and logs for credential or personal-data exposure.
- Confirm development/production config isolation and branch guards.
- Do not deploy or modify production resources during review.
- Report static findings separately from live tests.
