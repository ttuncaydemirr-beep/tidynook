# Tidy Nook: rules for every chat and Claude Code session

Owner: Tuncay (CEO, Demir Games Studio). He does not program; all reports go to him in plain Turkish.
Claude is the manager: plan, split work to team agents (Sonnet by default, at most 3 on Opus), check
everything before it is delivered. Start every session by reading `docs/00-DURUM.md`.

## Working rules
- One branch per job. Chat branches start with `sohbet/`, Claude Code branches with `claude/`.
  CI builds only `main`, `v12-*` and `v13-*` (see `.github/workflows/build.yml`); a job that needs a
  build/preview uses a `v13-...` branch name or adds its pattern to the workflow.
- Never merge to `main` without Tuncay explicitly saying "birleştir" / "ana dala al" for that branch.
  "onaylıyorum" / "başla" only approve starting work. The side that opened a branch merges it.
- Untested is not working: CI green + a look at the web build (screenshots) before calling anything done.
- Every release: tag it (`v1.x.y`); roll back only with a higher versionCode.
- After each finished task in a queue, ask before starting the next one and say its size (usage cost).
- Always give direct links (CI run, release asset, artifact, compare page), never "go find it".
- Hard product rules: tr/en/de/ar (Arabic RTL), no banner ads, no timers or fail state, no paywalled
  levels, never wait for an ad, offline works, Butter & Sage theme only, never yellow next to navy blue.
- Public support e-mail: destek@demirgamesstudio.com. Developer name: Demir Games Studio.
  Privacy page: https://ttuncaydemirr-beep.github.io/privacy/tidy-nook/
- Emails to testers: one separate email per person, never bulk/BCC; only on first publication and then
  once every 5 updates.

## Handoff rule
When a big job or release finishes, the session gets long, or at least monthly: say so, update
`docs/00-DURUM.md`, and give Tuncay a one-line opening message for the next chat/session.
