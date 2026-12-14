# <Project name>: Product Requirements Document

| | |
|---|---|
| **Event** | ETHGlobal <event name>, <dates> (<N>-hour hackathon, <in person / async online>) |
| **Submission deadline** | <day, time IST> (internal target: 1 hour earlier) |
| **Track** | From Scratch / Extend Open Source / Ship a Feature |
| **Sponsor tracks** (max 3 partners) | <Sponsor: track> · <Sponsor: track> · <Sponsor: track> |
| **Network(s)** | <chain + testnet> |
| **Companion docs** | `docs/TEAM_PLAN.md`, `docs/PRIZES.md`, `CLAUDE.md` |

## 1. Summary
<Three or four sentences: what it is, who it's for, why now.>

## 2. Problem
<Who has the problem and the evidence that it's real.>

## 3. Solution
<What the product does, in one paragraph.>

## 4. Goals and non-goals (for this hackathon)
- Goals:
- Non-goals:

## 5. End-to-end flows
<Each user flow step by step, including the failure path (denied, cancelled, expired, reverted).>

## 6. Architecture
<The components and how they talk to each other, plus which sponsor plays which role.>

## 7. Sponsor layers
### 7.1 <Sponsor A>
What we use, why it's central rather than decoration, and which qualification requirements it meets (see `docs/PRIZES.md`).
### 7.2 <Sponsor B>
### 7.3 <Sponsor C>

## 8. Interfaces
<Contract interfaces and API routes. They are copied into the code at Step 0 and then locked.>

## 9. Rules and threat model
<The non-negotiable rules (also listed in CLAUDE.md), plus what an attacker or a misbehaving user could try and how each attempt is stopped.>

## 10. Decision log
| Decision | Why | When |
|---|---|---|
| | | |

## 11. Scope
- **MVP** (must work in the demo):
- **Stretch** (in priority order):
- **Out of scope:**

## 12. Quality and speed targets (measured, not assumed)
Delete this section if there's nothing to measure. Otherwise, turn every "it should be good and fast" into a number that `docs/EVAL.md` can check.

| ID | What | Target | Hard limit |
|---|---|---|---|
| Q-1 | <e.g. key facts correct on the test set> | | |
| L-1 | <e.g. first visible progress after the user acts> | | |
| L-2 | <e.g. full result ready> | | |

## 13. Success criteria
<How you'll know it works: specific runs on inputs never seen during development, and "three live runs in a row without failure".>

## 14. Open questions for Claude to research
<!-- Say what to build and how good it must be. Leave how to build it as questions, so Claude researches current docs and measures before choosing. -->
1. Which current models, services or SDKs best meet the targets in section 12, and what does each cost?
2. What are the riskiest assumptions, and how can we test each one on day 0?
3. <Your hardest technical question.>

**What I want first:** run `/research-plan`. Research these questions in current official docs, write `docs/PLAN.md` (approach, the trade-offs you weighed, risks with fallbacks, build plan), and wait for my go-ahead before writing application code.
