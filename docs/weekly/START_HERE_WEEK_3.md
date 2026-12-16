# Week 3 — Test and Debug

**Goal:** Prove the code works, and find and fix what does not.

## What is in this bundle
Unzip this bundle **into your project root** (the folder that holds `CLAUDE.md`). Files marked *Replaces* overwrite last week's copy. If you edited one of them yourself, merge your edit by hand instead of overwriting.

| File | Status |
|---|---|
| `.claude/agents/tester.md` | New |
| `.claude/agents/debugger.md` | New |
| `.claude/skills/test-conventions` | New |
| `.claude/skills/debug-six-step` | New |
| `.claude/hooks` | New |
| `docs/weekly/START_HERE_WEEK_3.md` | New |
| `CLAUDE.md` | **Replaces** the earlier version |
| `.claude/settings.json` | **Replaces** the earlier version |

Two team members join (`tester`, `debugger`) and two **hooks** switch on. Hooks are automatic guards: one blocks edits to migrations, secrets and hard-coded keys, the other builds after edits. `settings.json` is replaced with the version that registers them. Check them with `/hooks`.

## What to do this week
1. Ask the `tester` agent for tests on your upload slice: parser edge cases (`Dr/Cr`, commas, date formats), a re-upload that must add zero rows, and the 20% savings-rate boundary.
2. Judge the tests against the quality threshold in the `test-conventions` skill. Spot-check a sample; do not trust a green bar.
3. Your trainer may introduce a fault in the code. Use the `debugger` and the six-step workflow. Give it the full error, the file, the steps to reproduce and the environment.
4. Note which failure mode you met (see the debug skill) and whether you recognised it.

**Human checkpoint lesson:** Quality threshold, the eight failure modes and the six reasons to take over yourself.

## Before next week
- [ ] Every acceptance criterion has a test
- [ ] You can name the failure mode you hit
- [ ] `docs/STATUS.md` updated

*Some files named in the brief or the skills (for example the answer key `labels.csv`) are shared in a later week. That is expected.*
