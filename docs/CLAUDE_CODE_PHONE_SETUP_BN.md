# ফোন থেকে Claude Code ব্যবহার — MediSondhan

## সবচেয়ে সহজ পদ্ধতি: Claude Code Web
স্থানীয় কম্পিউটার, Node.js বা Android-এ terminal install করার প্রয়োজন নেই।

1. Android Chrome-এ `https://claude.ai/code` খুলুন।
2. Claude account-এ sign in করুন। Claude Code access-সহ subscription বা সমর্থিত Console access প্রয়োজন হতে পারে; ChatGPT subscription দিয়ে এটি স্বয়ংক্রিয়ভাবে পাওয়া যায় না।
3. প্রথমবার GitHub connect/authorize করতে বললে আপনার GitHub account দিয়ে অনুমতি দিন।
4. Repository হিসেবে `sjp-technologies/sjp-technologies.github.io` নির্বাচন করুন।
5. Branch হিসেবে `feature/medisondhan-dev-worker` নির্বাচন করুন; main/production branch-এ development কাজ করবেন না।
6. Session শুরু হলে Claude Code repository-র `CLAUDE.md`, `.claude/agents/` এবং `.claude/skills/` পড়বে।
7. প্রথমে read-only audit চালান। Code edit, commit, push বা deployment-এর আগে diff ও অনুমতি review করুন।

## প্রস্তুত Skills / Slash commands
- `/medicine-catalogue-audit`
- `/bangla-banglish-search`
- `/worker-dev-safety`
- `/health-content-sourcing`
- `/api-security-review`
- `/repo-check`

প্রথম পরীক্ষার prompt:
`প্রথমে শুধু /repo-check এবং /api-security-review অনুযায়ী read-only audit করো। কোনো ফাইল পরিবর্তন, commit, push, database write বা deployment করবে না। Production Worker বা production D1-এ প্রবেশ করবে না।`

## নিরাপত্তা
- GitHub login/password, Cloudflare API token, Firebase key, service-account JSON বা admin password chat-এ দেবেন না।
- Branch অবশ্যই `feature/medisondhan-dev-worker`।
- Development deployment-এর জন্য কেবল `worker/wrangler.dev.toml` এবং guarded workflow ব্যবহার করতে হবে।
- `worker/wrangler.toml` production Worker লক্ষ্য করে; MediSondhan development-এর জন্য এটি ব্যবহার করা যাবে না।
- Medicine candidate-এর ingredient, strength, dosage form, manufacturer বা registration অনুমান করা যাবে না। যাচাই না হলে pending_review।
- Project safety hook স্থানীয়/CLI session-এ production Wrangler deploy আটকায়। Claude Code Web-এর multi-repository Project threads-এ repository hooks কার্যকর নাও হতে পারে; তাই web session-এ deployment করবেন না, শুধু guarded GitHub workflow ও verified checks ব্যবহার করুন।

## CLI / Codespaces বিকল্প
কোনো computer/cloud terminal ব্যবহার করলে official native installer:
`curl -fsSL https://claude.ai/install.sh | bash`
তারপর `claude --version`, `claude` এবং `/login`। Browser-based Claude Code Web ব্যবহার করলে এই install ধাপ প্রয়োজন নেই।
