# Hedera workshop at Agentic Markets: "Hedera x Claude Code: AI Skills for Hackathon Builders"

**Collected on Dec 2, 2026** from the recording: https://www.youtube.com/watch?v=4caodhdi1uc (ETHGlobal channel, unlisted, part of the Agentic Markets 2026 playlist).

- **Live:** Dec 2, 13:04–13:35 UTC (6:34–7:05 pm IST), about 30 minutes.
- **Speaker:** Jake Hall, Developer Relations at Hedera. ETHGlobal hosted it, and it was the event's first partner workshop.

**How this was collected:**
- YouTube had no captions for the video yet. The talk was read from the captions burned into the Zoom recording, one frame every 3 seconds. Commands were read from frames of the shared screen.
- Commands, flags and repo details were then checked against Hedera's own repos and docs (sources at the end).
- Zoom captions mishear some words; uncertain words are marked **[?]**.
- Audience questions are paraphrased, and attendees' names are left out.
- Anything marked **(our note)** is our inference, not something Hedera said.

---

## In one minute

**The four tools, from least to most hands-off** (Jake's own recap):
1. **Hedera Skills.** The base layer; Jake called it the place everyone should start.
2. **Hedera Docs MCP.** Lets your agent search the official docs.
3. **Scaffold HBAR.** A starter app built from templates. Jake personally recommends it, and it sets up the skills and the Docs MCP for you.
4. **Hedera Harness.** The most hands-off option: give it a spec and it builds the feature, with a second AI checking the result.

**What the Hedera judges said they expect** (Q&A, details below):
- **Testnet is the minimum.** Mainnet counts in your favour with the judges, especially for Most Profitable Agent.
- **Most Profitable Agent:**
  - Wants **real, external revenue**. Volume alone won't win.
  - Judges will look at the transactions: money moving between your own or related accounts, transaction timing, and whether the business makes sense.
  - Paper trades are allowed, but the judges expect to spot them.
- **Smartest Agent:** **novelty**. Not a reskin of something old, and not a port from another chain.
- **Multi-chain is fine,** as long as Hedera plays an important role.
- **⚠ One conflict to clear up in writing.** Jake said agents don't have to be DeFi for either track. The written Smartest DeFi Agent prize text requires at least one DeFi action. See "Q&A" below.

---

## Setup (commands checked against the sources on Dec 2, 2026)

### 1. Hedera Skills (`hedera-dev/hedera-skills`)
In Claude Code:
```text
/plugin marketplace add hedera-dev/hedera-skills
/plugin install <plugin-name>
```
For other agents (Codex, Cursor, Gemini CLI and so on), in the project folder:
```bash
npx skills add hedera-dev/hedera-skills
```

**The plugins (9 in the marketplace):**

| Plugin | What it covers |
|---|---|
| `native-services-js` | HTS (tokens: KYC/freeze/wipe/pause, airdrops, custom fees), HCS (topics, messages, mirror-node subscriptions) and **`x402-payments`** (HBAR pay-per-request, a self-hosted facilitator's verify/settle, client retries), all with the Hiero JS SDK |
| `system-contracts` | Solidity access to HTS (`0x167`) and the **Schedule Service, HSS** (`0x16b`; HIP-755/756/1215: scheduled contract calls) |
| `agent-kit-plugin` | Hedera Agent Kit: writing your own plugin and tools, hooks, **policies** (for example a max-amount policy) and migration to v4 |
| `hackathon-helper` | `hackathon-prd` (writes `HACKATHON-PRD.md` and predicts a score) and `validate-submission` (scores your repo against Hedera's judging rubric). See "The validator's rubric" below |
| `cross-chain` | Axelar GMP, LayerZero V2 (OFT), Chainlink CCIP, with Hedera addresses and wiring |
| `oracles` | Chainlink Data Feeds, Pyth, Supra on Hedera |
| `hiero-cli` | The Hiero CLI (accounts, tokens, topics, schedules, swaps, x402) |
| `hedera-harness` | Skills for **writing and reviewing harness specs** (`create-harness-spec`, `review-harness-spec`) |
| `dev-intelligence` | General workflow: session notes, tech-debt tracker, a CLAUDE.md generator, and a hook that runs a linter or type-checker after every edit |

**Jake's tips:**
- You don't need every skill. Pick the ones that match what you build.
- If you're unsure which ones you need, clone the repo and ask your agent to analyse the skills and pick the relevant ones.
- With the skills and the Docs MCP installed, the agent should behave well: the skills use the MCP to fetch accurate information. In Jake's words, there's no excuse for it to hallucinate Hedera APIs.

**(our note)**
- `dev-intelligence` overlaps with this kit's `template/` (it has its own CLAUDE.md scaffolding and commands). Use one of the two so they don't fight.
- `hackathon-prd` writes `HACKATHON-PRD.md`, while our template has `docs/PRD.md`. Keep one PRD.

### 2. Hedera Docs MCP
```bash
claude mcp add --transport http --scope user hedera-docs https://docs.hedera.com/mcp
```
```bash
claude mcp list
```
- `claude mcp list` should show `hedera-docs` connected.
- It needs no API key, wallet or login.
- Other tools: `codex mcp add hedera-docs --url https://docs.hedera.com/mcp`, and the setup page has steps for Cursor, VS Code, Gemini CLI, Claude Desktop and ChatGPT.
- **It only reads docs.** For an agent that sends Hedera transactions, Hedera points to a separate **Network MCP Server** (part of "AI Studio"). The talk didn't cover it.

**Tips from the talk:**
- **Every docs page has a Markdown version:** add `.md` to the URL. Jake said the same works for Hedera blog posts.
- **The docs index for agents:** https://docs.hedera.com/llms.txt

### 3. Scaffold HBAR (`hedera-dev/scaffold-hbar`)
```bash
npx scaffold-hbar@latest
```
The prompts in the demo, version 1.1.1:
1. Project name.
2. Starter template.
3. "Install Hedera Skills marketplace (agent guides for HTS, schedule service, Hiero JS, etc.) into this project?" Jake chose yes.
4. Network: **Testnet**. Get free testnet HBAR from the faucet at https://portal.hedera.com/faucet.
5. Package manager: Yarn or npm.

**What you get:**
- A Next.js monorepo with Hardhat or Foundry, RainbowKit/wagmi, WalletConnect, test accounts, UI components and hooks.
- The Hedera Skills and the Docs MCP, already set up. Jake also listed a "Hedera Agent [Kit] MCP" **[?]**.
- About 6 starter templates built in.

**Other templates:** `npx scaffold-hbar@latest --template owner/repo#ref` takes any GitHub repo branch as a template, which makes community templates possible.
- **Template gallery:** hedera.com/scaffold-hbar-new. It has 17 templates, filterable by use case, source and framework.
- **Earlier bounty winners:** Hedera showed a page of winning community templates from a previous Scaffold HBAR bounty.

**Hedera Finance templates** (`hedera-dev/hedera-finance-templates`, updated Dec 1). Jake said these fit some of the prizes well: DeFi plus institutional finance (bond payments, delivery-versus-payment, collateral mobility). Each one is a branch:
```bash
npx scaffold-hbar@latest --template hedera-dev/hedera-finance-templates#templates/<name>
```

| Branch | What it builds | Uses |
|---|---|---|
| `dvp-settlement` | Both legs of a trade move in one scheduled transfer, or neither does | HTS + Schedule Service, no contracts |
| `dvp-settlement-evm` | The same, settled by one contract over ATS / Stablecoin Studio holds | ATS, Stablecoin Studio, 1 contract |
| `regulated-token` | Compliance keys (KYC/freeze/wipe/pause) as 2-of-3 threshold keys | HTS, no contracts |
| `regulated-token-evm` | The same register run by a 2-of-3 officer contract | ATS, 1 contract |
| `ats-bond` | Issue a bond through the Asset Tokenization Studio, allowlist investors, distribute | ATS, HTS |
| `bond-coupons` | A bond that schedules its own next coupon (HIP-1215) and finally repays principal | Schedule Service, HTS |
| `collateral-mobility` | Pledge a tokenised T-bill without moving it; the repo contract never takes custody | ATS, Stablecoin Studio, 1 contract |
| `hcs-audit-trail` | Tamper-evident audit trail on an HCS topic; a regulator view checked against the mirror node | HCS, no contracts |

Each template app needs a funded testnet account in `packages/nextjs/.env.local` as `HEDERA_OPERATOR_ID` and `HEDERA_OPERATOR_KEY`. **Never commit that file.**

**Notes from the README:**
- **Use `npx`, not `npm create`.** With `npm create` you need `--` before any flag, or the flag is silently dropped.
- **Node version:** cloning the repo itself needs Node ≥ 22.23.4 and < 23. The CLI route didn't state a version.

**(our note)** The Agentic Markets rules allow public starter kits on From Scratch, so a template is fine. Judges score only your own work, so say in the README which parts came from the template.

### 4. Hedera Harness (`hedera-dev/hedera-harness`)
```bash
npm install -g hedera-harness
```
```bash
npx playwright install chromium
```
Then, inside your project:
```bash
harness init
```
```bash
harness run --spec specs/feature.md
```
```bash
harness report
```
- `harness init` asks four questions and writes `harness.yaml`.
- `harness wizard <name>` has an agent read the project, interview you, and draft `specs/<name>.md`.
- `harness report` shows a finished run: each attempt, the total cost, and the evidence.

**What it does:**
- Steps: DOCTOR (checks your setup, no AI) → DERIVE (reads only the spec, writes checkable items) → GENERATE (an agent writes code) → TEST (install/build/test) → EVALUATE.
- In EVALUATE, a **second agent that cannot see your code** uses the app in a real browser (Playwright) and reads chain state from the mirror node.
- Failures go back to the generator, up to `--max-attempts` (default 3).
- Each attempt is committed to a `harness/<timestamp>` branch.
- Jake: a run takes from about 30 minutes to two hours, depending on the spec.

**Spec rule:** assert only what a person using the app could check. For example, "updates roughly every 10 s without a reload" can be checked; "the hook polls every 10 s" cannot.

**Requirements:**
- Node 20+.
- A git repo with at least one commit and a clean tree.
- A `package.json` at the root.
- **Claude Code credentials:** a subscription login or `ANTHROPIC_API_KEY`.
  - From the Q&A: it works with a **Claude Max subscription** and detects the logged-in Claude Code automatically.
- Optional settings:
  - `HEDERA_NETWORK` (testnet by default).
  - `HEDERA_OPERATOR_ID` and `HEDERA_OPERATOR_KEY`. The key is scrubbed from the harness's files, and `.env` files are never committed.
- **No spending limit by default.** Pass `--max-spend <USD>` if you use an API key.
- **Models:** Sonnet by default. Change it with `--model` or `--judge-model`.

**(our note) The ETHGlobal rules to keep in mind:**
- **AI attribution:** the submission must say where and how AI was used. Projects built entirely by AI without meaningful human contribution **may lose partner-prize and finalist eligibility**. The harness is the most hands-off tool, so write down what you specified and decided versus what it generated.
- **Commit history:** large single commits can be disqualified. Merge the harness's per-attempt commits normally; don't squash them into one.

---

## Q&A: what the Hedera judges said (paraphrased, with times)

| Time | Question | Answer |
|---|---|---|
| 13:51 | Can the harness run on a Claude Max subscription? | Yes. It detects your logged-in Claude Code subscription and uses it |
| 14:21 | With these tools, the agent has no excuse to hallucinate? | Right. The skills use the Docs MCP, so Hedera details should be accurate. You don't need every skill; pick what fits |
| 16:18 | DeFi track: where should agents trade? Only on Hedera? | Multi-chain is completely fine: bridges or cross-chain messaging to protocols elsewhere are OK. Hedera must be in the mix and play an important role. He pointed to the Schedule Service as something unique to Hedera: an on-chain cron job that can, for example, trigger a CCIP message to another chain |
| 18:06 | Most Profitable: is it just whoever makes the most profit during the hack? | No. It's easy to game, and volume is easy to fake. Winners should show **external revenue**. Judges will check whether the money comes from the same or related accounts, the timing of transactions and how accounts relate, and whether the business makes technical sense (a weak business that makes lots of money suggests gaming). Mainnet is a plus because it's harder to game. An agent trading tokens of real value on a DeFi protocol is much harder to game. Top prize $4k (matches the prize page) |
| 21:51 | Testnet or mainnet? | Testnet is the minimum. Mainnet is a good signal, especially for Most Profitable, and judges will lean towards it |
| 22:33 | About scaling an "agent city" project | Not answered on stream; Jake asked for the question to be rephrased in the chat. (Our earlier prior-art notes on agent-town projects are in `agentic-markets-sponsors.md`.) |
| 23:00 | Smartest Agent: what will stand out? | **Novelty**: something new, not a reskin of long-existing functionality, and not something copied from Solana onto Hedera. Something that really needs AI and agentic reasoning. It can be a blockchain platform using AI or an AI platform using blockchain; that matters less than the idea being unique |
| 24:51 | Must agents be DeFi? Could it be an agent for another domain, or infrastructure for agents? | Jake: that's fine. It doesn't need to be DeFi for Smartest Agent or Most Profitable, but it must fit the hackathon's agent theme. **⚠ The written "Smartest DeFi Agent" text (Dec 1) requires "at least one DeFi action (trade, order, deposit, repayment, vote) on Hedera".** Ask Hedera in writing (Discord or the partner channel) before relying on the spoken answer |
| 25:48 | Can we build tools for agents (agent builders and so on) instead of an agent? | Yes, but you still need an agent in the showcase, for example one using your product |
| 26:48 | Must agents earn real revenue or deal with each other, or is a working demo enough? | "Aim to actually create real revenue." Maybe 50 or more people will enter this bounty. Software is now quick to build; what Hedera cares about is what it's used for |
| 28:21 | Mainnet agents using paper trades? | Allowed, and could win if nothing better is submitted. But judges are confident they can detect paper trades, and something visibly real in the transactions will beat it |

---

## The validator's rubric (what `hackathon-helper` scores)
Jake described `validate-submission` as checking the areas Hedera's judges look at, as a rough guide only. It scores 7 criteria from 1 to 5:

| Criterion | Weight | A 5 looks like |
|---|---|---|
| Innovation | 10% | Unseen on Hedera or any other chain. A 1 is a copy of an existing platform, even one migrated from another chain |
| Feasibility | 10% | A real problem that needs Web3, with a business model (a Lean Canvas) |
| Execution | 20% | Fully working, smooth UX, a plan for after the hackathon and for going to market |
| Integration | 15% | Hedera services used meaningfully, ecosystem partners, and a **non-obvious** use of a service. A 1 is "only queries the mirror node" |
| Validation | 15% | External users and feedback cycles, possibly revenue |
| Success | 20% | Brings new Hedera accounts, active accounts, TPS and exposure |
| Pitch | 10% | Clear problem, solution, traction and plan |

**(our note)**
- This is Hedera's general hackathon rubric, built into the skill. It is **not** the Agentic Markets track text. Where they differ, the prize-page requirements decide (see `agentic-markets-sponsors.md`).
- It agrees with what Jake said live: novelty over ports (Innovation), and real users and revenue (Validation, Success).

---

## Timing
- At the close, the host said hacking starts at noon the next day. That is noon US Eastern on Thu Dec 3, which is **10:30 pm IST**, matching the event page.
- The video description says "December 3–10". That covers judging too. **Submissions are still due Sun Dec 6, 10:30 pm IST.**
- The recording stays on YouTube to refer back to during and after the event.

---

## Sources (read Dec 2, 2026)
- **Recording:** https://www.youtube.com/watch?v=4caodhdi1uc
- **Hedera Skills:** https://github.com/hedera-dev/hedera-skills. Read the README, `.claude-plugin/marketplace.json`, and the `hackathon-helper` skills with `references/judging-criteria.md`. Last pushed Sep 3, 2026.
- **Hedera Harness:** https://github.com/hedera-dev/hedera-harness. Read the README. Last pushed Oct 28, 2026.
- **Scaffold HBAR:** https://github.com/hedera-dev/scaffold-hbar. Read the README. Last pushed Nov 16, 2026. Docs: https://docs.hedera.com/solutions/tools/scaffold-hbar/index
- **Finance templates:** https://github.com/hedera-dev/hedera-finance-templates. Read the README. Last pushed Dec 1, 2026.
- **Docs MCP setup:** https://docs.hedera.com/learn/getting-started/mcp-setup
- **Docs index for agents:** https://docs.hedera.com/llms.txt
- **Template gallery:** hedera.com/scaffold-hbar-new. Seen in the talk only, not opened.
