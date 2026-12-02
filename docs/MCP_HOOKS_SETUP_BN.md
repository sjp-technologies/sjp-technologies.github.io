# MCP ও Hooks — MediSondhan

## MCP সিদ্ধান্ত
এই repository-কে Claude Code Web-এ সরাসরি GitHub দিয়ে connect করা যায়; তাই GitHub MCP server বা PAT এখন প্রয়োজন নেই।

এখন কোনো external MCP server auto-install করা হয়নি। Cloudflare/Firebase MCP-কে production credentials দিলে database, deployment ও user data-তে পরিবর্তনের ক্ষমতা তৈরি হতে পারে। তাই:
1. আগে official publisher/source যাচাই;
2. read-only scope দিয়ে শুরু;
3. production credentials নয়—আলাদা dev-only identity;
4. কোনো token, service-account JSON বা admin password repository/chat-এ নয়;
5. write/deploy tools কেবল স্পষ্ট অনুমোদনের পর।

## Hook
`.claude/settings.json` Bash PreToolUse hook চালু করে। `.claude/hooks/safety_gate.py`:
- force push, hard reset ও recursive deletion আটকায়;
- সব Wrangler deploy আটকায়, শুধু `wrangler.dev.toml`-সহ এবং `feature/medisondhan-dev-worker` branch-এ থাকা deployment ছাড়া;
- Firebase deploy আটকায়।

এটি অতিরিক্ত safety guard; সম্পূর্ণ security boundary নয়। Claude Code Web Project threads-এ repository hooks নাও চলতে পারে। Local CLI/Codespaces-এ `/status` দিয়ে settings loaded কি না এবং নিরাপদ test command দিয়ে hook কার্যকর কি না যাচাই করতে হবে।
