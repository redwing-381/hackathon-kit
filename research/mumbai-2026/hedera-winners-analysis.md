# Hedera winners at ETHGlobal Mumbai 2026: how they were built (from public repos)

Collected Dec 2, 2026 from the winners' public GitHub repos (read-only via gh). Winner list and prizes: see winners-hedera-ens.md.

All 9 repos are public. I read them with `gh api` only. Times are IST. The commit window was 22:02 Nov 5 to 08:59 Nov 7, and Air Agents' CLAUDE.md gives the deadline as "Saturday Nov 7, 09:00 IST". The `main` branch of every repo has no commits after Nov 7. Two repos have later commits on other branches: GPU Pool's `research` branch (Dec 2) and Bramble's `archive/hackathon` tag (Nov 9). Demo videos are mostly not linked in the repos; they were probably on the showcase, which I did not fetch. Facilitator fee-payer accounts: `0.0.9185802` is the official x402.org facilitator (GPU Pool doc) and `0.0.7162784` is Blocky402 (InkLink README).

---

## 1. CashETH (x402, 1st)
- **Idea:** AI agents borrow USDC against a buyer-signed invoice. Worker agents spend the credit on paid APIs over x402, and lenders are repaid first when the buyer pays. It is for agents that are owed money but have no cash yet.
- **Hedera features:**
  - **x402:** official x402.org facilitator. Endpoints are `apps/merchant` (`GET /research`) and the teammate's `casheth-paid-apis/src/server.js`. The client is `packages/hedera/src/x402/client.ts`, with discovery in `discover.ts`.
  - **No human approving:** the worker runs reserve → pay → commit on its own. The second signer on its 2-of-2 wallet is a policy engine (`cosignedSigner.ts`, `packages/engine/src/spendPolicy.ts`), not a person.
  - **HTS:** USDC `0.0.429274`, plus receivable NFTs (`nft.ts`).
  - **HCS:** audit topic `0.0.11338927` with SpendReserved/Committed/Rejected events (`hcs.ts`).
  - **Identity:** HCS-14 agent IDs (`hcs14.ts`, via standards-sdk) and an ERC-8004-shaped `KYARegistry.sol`.
  - **Scheduling:** HIP-1215 Schedule Service called from `CreditFacility.sol` to mark receivables overdue and then defaulted.
  - **Agent Kit:** `hedera-agent-kit` 3.8.2 (`agents/src/kit.ts`). Also Mirror Node (`mirror.ts`) and HFS.
  - **Solidity:** heavy (Foundry, 55 `.sol` files, including a modified 1inch SwapVM router).
- **Requirements:** all are met with proof. Settled payment `0.0.9185802@1793985365.210563681` (22:46 Nov 6). `docs/HEDERA.md` maps every requirement and extra point to evidence. Missing: the video link says "added with the submission", HTS custom fees are not used, and A2A is only partial.
- **Other sponsors:** 1inch Aqua.
- **Team:** 4 accounts (Harshavardhan-28 wrote 155 of the commits).
- **Timeline:** 193 commits from 16:06 Nov 6 to 07:52 Nov 7 (about 16 hours). Bursty: up to 31 commits in an hour, and 25 commits share timestamps.
- **AI evidence:**
  - No Co-Authored-By trailers.
  - `CLAUDE.md` points to `AGENTS.md`, a brief written "for AI coding agents (Claude Code, Cursor, Codex)" with testnet gotchas.
  - `.claude/agents/casheth-operator.md` sets guardrails: "never invent ids", "stop at the first refusal".
  - `.claude/commands/atlas.md` is a scripted autonomous demo agent "for a recording take".
  - `.superpowers/sdd/` and `docs/superpowers/plans` hold Superpowers task reports and plans.
  - Claude Code itself drives one full lifecycle as an x402 client through an MCP server.
