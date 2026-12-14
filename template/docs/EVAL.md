# <Project name>: Evaluation

Measure quality; don't assume it. Each scoring step runs against a local or deployed URL, so the same set can be scored before and after a change. Judges trust numbers they can check, so put the latest summary in the README.

## 1. The test set

| File | What it covers | Why it is here (easy, hard, edge case, other language) |
|---|---|---|
| | | |

- Fix the set in a list file (`eval/sets/<name>.txt`) so every round runs the same inputs.
- For each input, write a truth file with the facts the output must contain and the claims it must not make, for example `{ "values": [...], "mustNotClaim": [...] }`.
- Inputs you may not republish (copyrighted pages, private data) stay out of git. Say where they live.

## 2. What we score

| Metric | How it is measured | Target | Hard limit |
|---|---|---|---|
| Key facts correct | deterministic: compare with the truth file | | |
| No invented claims | deterministic: `mustNotClaim` strings absent | 0 | |
| Runs without errors | count of failed or empty results | | |
| Time to first result (p50 / p90) | timestamps of the streamed events | | |
| Cost per run | spend ledger | | |
| Looks right | model judge on screenshots (section 3) | | |

Check what code can check first. Use a model judge only for what code cannot check.

## 3. The model judge (for visual or subjective quality)

- **Input:** the original input, phone-size screenshots of the result taken at fixed times after an app "ready" flag, and the output's text.
- **Rubric:** 1–5 on each of <criterion 1>, <criterion 2>, <criterion 3>, then `overall`, the single most important `fix`, and a `verdict` of ship, improve or redo. Ask for JSON only, at a low temperature.
- **Repeats:** a single judgement can move by about a point, so run it 3 times, average the scores, take the most common verdict and record the spread.

## 4. Rounds

Name each run (`<date>-<what changed>`) and keep its folder: report, raw results, screenshots, judgements. Compare two rounds only on the inputs both rounds share, and treat a change smaller than the judge's spread as no change.

| Round | Date | What changed | Facts correct | Errors | p50 / p90 | Judge average | Cost |
|---|---|---|---|---|---|---|---|
| 1 | | baseline | | | | | |

## 5. Root causes found

| Round | Symptom | Root cause (file:line) | Fix | Result in the next round |
|---|---|---|---|---|
| | | | | |
