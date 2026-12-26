---
name: review-code
description: Independently review code against approved requirements and identify defects, regressions and missing evidence.
---

Read original task contract, accepted interfaces, diff and relevant tests. Use read-only review session if supported. Check correctness, edge cases, scope, security, state lifecycle, maintainability, performance and test quality. Report severity, affected paths/symbols, evidence, reproduction and proposed resolution. Distinguish verified defects from hypotheses. Report what was not inspected or tested. Do not silently edit or merge. Human decides disposition.

For hybrid changes inspect ABI/registration, memory ownership, bounds, threading, parity, fallback, hot-path boundary calls, pinned dependency and export tests. Follow docs/CODING_CONVENTIONS.md.
