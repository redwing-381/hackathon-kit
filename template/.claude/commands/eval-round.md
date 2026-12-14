---
description: Run an evaluation round and compare it with the last one
argument-hint: <short name for what changed>
---

1. Read docs/EVAL.md. Run the evaluation on the fixed test set against the server it names (local unless I say otherwise). Name the run `<date>-$ARGUMENTS`.
2. If there is no harness yet, say so and propose the smallest one that fits EVAL.md. Don't build it without my go-ahead.
3. Compare with the previous round on the inputs both rounds share. A difference smaller than the judge's spread counts as no change.
4. Add this round's row to section 4 of EVAL.md. For each regression or low score, find the cause in the code (file:line) and add it to section 5 with a proposed fix. Don't apply fixes here.
5. Report the summary table, the three biggest problems, and the proposed fixes in priority order.
