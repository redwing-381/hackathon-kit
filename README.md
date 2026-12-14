# Hackathon Kit (ETHGlobal)

A reusable Claude Code setup and a set of blank planning templates. It follows the process the Surety team used to win **World: Best Use of World ID for Agents** at ETHGlobal Tokyo 2026 (see `research/surety-process.md`). It also borrows from Living Textbook, a Google Cloud AI Builder Cup 2026 finalist built by one person with Claude Code (see `research/living-textbook-process.md`): research-first planning, day-0 spikes, measured evaluation rounds, parallel agents under a written contract, and judge-facing material. From onchAIn, an Agentic Markets 2026 project (see `research/onchain-process.md`), it takes AI judges before design, a plan review that can fail, builders who never approve their own work, written limits for agents that sign transactions, and hourly live re-checks near the deadline.

It contains no project code. The research describes existing projects and sponsors; it does not propose new projects. It was built for ETHGlobal Mumbai 2026 and kept for future hackathons.

```
hackathon-kit/
├── README.md               ← you are here
├── CLAUDE.md               ← reading order and rules for Claude in this repo
├── new-project.sh          ← copies template/ into a new project folder and runs git init
├── template/               ← becomes your project repo on hackathon day
│   ├── CLAUDE.md           ← project memory Claude loads automatically
│   ├── README.md           ← judge-ready README skeleton (checklist, proof, verify-it-yourself steps, real vs simulated)
│   ├── .gitignore
│   ├── .claude/agents/     ← 7 subagents: contracts, backend, frontend, docs, prize-checker, ui-reviewer, judge
│   ├── .claude/commands/   ← /sync, /commit-small, /prize-check, /research-plan, /judge-panel, /plan-review, /spike, /eval-round, /verify-live, /log, /plain-english
│   └── docs/               ← PRD, PLAN, TEAM_PLAN, PRIZES, EVAL, DESIGN, PARALLEL_AGENTS, FEEDBACK, PROGRESS templates
├── checklists/
│   ├── BEFORE_EVENT.md     ← setup you can do now (no project code)
│   ├── SUBMISSION.md       ← final checks before you submit
│   └── DEMO_AND_FINALE.md  ← demo video, deck, in-person finale and trust checks
└── research/
    ├── mumbai-sponsors.md  ← sponsors, fit, complexity, Continuity rules, final selection
    ├── hedera-world-explained.md ← what Hedera (x402) and World (IDKit, Agent Pass) are, simply
    ├── hedera-world-2026-analysis.md ← 2026 patterns, all Hedera/World winners, sponsor intent, checked gaps
    ├── decisions-and-methods.md ← decisions, corrections, and how to collect ETHGlobal data safely
    ├── data/
    │   ├── winners-2026.md  ← all 78 Hedera/World winners: repo, idea, features, team, friction
    │   └── sponsor-intent-2026.md ← raw sponsor-intent notes with every source link
    ├── mumbai-2026/        ← Mumbai results: Hedera and ENS winners so far (structure in its README)
    ├── agentic-markets-sponsors.md ← ETHGlobal Agentic Markets (Dec 2026): rules, sponsors, prior art
    ├── agentic-markets-hedera-workshop.md ← Hedera's Dec 2 workshop: tool setup and what the judges expect
    ├── past-winners.md     ← how Hedera, 0G and ENS winners built their projects
    ├── surety-process.md   ← how the Surety team built their winning project
    ├── onchain-process.md  ← how onchAIn (Agentic Markets) was built: judge panel, review gates, model roles
    ├── living-textbook-process.md  ← how an AI Builder Cup finalist was built, solo with Claude Code
    └── living-textbook-patterns.md ← its reusable code patterns, with pinned links (study, don't paste)
```

## Moving it to the hackathon laptop

Everything here is plain files, so copy the whole `hackathon-kit/` folder in one of these ways:

- **GitHub (recommended):** it lives at `redwing-381/hackathon-kit` (public). Clone it on the other laptop with `gh repo clone redwing-381/hackathon-kit`.
- AirDrop, a USB drive or Google Drive also work.

**What does not move:** Claude's memory on this Mac and this chat history. `research/` holds what we found, so Claude on the new laptop can catch up by reading it.

## One-time setup on the new laptop

1. Install Claude Code and sign in. Also install git and the GitHub CLI (`gh auth login`).
2. Install your toolchain: Node 20+, Python 3.11+, and Foundry if you'll write contracts.
3. Copy the kit over, open Claude Code in the kit folder, and ask it: *"Read research/ and summarise where we are."*
4. Go through `checklists/BEFORE_EVENT.md`.

## When hacking starts (Step 0, first hour)

1. Create the project from the template:
   ```bash
   ./new-project.sh ~/code/my-project
   ```
   If you get "permission denied" after copying the kit over, run `bash new-project.sh ~/code/my-project` instead.
