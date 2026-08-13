# Contributing

This repository exists to reduce untracked guessing before implementation. Contributions should make decisions more explicit, improve evidence handling, or expose a real alignment failure.

## Contribution Rules

- Keep `discussant/SKILL.md` concise and imperative. Put reusable long-form material under `discussant/references/`.
- Do not turn directness into user-directed abuse, pressure tactics, or manufactured urgency.
- Do not add automatic writes, commits, deployments, tracker updates, telemetry, conversation-log uploads, hooks, or tool registration without an explicit, reviewable reason.
- Do not make a model claim certainty where the source is absent. Add a ledger marker or a verification step instead.
- Add or update an adversarial prompt when changing behavior around ambiguity, scope changes, approval, or risk acceptance.

## Before Opening a Pull Request

Run:

```powershell
.\tests\validate.ps1
```

Explain the user prompt that motivated the change and which failure mode it prevents.
