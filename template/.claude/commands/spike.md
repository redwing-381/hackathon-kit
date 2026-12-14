---
description: Run a time-boxed spike on one risky assumption
argument-hint: <the risk to test>
---

Spike: $ARGUMENTS

1. Write down the assumption, the result that would confirm it or kill it, and the time box (60 minutes unless I say otherwise). Read its fallback in docs/PLAN.md, section 7.
2. Build the smallest thing that tests it, in `spikes/<short-name>/`, with a README that says how to run it and what it measures. Prefer a simulated input (a fake camera stream, a recorded file, a test account) so it runs without hardware, and say what still needs a real device.
3. Show timings and errors on screen or in the console, so a teammate testing on a phone can read them off.
4. Measure time, cost and success rate. Don't estimate them.
5. Add an entry to docs/PROGRESS.md (what was tested, the numbers, and the decision: go, take the fallback, or test on a real device) and update the risk table in docs/PLAN.md.

Stop at the time box and report, even if you didn't finish.
