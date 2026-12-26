---
name: session-handoff
description: Persist scoped task state for a fresh session without relying on chat compaction.
---

Use tasks/handoffs/TEMPLATE.md. Record task ID, status, base/current commit, branch and working tree state, completed and unfinished acceptance criteria, changed files, decisions and references, actual command/results, blockers, minimum context and exact next action. Preserve partial work safely; do not discard or overwrite unrelated edits. Next session verifies branch/state, reads original contract, inspects actual changes and re-runs relevant checks. Separate verified outcomes from assumptions. If user input or permissions are needed, mark blocked.
