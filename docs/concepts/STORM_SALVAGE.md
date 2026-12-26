# Storm Salvage — earlier project direction
Status: preserved concept, details below are a reconstructed proposal, not the missing original GDD.

Pitch: a compact, Vietnamese-inspired storm/salvage game about navigating danger and recovering valuable cargo, balancing risk and reward. Stylized Đông Hồ-inspired visual language offers differentiation; build original artwork rather than copying an existing print.

Proposed prototype: player moves through a readable arena, collects salvage, avoids telegraphed storm hazards, banks/escapes with a score before the end of a short session. Make risky routes and safe decisions visibly distinct. Deterministic hazard patterns allow fair retries and tests. End screen exposes score and replay. If selected, determine exact movement, scoring, hazards and victory conditions in an approved contract.

Potential differentiators: risk/reward route planning; short booth-friendly loop; bold Vietnamese visual identity; readable storm changes; optional leaderboard or spectator score. Risks: generic collect-and-dodge play, visual noise, physics complexity. Validate the hook in a graybox before content expansion.

Example engineering graph: freeze hazard/config/state contract; independently implement spawn logic, telegraph visuals and difficulty if scopes are disjoint; integrate and verify seeded determinism, restart and score fairness. All quantities and mechanics are proposed, not measured.
