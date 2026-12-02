---
name: repo-check
description: Run evidence-based checks on the MediSondhan repository before and after a change.
---

# Repository check

1. Record branch, HEAD SHA and working-tree state.
2. Read root CLAUDE.md and the relevant project docs.
3. Identify exact affected files and regression risks.
4. Inspect available package scripts, test commands, Wrangler configs and workflows before executing anything.
5. Run safe targeted checks and review the full diff for unrelated changes/secrets.
6. Never run production deploy commands during normal checks.
7. Report files changed, checks passed/failed/not run, and the evidence for each.
