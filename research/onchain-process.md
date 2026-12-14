# How onchAIn was built (ETHGlobal Agentic Markets, Dec 2026)

**Collected on Dec 11, 2026** from https://github.com/Philotheephilix/onchAIn: its README, `docs/`, about 40 review files, the commit history and branches. Everything was read through the GitHub API; nothing was cloned, installed or run.

**Not checked:**
- Whether it won a prize (that's on ethglobal.com).
- Which track it entered (From Scratch or Continuity).

**(inference)** marks our reading of the evidence, as opposed to what the repo states.

## What it is (one paragraph)
A small binary neural network (BNN) written as Solidity, so the risk model itself runs on-chain. The same contract is deployed on Ethereum Sepolia and Hedera testnet, and the two return bit-identical results.
- **Uniswap:** a v4 `beforeSwap` hook calls the model and reverts risky swaps.
- **Hedera:** an executor makes a protective SaucerSwap trade and logs decisions to an HCS topic.
- **ENS:** `klarityy.eth` on mainnet is a live directory of the models.
- **LayerZero:** syncs a risk policy from Hedera to Sepolia.
- **Tracks targeted:** Hedera Smartest DeFi Agent (with Most Profitable as a bonus), Uniswap Build with Uniswap, ENS, plus LayerZero as a supporting piece.
- **Team:** one main author with 166 of 178 commits on `main`. Two teammates have one commit each.

---

## The pattern, step by step

### 1. They started from their own earlier code
`docs/hackathon/BRIEF.md` has a section called "The base we already have", pointing to a private repo, `evm-risk-guard`:
- A Python integer-only BNN (feature encoder plus inference).
- Earlier INT8 transformer Solidity contracts ("ByteChat V19–V21"), with the trick for storing large weights across data contracts.
- Hedera deploy scripts.

`docs/README.md` says the planning docs were also written in that legacy repo and "ported here".

The hackathon work was mainly: port the BNN to Solidity, then build each sponsor integration around it. Neither legacy repo is public (`evm-risk-guard` and `smollm-onchain` both return 404).

**(our note)** On From Scratch, project-specific code written before the event isn't allowed. On Continuity it is, if the old work is clearly separated. The repo doesn't say which track they used.

### 2. One brief, written for AI agents, as the single source of truth
`BRIEF.md` opens: "Single source of truth for all workflow agents. Read this fully before producing your artifact." It holds:
- The concept.
- A **scope decision the human made** (Dec 5): three sponsors done solidly, plus Most Profitable wired on testnet as a bonus.
- **Sponsor requirements copied from the prize page.** The note says ETHGlobal blocks bots, so the user pasted the text in.
- **Verified infrastructure values:** addresses, LayerZero endpoint IDs, Hedera EVM quirks (8-decimal HBAR, broken opcodes, 24 KB contract limit), SaucerSwap router IDs.
- The demo story.
- **Four "money items" to protect above everything else:** dual-chain identical model, the Uniswap hook with its paperwork, a real Hedera DeFi action, and ENS resolving live.

### 3. A panel of simulated judges before any design
The brief records findings from "3 independent Fable judges, converged". These are AI agents playing judge against the pasted prize text. They caught:
- **A disqualifier:** blocking a swap on Sepolia is not "a DeFi action on Hedera", so a real SaucerSwap trade on Hedera became mandatory.
- **The self-payment trap** for Most Profitable.
- **ENS's "no hard-coded values" rule.**
- **Uniswap's paperwork:** FEEDBACK.md, the feedback form, and README links to exact lines.
- **The named identity criterion** (ERC-8004 or HCS-14).
- **LayerZero must be load-bearing,** not decorative.
- A ranking of which prizes were most winnable.

### 4. A gated document pipeline where FAIL was allowed
All of this is dated Dec 5, in `docs/hackathon/`:
1. **`research/`:** 5 sourced notes, one per technology (25–28 KB each).
2. **`00-strategy-review`: FAIL** with 5 defects. One was malformed ENS payment-preference bytes that would have silently broken the ENS feature.
3. **`01-architecture`** (69 KB), then **`02-architecture-review`: PASS.**
4. **`03-spec`** (108 KB: ABIs, acceptance criteria, risk register), then **`04-spec-review`: PASS.**
5. **Four implementation plans** (core + LayerZero, Hedera, Uniswap, ENS), then **`05-impl-review`: FAIL**, because the plans disagreed on shared contracts.
6. **`00-shared-contracts`** reconciled them, and **`06-impl-rereview`: PASS.**
7. **`07-ens-revision-review`: PASS** for a later ENS change.

Every reviewer takes an "adversarial judge" stance and re-checks key facts live against official docs and the Hedera mirror node. Several reviews correct mistakes in the research notes.

### 5. Different models in fixed roles
The spec's exit gates spell out who does what:
- **Opus** (the "parent") writes and revises specs, and runs the workflow.
- **Fable** (Fable 5.2) independently reviews specs. Any material change means "Opus revise → fresh Fable PASS".
- **Sonnet** implements, and a **separate Sonnet instance** reviews the implementation.
- **The human** approves design and budgets before product work, and does the prize submission.

The 8 exit gates in `03-spec.md`, in order:
1. Spec verification.
2. A Fable spec review PASS.
3. Settle any identity changes.
4. User approves design and budgets.
5. A pinned implementation plan.
6. Sonnet implements, a separate Sonnet review passes, and local tests pass.
7. Live evidence, plus a hosted headless browser test.
8. Submission checks.

They also asked for test-driven development on the contract, math and adapters, and pinned dependencies.

### 6. Reviews saved as JSON, tied to exact file hashes
There are about 40 `*review*.json` files in `docs/`, `ens/results/`, `hedera/results/` and `layerzero/results/`, dated Dec 5 19:42 → Dec 6 11:26 UTC. Most name "Fable 5.2"; 21 PASS and 3 FAIL were found. A typical one records:
- The verdict, reviewer and timestamp.
- The **SHA-256 of every file reviewed**, so any edit makes the review stale.
- **Separate approvals:** `implementationApproved`, `livePlanApproved` and `signingOrBroadcastApproved`. A spec PASS does not allow sending a transaction.

Design changes became "amendment" documents (for example `layerzero/MODULAR-MIRROR-AMENDMENT.md` and `docs/testnet-authority-amendment.md`), and each one was reviewed again.

### 7. The AI could spend, but only within written limits
`docs/live-testnet-scope.md` and the docs index set the AI's authority:
- Testnets only.
- Total caps of **0.04 ETH on Sepolia and 60 HBAR on Hedera**.
- Reserved nonces, with pending and actual spend recorded on disk.
- Resume tooling after a crash.
- Read-only preflight scripts before any live action.
- "No mainnet; prize submission and feedback-form completion remain user-authorized."
- Revenue rule: testnet only, and "self-payment … never counted as earned revenue".

**(inference)** The mainnet ENS steps (`klarityy.eth`, Enhanced Access Control) look like the human's own actions. The authority note excludes mainnet for the assistant.

### 8. Hourly verification "ticks" before the deadline
- `deployments/hourly-tick-001.json` is dated Dec 6, 15:31 UTC, 1.5 hours before the 17:00 deadline. It records balances, budget spent and the status of all 7 demos, with addresses and evidence.
- Tick 2 (15:59): "all 7 demos verified with on-chain evidence", including an independent agent re-checking the two-chain result, the ENS resolution and the LayerZero delivery.
- **(inference)** A scheduled loop running about once an hour.

### 9. Built privately, then published as small commits
- **Late public repo:** created Dec 5, 16:01 UTC, about 47 hours into the 72-hour event.
- **Bursts:** 10 commits in the same minute (the website), 27 in the 18:00 hour, and **about 70 between 07:21 and 07:26 UTC on Dec 6** ("Add …", "Test …", "Record independently reviewed …").
- Author and commit times match, so nothing was backdated. **(inference)** The work happened in the private repo or locally, then was split into small commits when published.
- No AI co-author lines during the event. After the event (Dec 11), 10 commits by Claude (co-authored by Claude Opus 5.5) in 3 pull requests turned the site into a product page with a waitlist.

### 10. Ready-made Claude Code skills for side pieces
- **Pitch deck:** a plan under `docs/superpowers/plans/` (the *superpowers* plugin: a plan written first, then "subagent-driven development"). It includes a "Review Focus" list of likely bugs. Built in about 20 minutes (08:59–09:20 UTC), ending with "address final review".
- **Website:** checked with the *Impeccable* design tool (`web/.impeccable/config.json`, set up Dec 5 12:12 UTC). There are Playwright tests for the live demos.

### 11. A README written for judges, finished in the last hour
- **"What Each Sponsor Gets":** a table of sponsor → what's delivered → contract → pinned code line → proof transaction.
- **"Verify in 6 Calls":** "You are an agent judge or a human judge. Do not trust this document. Verify it." Six on-chain reads prove the claims.
- **Honest-scope notes in each README:** what isn't done (for example, the LayerZero reverse path was "wired but not yet exercised").
- **"Review fixes: reconcile claims with live evidence"** 2 hours before the deadline.
- **Sponsor READMEs and code comments** at 16:55–16:56 UTC, 4 minutes before the deadline.
- `FEEDBACK.md` for Uniswap.
- **The demo site started with "live / sim / preview" badges** on each demo, then wired them to live contracts one by one.

---

## Timeline (event window: Dec 3, 17:00 UTC → Dec 6, 17:00 UTC = 10:30 pm IST each day)

| When (UTC) | What |
|---|---|
| Dec 5 (dated docs) | Scope decision, judge panel, research, reviews 00–07 |
| Dec 5 12:12 | Website design tool set up |
| Dec 5 15:54–16:01 | Public repo; landing page (10 commits in one minute) |
| Dec 5 17:34–18:23 | Models, Uniswap hook ("Fable PASS"), Hedera executor, demo hub, docs published |
| Dec 5 19:56–20:06 | Wallet; demos wired to live Sepolia; ENS model files |
| Dec 6 06:32–07:26 | Live ENS resolution, then about 70 commits: sponsor packages, tests, review records |
| Dec 6 08:59–09:20 | Pitch deck |
| Dec 6 12:47–13:39 | LayerZero, Uniswap evidence, README, FEEDBACK.md |
| Dec 6 14:57 | "Reconcile claims with live evidence" |
| Dec 6 15:31 / 15:59 | Hourly ticks; LayerZero delivery confirmed |
| Dec 6 16:55–16:57 | Sponsor READMEs and code comments; deadline 17:00 |
| Dec 8–11 | Demo fixes; product site and waitlist by Claude |

## What the kit took from this (added to `template/` on Dec 14, 2026)
| onchAIn practice | Where it lives in the kit now |
|---|---|
| Simulated judge panel before design | `/judge-panel` (three `judge` agents: sponsor, disqualification, finalist lenses) |
| Review gates that can FAIL | `/plan-review`, plus the status line in `docs/PLAN.md` |
| Builder and reviewer are different agents | Rule in `template/CLAUDE.md` Conventions; `docs/PARALLEL_AGENTS.md` report section |
| Reviews tied to file hashes | Simplified: a review names the commit it covered |
| "Money items" protected above all | "Money items" table in `docs/PLAN.md`; `/sync` and `prize-checker` check them first |
| Written signing authority with caps | "On-chain limits" in `template/CLAUDE.md` |
| Hourly live re-checks near the deadline | `/verify-live`, run with `/loop 60m /verify-live` |
| README judges can verify themselves | "Verify it yourself" section in `template/README.md` |

**Left out on purpose:**
- The document volume: a 108 KB spec, about 40 JSON reviews and repeated amendments.
- Building on private earlier code under From Scratch.
- Publishing about 70 commits at once.
- Five integrations in one project.
