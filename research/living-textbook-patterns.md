# Living Textbook: reusable code patterns, with links

**Collected on:** 2026-12-11, by reading (not running) https://github.com/Hardeepsingh980/living-textbook at commit `30d8a20`. Every link below is pinned to that commit. Line numbers come from read-only study agents, and the main ones were spot-checked. Re-check before relying on any of them.
**Licence:** Apache-2.0 (declared in the root `package.json`). Adapting code is allowed if you keep the licence and attribution and say what you changed. Our own rules still apply: no project code in this kit, and many hackathons (AI Builder Cup included) need code written after the start. So **study these on the day and write your own version**. Don't paste them into a project before hacking starts.

How the product was built, and why, is in `research/living-textbook-process.md`.

Base URL: `https://github.com/Hardeepsingh980/living-textbook/blob/30d8a20/`

## Calling AI models

| Pattern | What it does | Where |
|---|---|---|
| Model registry | Each pipeline step gets `{id, fallback, thinking}`. `<STEP>_MODEL`, `_FALLBACK` and `_THINKING` env vars change one step without a code change, which is how the eval tested models one step at a time. | `apps/server/src/config.ts` L11-21, L35-78 |
| `generateJson` wrapper | Streams the output, records time to first token, prices every call from usage metadata, retries a 429/503 once with jitter, then switches to the fallback model. A 404 or "not found" also falls back. | `apps/server/src/gemini.ts` L130-202 |
| Tolerant JSON | Strips code fences, slices from the first `{` to the last `}`, escapes raw newlines inside strings and drops trailing commas before giving up. Callers retry with more tokens when the error mentions JSON. | `apps/server/src/gemini.ts` L95-113 |
| Local auth without ADC pain | `LB_USE_GCLOUD_TOKEN=1` feeds `gcloud auth print-access-token` into one OAuth client, refreshed every 4 minutes and shared by Vertex, Firestore, GCS and BigQuery. | `apps/server/src/gemini.ts` L16-45 |
| Validate → repair → fallback | Zod validation that salvages arrays item by item, then one model retry that lists the validation issues ("Your previous output was invalid: …"), then a deterministic fallback, so the screen is never blank. | `apps/server/src/pipeline.ts` L228-246; `packages/scene/src/normalize.ts` L16-120 |
| Coercing model output | Schema helpers that accept what models really send: booleans as 1/0, loop synonyms, free text mapped onto an enum. | `packages/scene/src/schema.ts` L8-58 |
| Deterministic fact check | Recomputes the model's formulas against the source's worked answers within a tolerance. Any plain number in a label must appear among the numbers extracted from the source. Suggested fixes are kept only if they don't make the result worse. | `apps/server/src/verify.ts` L33-51, L67-119, L153-179 |
| Safe expression engine | A small tokenizer and parser with no `eval`, shared by server and client, so both compute identical numbers. | `packages/scene/src/expr.ts` |
| Spend ledger | Appends one JSONL line per paid call (never throws). `assertBudget(cap, who)` runs before a batch. | `apps/server/src/spend.ts`; `eval/ledger.mjs` L7-29 |

## Streaming and realtime

| Pattern | What it does | Where |
|---|---|---|
| SSE with ordered writes | Hono `streamSSE`. Writes are chained on one promise so events stay in order and flush before close, with a 15 s ping keep-alive. | `apps/server/src/index.ts` L149-160 |
| Partial JSON while streaming | Regex-scrapes fields from the model's partial output, so the UI updates before the JSON is complete. | `apps/server/src/pipeline.ts` L159-167 |
| Streaming a POST upload | `fetch` POST plus a hand parser of `data:` frames from `res.body.getReader()`, because EventSource can't send a body. | `apps/web/src/lib/api.ts` L30-52 |
| Gemini Live proxy | Browser ↔ WebSocket ↔ Live API, so credentials stay on the server. Tool calls are checked against an allow-list, run in the browser and confirmed back (6 s timeout). Session resumption handles, sliding-window compression, barge-in forwarded, and limits on sessions per IP, per hour, idle time and length. | `apps/server/src/live.ts` L32-121, L209-369; client `apps/web/src/audio/live.ts` |
| Single-flight dedup | An in-process promise map, plus a Firestore transaction claim across instances, so the same input is never generated twice at once. | `apps/server/src/quiz.ts` L6-10; `apps/server/src/library/lessons.ts` L1-144 |
| Background jobs | Cloud Tasks runs a job inside its own request, with claim, heartbeat and long-poll `?wait=`. **Their run endpoint has no auth check; add OIDC verification if you copy the idea.** | `apps/server/src/jobs.ts`; `apps/server/src/index.ts` L341-358 |

## Server and ops

| Pattern | What it does | Where |
|---|---|---|
| One Cloud Run service | Serves the API, the SSE stream, the WebSocket and the built web app. Pre-compressed static assets, SPA fallback, and a self-call on boot so the CPU stays on while indexes load. | `apps/server/src/index.ts` L49-74, L444-449, L476-529; root `Dockerfile` |
| Store interface | `LocalStore` (JSON files) for dev and tests, `CloudStore` (GCS + a named Firestore database) in production, picked by `STORE=`. | `apps/server/src/store.ts` L59, L175, L387, L650 |
| Daily quotas | Firestore transaction counters keyed by user id or a salted IP hash. (They fail open, which is a cost risk.) | `apps/server/src/quota.ts` |
| Event sink | BigQuery dataset and table created on first use, inserts batched every 1.5 s, failures never break the app. | `apps/server/src/bq.ts` |
| Read-only prod fallback in dev | `API_FALLBACK` reads missing resources from the live site, so local work has real data without writing to production. | `apps/server/src/index.ts` L80-104 |
| Testing around the model | Vitest with `vi.mock` of only the model wrapper; routes mounted on a fresh Hono app with fake dependencies and called with `app.request`. | `apps/server/src/decide.test.ts` L6-7; `apps/server/src/reports.test.ts` L17-20 |

