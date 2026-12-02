#!/usr/bin/env python3
"""PreToolUse safety gate for the MediSondhan development repository."""
import json
import subprocess
import sys

try:
    payload = json.load(sys.stdin)
except Exception:
    print("Safety gate could not parse hook input; blocking the command.", file=sys.stderr)
    sys.exit(2)

command = str((payload.get("tool_input") or {}).get("command", "")).lower()
blocked = [
    ("git push --force", "Force-push is disabled to protect repository history."),
    ("--force-with-lease", "Force-push is disabled to protect repository history."),
    ("git reset --hard", "Hard reset is disabled; use a reviewed recovery plan."),
    ("rm -rf", "Recursive deletion is disabled by the project safety gate."),
    ("wrangler deploy", "MediSondhan deployment must use the isolated development config and approved branch."),
    ("firebase deploy", "Firebase production deployment requires separate explicit approval."),
]
for needle, reason in blocked:
    if needle in command:
        if needle == "wrangler deploy" and "wrangler.dev.toml" in command:
            try:
                branch = subprocess.check_output(
                    ["git", "branch", "--show-current"],
                    text=True, stderr=subprocess.DEVNULL, timeout=2,
                ).strip()
            except Exception:
                branch = ""
            if branch == "feature/medisondhan-dev-worker":
                continue
        print(reason, file=sys.stderr)
        sys.exit(2)
sys.exit(0)
