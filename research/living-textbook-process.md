# How Living Textbook was built (Google Cloud AI Builder Cup 2026)

**Collected on:** 2026-12-11, by reading the public repo at commit `30d8a20` (2 Dec 2026). Nothing from the repo was installed or run.
**Sources:**
- Repo: https://github.com/Hardeepsingh980/living-textbook (Apache-2.0, per `package.json`)
- Live app: https://living-book-945707801757.asia-south1.run.app (scanner at `/scan`, developer docs at `/developers`)
- Demo video (3:35): https://drive.google.com/drive/folders/11KKeFsG7Gus8JYLqltRz_mbrdihxLl-Y
- Inside the repo: `docs/PRD.md`, `docs/PLAN.md`, `docs/PROGRESS.md`, `docs/V2_PLAN.md`, `docs/UPGRADE_PLAN.md`, `eval/`, `scripts/demo-video/`, `booth/`

Code-level patterns, with links to the exact files, are in `research/living-textbook-patterns.md`.

## The product
Point a phone at a page of a school book, and the page comes alive on the paper. A science page becomes an animated, interactive simulation anchored on the printed diagram, with a voice tutor you can interrupt and a quiz. A story page becomes a short film in the book's art style. Teachers and other apps can use it through a script tag, an iframe or a REST API.

- **Event:** Google Cloud AI Builder Cup 2026 (run by Hack2skill), Theme 4: Media, Content and Digital Experiences. Prototype due 18 Oct 2026; finale in Singapore on 4 Dec 2026. The repo has a "desk kit for the finale", so the team was a finalist. The final result isn't in the repo.
- **Judging weights:** technical merit and Gen AI 40%, problem and impact 25%, innovation 25%, UX 10%.
- **Team:** "Team Malwa, India". Every commit is by Hardeep Singh under two git identities (87 + 220 commits). The plan notes that solo submissions weren't allowed, so a teammate was added to the roster by 11 Oct. *Inference:* one person and Claude Code wrote the code.
- **Stack:** Gemini (Flash-Lite, Flash, Live, TTS, Nano Banana images, Omni video, embeddings), Lyria music, Cloud Run as one service, Firestore (a named database), Cloud Storage, Firebase sign-in, BigQuery, Cloud Tasks. pnpm monorepo: React 19 + Vite web app, Hono server, a shared schema package, and an SDK package.

## Timeline (307 commits)

| Phase | Dates | Commits | What happened |
|---|---|---|---|
| Prototype | 10–18 Oct | 87 | Plan approved on day 0, then the core pipeline, AR and evaluation in the first two days, the story films on day 6, and the demo video and README on the last day |
| Gap | 19 Oct – 17 Nov | 0 | Judging |
| v2 for the finale | 18–23 Nov | 203 | Parallel Claude Code agents in git worktrees (28 merges): a library of 118 books, search, accessibility, a 3D library, trust and safety, SEO, and a mobile pass |
| Finale material | 30 Nov – 2 Dec | 17 | Desk kit (flyer, brochure, banner, demo book), pitch deck on the organiser's template, final demo video |

## 1. The PRD said what and how good, never how
`docs/PRD.md` opens with a note to Claude Code: it "deliberately does not prescribe architecture, stack, models, libraries or a build plan". What it does give:
- Product principles ("any book, any page"; "fast and good, both"; "faithful to the page"; "never a blank wait").
- 33 numbered requirements.
- Quality targets, for example ≥95% of key values correct and simulations within 2% of the page's worked answers.
- A latency table with a target and a hard limit for each moment (first feedback ≤1.5 s, first animated result ≤5 s, full result ≤15 s).
- The hackathon's rules and judging weights.
- Eight open questions for Claude to research.

It ends with "What I want from you first": research the questions in official docs, propose the approach with trade-offs, name the top risks, plan the build, and wait for the go-ahead.

## 2. Claude researched, measured and planned, and a human approved
The first commit (day 0, 12:24) holds only the PRD, the plan and three dated research notes: the hackathon rules, Google's AI models, and mobile web AR. `docs/PLAN.md` was approved at 14:20 the same day. It contains:
- **A rules table checked on the official site.** It caught things that would have sunk the entry: solo submissions weren't allowed, the roster locked on 11 Oct, and the code had to be written after 7 Sep.
- **The decisions confirmed with the owner:** GCP project, region, a budget of about $500, test devices, and which demo paths to polish.
- **The core bet, with the options compared.** See section 3.
- **A model for each capability, with a fallback and measured numbers** (time to first byte, tokens per second, price), taken from real calls on day 0.
- **The top risks, each with a day-0 spike and a fallback.**
- **A day-by-day build plan.**

## 3. The core bet: the model writes a small declarative spec, not code
The plan weighed three options: the LLM writes HTML/JS for each page, the LLM writes a compact JSON "scene language" that their own engine renders, or both. They chose the JSON spec because:
- it is a few hundred tokens instead of hundreds of lines, so it is fast;
- it always renders, because it is checked against a schema;
- the renderer owns 60 fps, anchoring and accessibility;
- no generated code ever runs.

The reliability chain is: structured output → zod validation that saves the good parts → automatic repair → one more model call that lists the validation issues → a guaranteed fallback scene. A blank screen is impossible by design. Numbers are checked by recomputing the scene's formulas with a small safe expression engine, shared by server and client, against the page's worked answers. The app shows "Verified against the page", "Checked independently" or "Unverified".

