# Participant quickstart (KinAikya)

## Before Week 1
1. Install Claude Code, then run `claude --version` and `claude doctor`. Log in with your assigned account.
2. Install the .NET 10 SDK, Node LTS and Angular CLI. Verify: `dotnet --version`, `node -v`, `ng version`.
3. Clone the starter kit and open a terminal in its folder.
4. Run `claude` and ask: *"What does this project do?"*

## Daily habits
- **You are the orchestrator.** Set the goal, give context, review what comes back, correct course. Never merge what you cannot explain.
- Use plan mode (`Shift+Tab` until "plan mode on") for anything multi-file or unfamiliar.
- `/clear` between unrelated tasks. After two failed corrections: `/clear` and write a sharper prompt.
- Ask for a way to verify: "...then run the tests."
- Use the team by name: *"use the code-reviewer agent on my diff."*
- End each session by updating `docs/STATUS.md`. Start the next with `/carryover`.

## The four prompt patterns
- **Specification** — Build X. Context: ... Requirements: ... Out of scope: ... Return: ...
- **Constraint** — Refactor the above. Constraints: no new packages, signature unchanged, under 30 lines.
- **Continuation** — Good — now add tests for the boundary case, using the same framework.
- **Structured reasoning** — Give me 3 distinct options (not variations), each with trade-off and regret; do not recommend yet.

## Hard lines
Claude never deploys, pushes, edits migrations without approval, or touches secrets. Those are enforced by hooks and permissions, and by you.
