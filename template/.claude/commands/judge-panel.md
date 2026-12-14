---
description: Three independent AI judges look for disqualifiers and traps in the idea, before you commit to it
argument-hint: [extra focus, optional]
---

Run this once `docs/PRD.md` and `docs/PRIZES.md` are filled in, before `docs/PLAN.md` is approved. Changing course is cheapest now.

1. **Check the input.** `docs/PRIZES.md` must hold the prize text for every targeted track, copied exactly. If a track is missing or paraphrased, stop and ask me for it.
2. **Start three `judge` subagents at the same time.** Give each one only `docs/PRD.md`, `docs/PRIZES.md`, `docs/PLAN.md` if it exists, and its lens below. Don't pass along our own reasoning or this conversation, so they judge independently.
   - **Sponsor judge:**
     - For each track, does the idea meet every hard requirement as written?
     - Which requirement are we reading too generously?
     - Is each sponsor central, or decoration?
   - **Disqualification hunter:**
     - Event rules: what may exist before the start, team size, video length, AI-use attribution, commit history.
     - Sponsor admin asks: feedback forms, README links to exact lines, a live link where a video won't do.
     - Self-payment or simulated activity shown as real; hard-coded values where a track wants live data; a required action on the wrong chain or service.
   - **Finalist judge:**
     - Is it new, or has it been built before? Name similar projects you can find.
     - Does the demo show a real consequence?
     - What would make a judge stop watching?

   Extra focus from me: $ARGUMENTS
3. **Merge the three reports.** A finding that two or more judges raise is **converged**; list it first. Put disqualifiers above everything else.
4. **Save the result.**
   - Write `docs/reviews/judge-panel-<YYYY-MM-DD>.md` with each judge's verdict, the merged findings, and the facts they checked.
   - Copy each track's traps into its "Traps and disqualifiers" line in `docs/PRIZES.md`.
5. **Propose the money items:** the 3–4 deliverables the targeted prizes depend on. They go in the "Money items" section of `docs/PLAN.md` once I agree.
6. **Stop.** Show me the converged findings and the proposed money items. Don't change the PRD or the plan until I decide.