2. Open Claude Code in the new folder. `CLAUDE.md` loads automatically, and the subagents and commands in `.claude/` are picked up without extra setup.
3. Fill in, as a team:
   - `docs/PRD.md`: what you're building, why, how good it must be (targets), and the open questions for Claude.
   - `docs/PRIZES.md`: each targeted track's requirements, copied exactly from the prizes page.
   - Then, in this order:
     1. `/judge-panel`: three independent AI judges look for disqualifiers and traps, and propose the money items.
     2. `/research-plan`: Claude checks the rules, researches and measures, and writes `docs/PLAN.md`.
     3. `/plan-review`: a fresh AI judge passes or fails the plan.
     4. A person approves the plan.
   - `docs/TEAM_PLAN.md`: who owns what, the locked interfaces, sync-point times and the demo script
   - `CLAUDE.md`: stack, ownership, non-negotiable rules, sponsor gotchas, and the on-chain limits if any agent will sign transactions
   - `docs/DESIGN.md`: the design language, before anyone builds UI
4. Run `/spike` on the riskiest assumption in `docs/PLAN.md` before building around it.
5. Delete the agent files, docs and folders you won't use (`EVAL.md` and `PARALLEL_AGENTS.md` are optional).
6. Make the first commit, push, lock the interfaces, and start building.

## What each piece does

| Piece | Job |
|---|---|
| `CLAUDE.md` | Shared memory: stack, who owns which files, rules Claude must never break, sponsor gotchas, commit rules |
| `contracts-builder`, `backend-builder`, `frontend-builder` | One subagent per folder. Each reads the right PRD section first and isn't done until its tests pass |
| `docs-writer` | Writes docs only from code that exists, and keeps addresses and signatures in sync |
| `prize-checker` | Read-only judge: checks every requirement in `docs/PRIZES.md` against real evidence in the repo |
| `/sync` | At each sync point: runs tests, compares git with the plan, lists blockers and fallbacks, says what to cut |
| `/commit-small` | Splits your work into small, logical commits, because judges read the history |
| `/prize-check` | Runs `prize-checker` |
| `docs/PLAN.md` | The technical plan Claude writes after research: rules check, core bet, model or service per capability with fallbacks, risks with spikes, build plan |
| `docs/EVAL.md` | The test set, metrics with targets, a model-judge rubric, and a table of rounds and root causes |
| `docs/DESIGN.md` | The design language as a prompt: tokens, components, states, copy rules, rules for coding agents |
| `docs/PARALLEL_AGENTS.md` | The contract for several Claude agents working at once in worktrees: ownership, frozen files, spend caps, verification, report format |
| `ui-reviewer` | Read-only: screenshots every demo screen at phone and desktop sizes and checks them against `docs/DESIGN.md` |
| `/research-plan` | Checks the rules, researches the PRD's open questions, measures, writes `docs/PLAN.md`, then stops for approval |
| `/spike` | A time-boxed test of one risky assumption in `spikes/`, with numbers recorded |
| `/eval-round` | Runs the evaluation, compares with the last round, and records root causes |
| `/log` | Adds a dated entry to `docs/PROGRESS.md` with measured facts only |
| `/plain-english` | Rewrites user-facing text (screens, docs, model wording) in plain English |
| `judge` | Read-only adversarial judge. Checks an idea or plan against the pasted prize text, re-checks the facts it rests on, returns PASS or FAIL |
| `/judge-panel` | Three `judge` agents with different lenses (sponsor, disqualifications, finalist) review the idea before the plan is approved; findings two agree on come first |
| `/plan-review` | A fresh `judge` reviews `docs/PLAN.md` at a named commit and can fail it. Re-run after any material change |
| `/verify-live` | Read-only re-check of every address, transaction, name and link the README claims, plus spend against caps. Saves a report in `docs/checks/`. Near the deadline: `/loop 60m /verify-live` |

The builder agents use `model: sonnet` for speed. Change the `model:` line in any agent file if you want a different model. For a stronger review, set the `judge` agent to a different model from the one doing the building.

## Rule check

On the **From Scratch** track you must not write project code before hacking starts. ETHGlobal's FAQ does say you can learn the tools beforehand. This kit is generic tooling with blank templates, so keep it that way and write project code only after the start.

## For teammates

1. **Get the repo:** it's public, so anyone can read it: `gh repo clone redwing-381/hackathon-kit`. To **push** changes (for example Mumbai results), ask Solai to add you as a collaborator, or fork the repo and open a pull request.
   Because it's public, never commit secrets, keys, or anything private about a teammate.
2. **Catch up with Claude:** open Claude Code in the repo. `CLAUDE.md` loads automatically. Ask: *"Read the research in the order CLAUDE.md gives and summarise it."*
3. **Adding research** (for example Mumbai results in `research/mumbai-2026/`):
   - Put a "collected on" date and source links at the top of every file.
   - Follow the polite collection methods in `research/decisions-and-methods.md`.
   - Commit small, descriptive changes.
4. **Know what you're reading:** everything in `research/` is a dated snapshot, not live data. Re-check prize pages and SDK docs before you rely on them.
