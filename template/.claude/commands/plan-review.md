---
description: A fresh AI judge reviews docs/PLAN.md and can FAIL it before any product code is written
---

Run this after `/research-plan` writes `docs/PLAN.md`, and again after any material change to the plan: a new sponsor, chain, contract interface, money item or core bet.

1. **Commit the plan first,** so the review can name the commit it covers.
2. **Start one fresh `judge` subagent.** Never reuse the agent that wrote the plan or one that reviewed an earlier version. Give it:
   - `docs/PLAN.md`, `docs/PRD.md` and `docs/PRIZES.md`;
   - `docs/TEAM_PLAN.md`, if filled in;
   - the latest `docs/reviews/judge-panel-*.md`;
   - `docs/research/`.

   Ask it to:
   - FAIL any plan that would lose a targeted prize, or that rests a prize-critical step on a fact that is wrong, unsourced or unverified;
   - re-check now, against the official source, every address, chain id, record key, SDK call and version the plan depends on;
   - confirm every hard requirement in `docs/PRIZES.md` has a demo step, and every money item is in the build plan with a fallback;
   - confirm the parts agree with each other: interfaces, shared contracts, who owns what;
   - confirm the judge panel's disqualifiers are fixed.
3. **Save the report** as `docs/reviews/plan-review-<YYYY-MM-DD-HHMM>.md`, with the verdict and the commit it reviewed.
4. **Update the status line** in `docs/PLAN.md`: "Plan review: PASS (or FAIL) at <commit>".
5. **On FAIL:** show me the must-fix list. After the fixes, commit and run `/plan-review` again; it starts a new agent.
6. **On PASS:** show me the remaining risks. A person still has to approve the plan; a PASS is not that approval.

A review covers only the commit it names. If the plan later changes in a way that touches a money item or a prize requirement, run the review again.