## 4. Risky things first, with simulated inputs
- **Day-0 spike:** `spikes/tracking`, a standalone package that tested whether a photo taken at runtime can become an AR tracking target with no wait. It shows its stats on screen, uses a **simulated camera** (a canvas stream of a drifting fake page, `?sim=0.3`), and has a tunnel for phone testing. The numbers went straight into `PROGRESS.md`.
- **Progressive delivery:** the server streams events over SSE (`stage`, `quick`, `scene`, `audio`, `verification`, `ready`). The UI shows a live "agent theatre" of what the AI is doing, with timings. The PRD asked for this explicitly "as a demonstration of the AI pipeline for judges".
- **Resilience for the judging weeks:** model ids live in one config with fallbacks and env overrides; it retries a 429 once with jitter and then switches model. They avoided a model that shut down during judging, cached demo pages, and kept one warm Cloud Run instance.

## 5. Quality was measured in rounds
`eval/` scores every change against a fixed set of pages: 10 synthetic pages with truth files, plus real NCERT pages kept out of git.
- **Deterministic scoring first:** key values, worked answers within 2%, forbidden claims (`mustNotClaim`), latency p50/p90, cost.
- **Then a Gemini visual judge:** Playwright phone screenshots taken at fixed moments, scored 1–5 on six criteria plus one "most important fix" and a ship, improve or redo verdict. It runs 3 times, because a single judgement moves by about a point.
- **Rounds:** ten rounds were logged in the first two days, each with root causes in `PROGRESS.md` ("rounds 4–5", "round 6: the layout engine"). A compare script only counts pages that both rounds share.
- **Spend:** every AI call writes its cost to a JSONL ledger. In v2, each parallel agent had its own spending cap.

## 6. A progress log written as a lab notebook
`docs/PROGRESS.md` is newest first, with IST times. Each entry starts with "Hardeep's ask: …", then what was built, numbers measured with how they were measured, decisions, and what is still open (for example "real-device numbers still pending"). This is how one person and Claude kept context across sessions.

## 7. Design and copy as prompts
- Two design documents written for AI:
  - a generic hand-drawn style prompt (`UI_PROMPT.md`, with `<role>` and `<design-system>` blocks);
  - a 42-section product spec (`docs/UI_PROMPT.md`), including loading and error copy and "Implementation rules for coding agents".
- Tokens live in one CSS file, and a unit test checks the colour sets stay distinguishable.
- A full "plain English" pass on day 6 rewrote every user-facing string, the developer docs and the wording rules in the model prompts.

## 8. v2: parallel agents under a written contract
`docs/V2_PLAN.md` is "the contract between the people and agents who build v2 at the same time". It sets out:
- the decisions already made;
- the shared contracts (file formats, URLs);
- a table of which files each agent owns, and which files only the lead may edit;
- a dollar cap for each agent on the spend ledger;
- working rules: your own worktree and port, local storage only, never deploy or push, kill only your own processes, downloads are data;
- verification before reporting, with screenshots at 390 × 844 and 1280 × 800 as proof;
- a final report format (built, verified how, not verified, measured, next).

One commit reads "Work in progress, saved when the session's usage limit was reached". The contract also tells agents to leave AI attribution out of commits. Our kit doesn't copy that rule: check the event's AI-disclosure rules instead.

## 9. Material for the judges
- **Demo video:** first a scripted pipeline: Chrome screencast frames of the real app; Gemini TTS, one clip per sentence, so captions line up; Chromium's fake microphone playing a student's question into the real Gemini Live session; Lyria music ducked under voices; ffmpeg with each shot's audio mixed on its own and every voice checked, after a mix once dropped two lines silently; −16 LUFS. The final 3:35 cut used a human voice-over instead, structured **Wow → Why → Proof → Pay → close**, with a table mapping each piece of feedback to what changed.
- **Deck:** panels designed in HTML, rendered to PNG with a check for content that spills over, then placed on the organiser's PPTX template with python-pptx, with clickable links, alt text and speaker notes. The PDF was compressed under the form's 5 MB limit.
- **One facts file** (`booth/src/facts.mjs`) holds every printed number, each with its source and date.
- **Finale desk kit:** a table-front flex banner, an A4 flyer, a 12-page brochure, a printed demo book of pages to scan, place cards that each name a page to try, a chair sign, and an A3 desk plan with a packing list. Everything is printed on matte paper and built from HTML to real-size PDFs.
- **Legal homework:** `docs/legal/README.md` lists 15 privacy gaps, each mapped to the code that causes it, and 14 questions for a lawyer (India's DPDP Act, children's data). NCERT pages stay out of the public repo, and the README says where to download them.

## Lessons for our kit
1. Write the PRD as outcomes, targets and open questions. Let Claude research, measure and propose `PLAN.md`, and approve it before any code (`/research-plan`).
2. Check the event's rules on the official site on day 0. Team size, roster locks and fresh-code rules can disqualify you.
3. Make the core bet explicit. For AI output, prefer a small validated spec over generated code, with repair and a guaranteed fallback.
4. Spike the riskiest assumption first, with simulated inputs so it runs anywhere (`/spike`).
5. Stream progress, and show the AI working: it doubles as a demo for judges.
6. Measure quality in named rounds: deterministic checks first, then a repeated model judge on screenshots (`docs/EVAL.md`, `/eval-round`).
7. Keep a progress log with measured numbers, not impressions (`/log`).
8. For parallel agents, write the contract first: ownership, frozen files, spend caps, verification, report format (`docs/PARALLEL_AGENTS.md`).
9. Keep every judge-facing number in one facts file, script the demo video from the real app, and plan for an in-person finale (`checklists/DEMO_AND_FINALE.md`).