- **Proof and presentation:** README with badges and mermaid diagrams, Excalidraw diagrams, `docs/EVIDENCE.md`, a `pnpm verify:evidence` mirror-node checker, a CI workflow, a `docs/FEEDBACK.md` log (empty) with an issue form, and the live site casheth.vercel.app.
- **Why it likely won (inference):** it ticks nearly every extra point, each with a HashScan link. It also has the strongest controls: spending checked in both a contract and a co-signer, plus 2-of-2 wallets.

## 2. GPU Pool (x402, 2nd; Arkiv 2nd)
- **Idea:** pool nearby Apple and NVIDIA laptops into one model-serving cluster with an OpenAI-compatible API. Agents pay per request over x402, and laptop owners are paid out each epoch.
- **Hedera features:**
  - **x402:** official x402.org facilitator. Endpoint code is `gateway/src/x402.ts` (`POST /v1/chat/completions` and `/v1/credits/topup`).
  - **No human approving:** `agent-client/src/agent.ts` pays on its own under the budget in `budget.ts`.
  - **Settlement:** mostly HBAR; USDC is accepted.
  - **HCS:** ed25519-signed ledger events on topic `0.0.11332608` (`gateway/src/hcs.ts`).
  - **Identity:** an ERC-8004 registration document plus `scripts/register-agent.ts`. On-chain registration is not shown.
  - **Solidity:** `EpochPayout.sol` handles Merkle HBAR claims.
  - No Agent Kit and no scheduled transactions.
- **Requirements:** settled payments include `0.0.9185802@1794018731.489265813` (08:02 Nov 7, an hour before the deadline). There is a YouTube video in `docs/HEDERA_QUALIFICATION_REQUIREMENTS.md`, which also marked the README payment-flow section as "pending". Extra points shown: spending controls (total budget, per-payment cap, asset allowlist, key cap), the HCS log, and the payout revenue split.
- **Other sponsors:** Arkiv (node and pool directory), World ID (login and budgeted keys), Parallax.
- **Team:** 4 accounts.
- **Timeline:** 136 commits from 06:08 Nov 6 to 08:43 Nov 7. Batch-committed: 32 commits share one timestamp (07:47).
- **AI evidence:** no trailers. `CLAUDE.md` says "SPEC wins", "No backward compatibility", "Speed and a working demo matter more than generality". `AGENTS.md` says "All agents (Claude, Codex…) follow CLAUDE.md". Commit messages mention OpenCode, but as part of the product (an OpenCode client config), not as a dev tool.
- **Proof and presentation:** README with mermaid diagrams and a tldraw board, a live app, and `arkiv/friction.md`.
- **Why it likely won (inference):** real hardware serving real inference, paid by an autonomous agent that stops at its budget, with every payment logged in signed HCS messages.

## 3. InkLink (x402, 3rd)
- **Idea:** send a document from a browser to a local print shop. A 0G-hosted AI sets up the job, and a payment agent pays the shop in USDC over x402.
- **Hedera features:**
  - **x402:** Blocky402 (`services/payment-agent/src/facilitator.ts`). The endpoint is a gate at `POST /api/v1/jobs/{jobId}/execute` (`x402-gate.ts`).
  - **Discovery:** the agent finds the endpoint through x402 Bazaar (`/discovery/resources`).
  - **No human approving:** the customer signs a budget once on the phone (Ed25519). After that, each payment goes through with no approval.
  - **HTS:** USDC.
  - **HCS:** spend log on topic `0.0.11339168`, with no admin key and the agent as sole submitter (`hcs-audit.ts`).
  - **Mirror Node:** every settlement is checked there (`settlement.ts`).
  - **Solidity:** one 0G contract, not deployed.
  - No identity standard and no Agent Kit.
- **Requirements:** met. Six or more settled payments are listed, including from a real Android phone (`0.0.7162784@1794008216.704679762`). The README has a claim → code → test → proof table and a "Check it yourself in 60 seconds" section. A physical print is openly "not demonstrated". No video in the repo.
- **Other sponsors:** 0G Private Computer, ESP32 hardware, a CROPS section.
- **Team:** 2 (Danish did backend and web; Omkar did the app and Hedera).
- **Timeline:** 121 commits from 22:02 Nov 5 to 08:36 Nov 7, steady, including overnight.
- **AI evidence:** none visible: no trailers, no config files, no disclosure.
- **Why it likely won (inference):** a real-world payment from a phone, endpoint discovery through Bazaar, an exact-price refusal check, and careful wording about what is not done.