## Client

| Pattern | What it does | Where |
|---|---|---|
| Simulated camera | `?sim=<motion>` swaps `getUserMedia` for a canvas `captureStream()` of a drifting fake page, so camera features run on laptops and in CI. | `apps/web/src/ar/camera.ts` L105-144 |
| Camera quality gate | Blur (Laplacian variance) and brightness hints every 700 ms, before anything is uploaded. | `apps/web/src/lib/quality.ts` |
| Phase machine | Zustand store with explicit phases (`analyzing → generating → validating → preparing → ready → live / failed`). One reducer applies server events, and a module-level AbortController cancels an older generation. | `apps/web/src/lib/store.ts` L9-120 |
| Loading and offline | No spinner for the first 600 ms, an offline-aware error boundary, and a global fetch wrapper that turns network TypeErrors into one readable sentence. | `apps/web/src/components/RouteLoading.tsx`; `apps/web/src/lib/net.ts` |
| Accessibility settings | Seeded from `prefers-reduced-motion`, `prefers-contrast` and `forced-colors`, written to `<html>` data attributes that CSS reads. | `apps/web/src/lib/a11y.ts` L22-60; `apps/web/src/a11y.css` |
| Device tiering | Small screen, coarse pointer, ≤4 cores, ≤4 GB or Save-Data → light tier, plus a frame-rate probe. | `apps/web/src/components/home/tier.ts` |
| Design prompt | A generic AI style prompt (`<role>` and `<design-system>` blocks) plus a product spec with rules for coding agents. Tokens live in one CSS file. | `UI_PROMPT.md`; `docs/UI_PROMPT.md`; `apps/web/src/index.css` L1-23 |
| Embeddable SDK | One build makes an ESM package, a script-tag bundle and an `npm install`-able tarball, served by the app. Auto-mount via `data-` attributes, plus an iframe bridge that checks both origin and source window. | `packages/sdk/scripts/build.mjs`; `packages/sdk/src/browser.ts`; `packages/sdk/src/embed.ts` L104-120 |
| Day-0 spike package | A standalone workspace package with an on-screen stats panel, URL flags, a simulated input, and a tunnel for phones. | `spikes/tracking/` |

## Evaluation

| Pattern | What it does | Where |
|---|---|---|
| Truth-file scorer | Expected values, worked answers and `mustNotClaim` strings for each input, scored deterministically. Writes a Summary / Targets / p50-p90 report per named run. | `eval/run.mjs` L48-89; `eval/truth/` |
| Visual judge | Gemini scores phone screenshots plus the output text on a 1–5 rubric, as JSON only, at temperature 0.2. `--repeat N` averages the scores, takes the most common verdict and records the spread. | `eval/judge.mjs` L33-70 |
| Round compare | A→B table on shared inputs only, with a ±0.25 "same" band. | `eval/compare.mjs` |
| Screenshot shooter | Waits for an app `assetsReady` flag, then shoots at fixed times in phone emulation. | `eval/shoot.mjs` L19-30 |
| Mobile perf guard | A pass/fail script that fails on WebGL, forbidden chunks or animation work during scroll. A tracing variant reports dropped frames per section. | `scripts/home-perf/guard.mjs`; `scripts/home-perf/trace.mjs` |

## Demo video, deck and print

| Pattern | What it does | Where |
|---|---|---|
| Sharp screen capture | CDP `Page.startScreencast` frames with timestamps, turned into constant-frame-rate H.264 through an ffmpeg concat list. | `scripts/demo-video/capture-lib.mjs` L11-54 |
| Fake microphone | Chromium's fake-audio-capture flag plays a TTS question (with leading silence) into the real voice feature. | `scripts/demo-video/take-lesson.mjs` L13-15; `scripts/demo-video/tts.mts` L31-42 |
| Voice-over per sentence | One TTS clip per sentence, skipping clips that already exist and falling back to another voice. Writes a manifest of durations, so captions line up. | `scripts/demo-video/tts.mts` L20-42 |
| Data-driven compositor | A shot list drives overlays, captions, music ducked under speech, a separate audio pass per shot, two-pass loudnorm to −16 LUFS, and SRT output. | `scripts/demo-video/compose3.mjs` L34-70, L158-259 |
| Matching webcam takes | Splits on silence, transcribes with Gemini, matches lines to the script by word overlap, and keeps the last take. | `booth/src/video/lines.mjs` L25-32 |
| HTML motion graphics | Seeks CSS animations frame by frame, takes screenshots, and encodes with ffmpeg. | `booth/src/video/motion.mjs` L138-142 |
| Deck on the organiser's template | HTML panels rendered to PNG with a spill check, placed on the PPTX with python-pptx, with clickable link rectangles, alt text and speaker notes. A matching PDF is built too. | `booth/src/deck/render.mjs` L17-31; `booth/src/deck/assemble.py` L20-114; `booth/src/deck/pdf.mjs` |
| Facts file | Every judge-facing number, with its source and the date it was measured. | `booth/src/facts.mjs` |
| Print at real size | Sheets in mm rendered by Playwright to PDF (text stays text), plus JPG and preview, with a warning when a font fails to load. | `booth/src/build.mjs` L15-47 |
