# <Project name>: Technical plan

Status: **draft** (<date>). Approved by <name> at <date, time>: ☐
Judge panel (`/judge-panel`): ☐ run on <date>, disqualifiers fixed ☐ · Plan review (`/plan-review`): ☐ PASS at commit <sha>

Claude writes this file after researching the open questions at the end of `docs/PRD.md`. Nothing gets built until someone on the team approves it. When the plan changes, update the status line and say what changed and why.
Companion docs: `docs/PRD.md` (what to build and how good it must be), `docs/PROGRESS.md` (what was built and measured).

## Money items (never cut)

The 3–4 deliverables the targeted prizes depend on. `/judge-panel` proposes them and the team agrees. Build and protect these before any stretch work; `/sync` never cuts them.

| # | Money item | Prize it decides | Fallback if it breaks | Status |
|---|---|---|---|---|
| 1 | | | | ☐ |
| 2 | | | | ☐ |
| 3 | | | | ☐ |

## 0. Rules check (verified on the official pages on <date>)

| Rule | Source link | What it means for us |
|---|---|---|
| Team size, and when the roster locks | | |
| Who can enter (age, student or professional, region) | | |
| What may exist before the start (fresh-code rule) | | |
| Required tech, platform or deploy target | | |
| What to submit (live URL, video length, repo, deck) | | |
| Judging criteria and their weights | | |
| Deadline, with its time zone | | |
| Who owns the IP; licence terms | | |

Mark anything you could not confirm as UNVERIFIED and say where to ask (Discord, support email). Re-check before you submit.

## 1. Decisions confirmed with the team (<date>)

| Topic | Decision |
|---|---|
| People and hours | |
| Cloud account, region, naming prefix for resources | |
| Budget for AI and cloud spend | |
| Which demo paths must be polished | |
| Test devices | |
| Who makes the deck and the video, and when | |

## 2. What the user experiences, with a time budget

<!-- A timeline from the user's first action to the finished result, with the seconds at each step, for example:
t=0     user taps the button
t≈1.5   first visible progress
t≈5     first useful result on screen
t≈15    full result, checks finished -->

## 3. The core bet

<!-- The one design choice the rest depends on. Compare two or three options honestly. -->

| Option | Pros | Cons |
|---|---|---|
| A. | | |
| B. | | |

**Decision:** <option>, because <reason>. **We would switch if:** <what would change our mind>.

## 4. Architecture and data flow

<!-- Components, what runs where, how progress reaches the user (streaming events or polling), where state lives, what is cached so the same input is never paid for twice. -->

## 5. Model or service for each capability (measured, not assumed)

| Capability | Primary | Fallback | Price | Measured here (first byte, total time, date) |
|---|---|---|---|---|
| | | | | |

Keep model and service names in one config file, each with its fallback. Then a deprecation or a quota error while judges are testing is a one-line change.

## 6. How we know it works

<!-- The checks that run on every result (schema validation, a deterministic recompute, a source-faithfulness check), what the user sees when a check fails, and the evaluation set and scoring in docs/EVAL.md. -->

## 7. Top risks and day-0 spikes

Spike the riskiest assumption first, with a time limit, and write the fallback down before you start.

| # | Risk | Spike (time-boxed) | Fallback |
|---|---|---|---|
| 1 | | | |
| 2 | | | |

## 8. Build plan

| Day or block | Deliverable at the end |
|---|---|
| 0 | Plan approved, rules checked, spikes run, repo and cloud resources created |
| | |
| Last | Buffer, submission an hour early |

## 9. Needed from the team

- [ ]