## 4. Deski (Tokenize, 1st)
- **Idea:** an ESP32 desk robot that stakes 1 ATTN token when you start a focus session. A 0G vision model checks on you every 10 s; losing focus twice gets the stake slashed.
- **Hedera features:**
  - **Stablecoin Studio:** `@hashgraph/stablecoin-npm-sdk` 4.4.0 in `deski-backend/src/hedera/hedera.service.ts`. Operations: `cashIn` (mint), `freeze`, `unFreeze`, `wipe`. Stake = mint plus freeze; unstake or slash = unfreeze plus wipe.
  - **USDC:** the transfer is coded but commented out ("re-enable once the test account has testnet USDC").
  - SDK only.
- **Requirements:** the README's Hedera proof table says "To fill in" (no token ID and no transactions). There are no contracts of its own to verify, and no video in the repo. Extra points: freeze only.
- **Other sponsors:** 0G (speech-to-text, chat, vision, and Storage logs), ENS (name lookup).
- **Team:** 3.
- **Timeline:** 42 commits from 18:42 Nov 6 to 08:08 Nov 7, so about 13 hours. Steady.
- **AI evidence:** the README "AI usage" section says Claude Code "wrote most of the C++, compiled and flashed it, read the serial logs", and that the README was drafted with Claude Code. No trailers.
- **Why it likely won (inference):** a memorable physical demo where freeze and wipe are the product mechanic itself. The lifecycle was presumably shown in the video, since the repo has no on-chain proof.

## 5. NIVASA (Tokenize, 2nd)
- **Idea:** a gated pipeline for tokenizing commercial property. Evidence review, rights versioning and KYC'd investors come first; issuance is gated on them, the asset auto-pauses when evidence changes, and a public verification page shows the record.
- **Hedera features:**
  - **ATS:** SDK 8.0.0 with an Equity asset `0.0.11330441` (`lib/hedera/ats-adapter.ts`).
  - **ATS operations:** deploy, role grants, SSI issuer registration, `grantKyc`/`revokeKyc`, `issue`, `setDocument`, `pause`/`unpause`, and a rejected transfer from an ineligible investor.
  - **Mirror Node:** `chain-reads.ts`.
  - **HCS:** only an env var; the code uses none.
  - SDK only. No scheduled transactions or custom fees.
- **Requirements:** HashScan links for deploy, issue, document, pause and the rejected transfer (03:13 Nov 6). `docs/ats-gate.md` is a go/no-go report. The README says the video is "not recorded/attached" and the tests are "not green" (92 passed, 18 failed).
- **Other sponsors:** 0G Private Computer, Supabase.
- **Team:** solo.
- **Timeline:** 71 commits from 06:24 Nov 6 to 05:26 Nov 7, organised as milestones M1–M15, each with its own screenshot script.
- **AI evidence:** a generic "AI tools assisted" disclosure. No trailers or config files. The PRD and Architecture V4 specs were committed first, and the README cites a prior-art search from Sep 25 (inference: planning started before the event).
- **Why it likely won (inference):** it covers the most compliance extra points (KYC, pause, transfer restriction, documents) on real ATS, each with a HashScan link.

## 6. Faultline (Tokenize, 3rd)
- **Idea:** a parametric earthquake catastrophe bond (Kutch, India). Using USGS data, an oracle signs an attestation, which is logged to HCS. After a challenge window that the trustee can veto, the bond principal is written down and paid to the sponsor.
- **Hedera features:**
  - **ATS:** a v8 bond, using `deployBond`, `addIssuer`, `grantKyc`, `mint` by the pool, and `controllerRedeem`.
  - **HTS:** stablecoin fUSD with KYC.
  - **HCS:** oracle log on topic `0.0.11330395`.
  - **Solidity:** `FaultlinePool.sol` and `FaultlineTrigger.sol`, verified on Sourcify (exact_match).
  - No scheduled transactions ("a keeper script runs `execute`").
