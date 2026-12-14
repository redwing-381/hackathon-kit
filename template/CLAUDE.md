# <Project name>: project memory

## What this is
<One sentence.> Full spec: `docs/PRD.md` (the source of truth). Team split and timeline: `docs/TEAM_PLAN.md`.
Prize requirements we must meet: `docs/PRIZES.md`. Read the relevant PRD section before touching a module.
Technical plan: `docs/PLAN.md`. Design language: `docs/DESIGN.md` (read it before any UI work). How we measure quality: `docs/EVAL.md`. What happened so far: `docs/PROGRESS.md`, newest first.

## Stack
<!-- Delete the folders you don't use. -->
- `contracts/` <Solidity version + Foundry or Hardhat, network, EVM version>
- `backend/`   <language and framework, what it does>
- `frontend/`  <framework + wallet libraries>
- Shared interfaces: `<path>`. These are locked; change them only at a sync point with the whole team's agreement.

## Ownership (don't edit other people's files)
- A (<area / sponsor>): <folders and files>
- B (<area / sponsor>): <folders and files>
- C (<area>): <folders and files>

## Non-negotiable rules (never relax these while coding)
1. <The money or security rule that must always hold.>
2. Secrets live only in `.env` (git-ignored). Never commit or log keys, tokens or raw user identifiers.
3. Anything the browser or a user reports is untrusted until the backend or a contract checks it.
4. <Sponsor-specific rule, e.g. "<X> results are validated server-side only.">

## Sponsor facts (from docs and workshops; check these before relying on memory)
- <Sponsor>: <endpoint, network, chain id, required config, gotcha found>
- SDK and framework versions change fast. Read the current docs, or the installed package's docs in `node_modules/`, before writing code against them.

## Verified SDK patterns (only code you have seen work; copy from here, don't re-derive)
- <Sponsor / call>: <minimal working snippet or file:line>

## Error → fix log (facts learned the hard way)
| Error / symptom | Cause | Fix |
|---|---|---|
| | | |

## Decided: do not revisit
- <Decision> (why, in one line)

## Conventions
- One PR-sized change per commit; no giant commits (judges check history).
- Branches: `a/<area>`, `b/<area>`, `c/<area>`; merge to `main` at sync points.
- Nothing is "done" until its tests pass. `main` stays green.
- Build against mocks that match the locked interfaces. Remove every mock before the final deploy, and say in the README what is real and what is simulated.
- Blocked for more than 30 minutes? Say so in the team chat and take the fallback written in `docs/TEAM_PLAN.md`.
- For anything visual, screenshots at 390 × 844 and 1280 × 800 are the proof, not the code.
- If the project calls AI models: keep model ids in one config file, each with a fallback; validate every model output against a typed schema, then repair it or use a fallback, so the screen is never blank; never run code a model wrote; log the cost of every paid call.
- After each work session, run `/log`.
