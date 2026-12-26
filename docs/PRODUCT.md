# Product direction (proposed)
Goal: a polished, short, event-ready game with distinctive Vietnamese creative identity and an auditable JetBrains AI-assisted development process. The aim is a competitive Category 3 submission and a credible AI workflow story, not a guaranteed award.

Audience: booth visitors, spectators, event staff and remote judges. Design for immediate comprehension, replayability, readable score/outcome, predictable reset, and a judge-accessible demo. Include accessibility and robust offline play where appropriate.

Decision gate: the project explored Storm Salvage, an Đông Hồ-inspired presentation, and Bạch Đằng 938 as a more narrative, Absolum-like 2D action direction. The user expressed a Godot preference. The final concept is unconfirmed; `docs/DECISIONS.md` lists the known decisions. Use the concepts under `docs/concepts/` and choose one before building features.

Success is observable: new players understand and complete a short session; operator can restart safely; game remains stable through repeated sessions; presentation shows a distinctive mechanic and art style; tests and evidence demonstrate real engineering. Numeric targets require actual measurement and calibration.

## Confirmed localization requirement
English, Vietnamese, Simplified Chinese and Japanese. Language selector on title screen and in settings; persisted preference; instant switching without gameplay reset. See `docs/LOCALIZATION.md`.