- **Requirements:** full lifecycle on testnet (34 transactions plus 2 HCS messages), listed in `docs/TESTNET-EVIDENCE.md`, along with 436 Hardhat tests. Extra points: the oracle, KYC, and pause/veto. The video "not recorded yet" as of HANDOVER.
- **Other sponsors:** none.
- **Team:** solo.
- **Timeline:** 76 commits from 23:36 Nov 5 to 01:16 Nov 7. Twenty-seven commits landed in the first hour, with messages like "port … tests" and "files from the reference repo". `HANDOVER.md` is dated Oct 25 and records spikes, the oracle, the dashboard and a security review as done Oct 25–30. `docs/TRACK.md` was saved on Oct 25. This is strong evidence that much of the work predates the event.
- **AI evidence:**
  - All 76 commits carry "Co-Authored-By: Claude Opus 5.5".
  - `CLAUDE.md` says "Read HANDOVER.md fully… production-grade code, no recycled ideas… honest about mock-tested vs testnet-verified… in Hinglish".
  - `.planning/` holds project, requirements, roadmap and codebase files.
  - HANDOVER is addressed to Claude Code.
- **Why it likely won (inference):** the most complete securities lifecycle, with verified contracts and an oracle. Preparation before the event is the likely reason it could go so deep.

## 7. SurgePass (No Solidity)
- **Idea:** a reverse proxy in front of booking sites (Tatkal tickets, concert drops). World ID allows one entry per human, a fair draw replaces first-come-first-served, and bot floods pay surge prices over x402.
- **Hedera features (SDK only, "No Solidity anywhere"):**
  - **x402:** official x402.org facilitator by default (`.env.example`), code in `gateway/src/x402.ts`. Agents pay within a budget (`AGENT_BUDGET_INR`) after a one-time human link.
  - **HCS:** one topic per drop for entries, cutoff, results and commit-reveal bids (`hcsqueue.ts`).
  - **HTS:** partner seat NFTs with KYC, freeze, wipe and supply keys (`hts.ts`).
  - **PRNG:** the draw seed (`PrngTransaction`).
  - **ScheduleCreate:** automatic deposit refunds.
  - **Mirror Node:** recomputing the draw. Also a remote MCP server.
  - No Agent Kit.
- **Requirements:** five-plus native services, all with HashScan links (14:29 Nov 6). Stray "added after the demo run" placeholders remain in the README.
- **Other sponsors:** World (`WORLD_DEBRIEF.md`).
- **Team:** solo.
- **Timeline:** 54 commits from 09:12 Nov 6 to 07:15 Nov 7, steady.
- **AI evidence:** 53 of 54 commits carry "Co-Authored-By: Claude Opus 5.5", and the README has a "Built with AI assistance" section.
- **Why it likely won (inference):** creative use of HCS plus PRNG for a draw anyone can check, more native services than any other entry, and a clear India-specific problem.

## 8. Air Agents (No Solidity; World Agent Pass 2nd)
- **Idea:** AI agents placed in space around you through AirPods head tracking: turn toward one and nod to talk. Public "shop" agents sell items, and your wallet agent pays them over x402.
- **Hedera features (SDK in Supabase Deno functions, no Solidity):**
  - **x402:** official x402.org facilitator (`_shared/x402.ts`). The endpoint is `functions/shop`; the payer is `functions/pay`.
  - **Accounts:** custodial wallets via `AccountCreateTransaction`.
  - **HTS:** USDC association and transfers.
  - **HCS:** spend log on topic `0.0.11339212`.
  - **Mirror Node:** balances.
