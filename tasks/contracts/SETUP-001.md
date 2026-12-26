# SETUP-001 — Establish the real project baseline
Status: READY (human decision needed)
Objective: confirm one concept, target platform and Godot version; verify Air/agent support, permissions and cost; create or merge starter into Git safely.
Dependencies: none. Human selects ADR-001.
Scope: setup/docs/registry, no game mechanics; preserve existing repo and work.
Inputs: README, START_HERE, DECISIONS, AIR_SETUP, ADR-001, rules and official docs.
Acceptance: approved concept/engine/target; clean baseline Git state or explicit merge plan; actual agents and skill discovery tested; executable setup check passes; actual Godot smoke result recorded; rules checked; billing constraints captured.
Verification: `python tools/check_setup.py`; run local Godot headless smoke using tests/README.md; inspect Git diff; record tool/version evidence. Mark unavailable checks, never invent.
Route: planner read-only + deterministic tools + human approval. Use economy/normal for setup docs, stronger model only if technical uncertainty warrants.
Escalate: incompatible Godot export/IDE, unavailable agents, conflicting existing repo, unclear rules, budget not approved.
