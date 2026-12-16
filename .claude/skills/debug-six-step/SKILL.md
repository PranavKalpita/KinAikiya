---
name: debug-six-step
description: The six-step AI debugging workflow (intake, root cause, fix candidates, human validation, regression check, post-fix note) with the 8 failure modes and 6 human-ownership triggers. Use for any bug, failing test or exception.
---
# Six-step debugging workflow

1. **Intake** — require: exact error message, full stack trace, relevant code, expected vs actual, environment (OS, runtime, where it reproduces / doesn't). If any is missing, ask. Incomplete intake is the #1 cause of bad diagnoses.
2. **Root cause** — give **3 ranked hypotheses**, most likely first, each with reasoning and the evidence that would confirm or rule it out. **Do not propose a fix yet.**
3. **Fix candidates** — for the leading hypothesis give 2 options (minimal patch; patch plus hardening against the same class of bug elsewhere) and the trade-off between them.
4. **Human validation** — STOP. The human checks the diagnosis against the real codebase and behaviour before anything is applied.
5. **Regression check** — run the full suite and inspect related modules, not just the changed file. Report real output.
6. **Post-fix note** — short bug report (symptom, root cause, fix) plus a prevention note (test added? hook? convention?).

## The 8 failure modes — recognise and recover
| Failure mode | Recognise | Recover |
|---|---|---|
| Misidentified root cause | fix applied, bug persists or moves | narrow scope, provide execution logs |
| Hallucinated fix | references methods/APIs that don't exist | cross-check against the codebase before applying |
| Overconfident diagnosis | single answer, no alternatives | demand 3 ranked hypotheses |
| Missing system context | debugs in isolation, misses cross-service dependency | provide architecture/API contracts/environment upfront |
| Circular reasoning | variations of the same wrong fix | fresh session, reframed problem statement |
| Incomplete regression | fix works, new failure elsewhere | run regression across related modules |
| Environment-blind | env-specific bug treated as code bug | state OS, runtime version, config differences |
| Context window drift | loses earlier findings in a long session | summarise and reset with a clean problem statement |

## Human takes direct ownership when ANY is true
- Two AI rounds have not resolved it · the bug spans systems the AI lacks context for · the fix involves architecture or data migration ·
  production environment with live-data risk · debugger and tester give contradictory outputs · it is security-related (AI flags, human resolves).