- **Requirements:** settled `0.0.9185802@1793968211.903481982` (18:00 Nov 6). A YouTube video is linked in the README. A refused $8 over-limit order is shown.
- **Other sponsors:** World ID (OIDC), 0G (router, TEE private inference, Whisper), ElevenLabs.
- **Team:** 2.
- **Timeline:** 109 commits from 01:52 Nov 6 to 06:33 Nov 7. The Hedera work came in from about 17:00 Nov 6.
- **AI evidence:** 106 of 109 commits carry "Claude Opus 5.5". `CLAUDE.md` started as "Claude Code only. No Web3" (a spatial control surface for Claude Code sessions) and the project pivoted later. The README says "Built with Claude Code".
- **Why it likely won (inference):** a distinctive UX, and an agent that pays on its own up to a limit and needs a human above it.

## 9. Bramble (Built on Hedera Continuity; ENS ENSv2 1st)
- **Idea:** a decentralised alternative to Tailscale. Device identity and access grants live in an ENSv2 subname registry, and relay bandwidth is bought over x402.
- **Hedera features:**
  - **Before the event:** x402 via Blocky402, USDC, and a per-payment cap.
  - **New at Mumbai:** salted HCS commitments for each grant, revoke and settlement (`hedera-audit/`; PR #22 merged 11:27 Nov 6, though the README still says "in review"), and payment HTTP routed over Tor (`torFetch('pay')`).
  - SDK only.
- **Requirements:** the README separates old and new work with the `pre-mumbai` tag (`28e2a8f`, Sep 13) and a W1–W11 table. A fresh mirror-verified HCS record is marked "Open". The only HashScan link is the pre-event settlement from Sep 9.
- **Other sponsors:** ENS, Ethereum Foundation CROPS (Tor).
- **Team:** 4 humans plus about 13 named agent identities (e.g. "Hedera-Claude (agent, Jay Kerkar)", "Infra-Sol", "Atlas").
- **Timeline:** 585 commits in total: 96 at or before the baseline (Sep 5–13), one on Oct 21 ("Mumbai build brief"), and 488 during the event (up to 87 in an hour, last at 08:59).
- **AI evidence:**
  - Trailers: Paperclip ×115, Claude Opus 5.5 ×52, Claude Code ×46, Claude Sonnet 5.5 ×44.
  - `AGENTS.md`: "own git worktree", "A reviewer from the other model family approves it. Only a human merges", "Never spend real money", and label every claim Verified / Read from source / Open.
  - `.claude/skills/` (tdd, grill-me, to-spec, to-tickets…) with `openai.yaml` files, so the skills are shared with Codex.
  - `docs/ai-usage/<agent>.md` per agent.
- **Why it likely won (inference):** a clean old-versus-new split and a substantive event-time workload, even though the Hedera-specific proof of new work is thin.

---

## Cross-project findings

**Idea clusters (out of 9; a project can be in several)**
- **Agents paying per use over x402 (6):** CashETH, GPU Pool, InkLink, SurgePass, Air Agents, Bramble.
- **HCS as an evidence or audit trail (7):** everyone except Deski (0G Storage instead) and NIVASA (database instead).
- **Tokenized securities or financial products (3):** NIVASA (property equity), Faultline (catastrophe bond), and CashETH (receivables credit; built on its own contracts, not ATS).
- **Physical or hardware (4):** Deski, InkLink, Air Agents, GPU Pool.
- **World ID as a human gate (3):** SurgePass, Air Agents, GPU Pool.
- **0G alongside Hedera (4):** InkLink, Deski, NIVASA, Air Agents.

**Compared with the pre-Mumbai patterns**
- **Blocky402: no longer dominant.** Of the x402 winners, CashETH and GPU Pool used the official x402.org facilitator (fee payer `0.0.9185802`); only InkLink used Blocky402. Across all six projects using x402, four used x402.org; only InkLink and Bramble (pre-event setup) used Blocky402.
- **HCS spend logs: confirmed.** All 3 x402 winners have one.
- **Spending limits: confirmed.** All 3 have them: CashETH (contract plus co-signer, allowlist, daily caps), GPU Pool (budget, per-payment cap, asset allowlist), InkLink (device-signed budget, shop and endpoint allowlists, exact-price match). "Human approval above an amount" appears only in Air Agents. The x402 winners instead use a budget the human signs up front plus checks in code.
- **Identity:** CashETH (HCS-14 plus an ERC-8004-shaped registry) and GPU Pool (ERC-8004 document). Agent Kit was used only by CashETH; nobody used the Hedera MCP.
- **Tokenize winners:**
  - NIVASA and Faultline used ATS; Deski used Stablecoin Studio.
  - Operations: NIVASA did KYC, issue, documents, pause/unpause and transfer restriction. Faultline did bond deploy, KYC, mint and controller redemption (write-down). Deski did cash-in, freeze, unfreeze and wipe.
  - None used scheduled transactions, custom fees, or contributed back to the studios.
- **Scheduled transactions are rarer:** only CashETH (a contract that schedules its own state changes) and SurgePass (refunds).
- **SDK-only:** 6 of 9 kept their Hedera work SDK-only. Solidity appears only in CashETH, GPU Pool and Faultline.
- **New at Mumbai:** hardware, 0G pairings, Hedera PRNG for verifiable draws, x402 Bazaar discovery, Claude Code acting as the paying agent in a demo, and multi-agent AI development teams.
- **Absent:** A2A/ACP negotiation and HTS custom fees.

**How Air Agents satisfied both Hedera and World**
- In `supabase/functions/pay/index.ts`, purchases within `auto_limit_usdc` ($5) and `daily_budget_usdc` ($20) are signed and settled by the wallet agent with no human. The settled 0.50 USDC payment proves this.
- Anything over a limit returns `status: "checkpoint"` and creates an approval row. Only a fresh World ID OIDC check (Orb or Selfie, validated on the server in `functions/world`) moves it to approved, and the approval is single-use and expires.
- Its Hedera prize was the No-Solidity track, which has no "no human" rule. Even so, the autonomous path below the limit stays intact, and World's "fresh human check" covers only the exception.
- SurgePass did something similar without winning World: one human approval per drop, then autonomous x402 within a budget.

**Process and presentation**
- **Team size:** 3 solo winners (NIVASA, Faultline, SurgePass); the rest were teams of 2–4 people, plus Bramble's AI-agent fleet.
- **AI use:** 8 of 9 show AI use. Claude trailers on nearly all commits in Faultline, SurgePass and Air Agents, and many in Bramble. CLAUDE.md or AGENTS.md in 5 repos. AI disclosures in 5 READMEs. InkLink shows none.
- **Pre-event preparation:** clearly visible in Faultline (October HANDOVER, "ported" code). Probably also in NIVASA (specs first) (inference).
- **Commit patterns:**
  - **Batch commits with shared timestamps:** GPU Pool, CashETH, Bramble.
  - **Steady small commits:** SurgePass, Deski, NIVASA.
  - **Late finishes:** four repos committed after 08:00 Nov 7 (Bramble 08:59, GPU Pool 08:43, InkLink 08:36, Deski 08:08); Deski's README links were still "to fill in".
- **Proof style:**
  - **Requirement-to-evidence documents:** CashETH `docs/HEDERA.md`, GPU Pool `HEDERA_QUALIFICATION_REQUIREMENTS.md`, Faultline `TRACK.md`.
  - **HashScan links:** 7 of 9. Deski has none; Bramble has only its pre-event settlement.
  - **Explicit honesty labels:** InkLink, Faultline, NIVASA, Bramble.
  - **Live sites:** all 9.
  - **Video in repo:** only Air Agents and GPU Pool link one.
- **Feedback or debrief docs:** SurgePass `WORLD_DEBRIEF.md`, GPU Pool `arkiv/friction.md`, Bramble `docs/12_LEDGER_DX_FEEDBACK.md`, CashETH `docs/FEEDBACK.md` (empty log) plus "What we learned about Hedera", Faultline `docs/LESSONS.md`.
