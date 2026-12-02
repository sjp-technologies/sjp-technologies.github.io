# MediSondhan — Claude Code Toolkit (বাংলা নির্দেশিকা)

## এই শাখায় যোগ করা কাস্টম Toolkit
Active branch: `feature/medisondhan-dev-worker`.

Skills / Slash commands:
- `/medicine-catalogue-audit` — Generic অনুযায়ী ব্র্যান্ডের regulatory identity যাচাই।
- `/bangla-banglish-search` — বাংলা, English ও Banglish সার্চ পরীক্ষা।
- `/worker-dev-safety` — isolated development Worker নিরাপত্তা।
- `/health-content-sourcing` — স্বাস্থ্যতথ্যের উৎস ও মানবীয় review।
- `/api-security-review` — API, D1 ও admin access review।
- `/repo-check` — repository checks ও regression review।

Specialist agents:
- `health-platform-architect`
- `medicine-catalogue-verifier`
- `worker-security-auditor`
- `api-regression-tester`

## ব্যবহার
1. Claude Code-এ এই repository-র `feature/medisondhan-dev-worker` branch খুলুন।
2. Trust prompt এলে আগে `.claude/` ফাইলগুলো পর্যালোচনা করুন; বুঝে তারপর trust দিন।
3. নতুন session শুরু করে প্রয়োজনীয় slash command বা agent ব্যবহার করুন।
4. কাজের আগে/পরে branch এবং diff যাচাই করুন।

## অত্যন্ত গুরুত্বপূর্ণ
- এই Toolkit project-scoped configuration; GitHub-এ যোগ করলেই আপনার ডিভাইসে Claude Code ইনস্টল হয় না।
- Claude Code চালানোর জন্য computer বা cloud development environment এবং Node.js/Claude Code setup লাগবে।
- কোনো MCP server, external credential, Cloudflare token, Firebase key বা service account স্বয়ংক্রিয়ভাবে যোগ করা হয়নি।
- Hooks ইচ্ছাকৃতভাবে যোগ করা হয়নি; স্বয়ংক্রিয় shell action অনুমোদনের আগে নিরাপত্তা যাচাই প্রয়োজন।
- Development Worker deploy করতে কেবল `worker/wrangler.dev.toml` এবং guarded dev workflow ব্যবহার করতে হবে।
- Default `worker/wrangler.toml` production Worker-এ নির্দেশ করে। এটি দিয়ে MediSondhan development deploy করবেন না।
- মেডিসিন তথ্যের জন্য AI-এর অনুমান গ্রহণযোগ্য নয়; DGDA/DGHS identity evidence ও প্রয়োজনীয় human review ছাড়া record verified করা যাবে না।
- এই Toolkit নিজে থেকে live deployment, medical approval বা public launch করে না।
