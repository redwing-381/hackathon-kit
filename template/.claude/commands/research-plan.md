---
description: Research the PRD's open questions and write docs/PLAN.md for approval
---

Read all of docs/PRD.md, plus docs/PRIZES.md and CLAUDE.md. Then:

1. **Rules.** Check the event's rules on its official pages: team size and roster lock, eligibility, what may exist before the start, required tech and deploy target, what to submit, judging weights, the deadline and its time zone. Fill in section 0 of docs/PLAN.md with a link for each rule. Mark anything you could not confirm as UNVERIFIED.
2. **Research.** Answer each open question in the PRD from current official docs. Save notes as `docs/research/<topic>-<date>.md`, with the sources and the date at the top.
3. **Measure.** Where speed or cost decides a choice (which model, which service), make a minimal call from a throwaway script in `spikes/` and record the time to first byte, the total time and the price, with the date. Don't write product code.
4. **Plan.** Fill in the rest of docs/PLAN.md: decisions to confirm, the core bet with the options you compared, a model or service for each capability with a fallback, the top risks with a day-0 spike and a fallback for each, and the build plan.
5. **Stop.** Show me the core bet, the top three risks and the questions for the team. If `/judge-panel` hasn't run yet, suggest it. Then suggest `/plan-review`; the plan isn't ready for approval until it passes. Don't write application code until I approve the plan.
