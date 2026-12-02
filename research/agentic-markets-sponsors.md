# ETHGlobal Agentic Markets: event and sponsor research

Read from https://ethglobal.com/events/agenticmarkets, `/prizes`, `/info/start` and `/info/details` on Dec 1, 2026. Prize pages change, so re-check before relying on this. Times below are IST (the site's Asia/Calcutta view).

## Event basics
- **Async, online.** Build from anywhere. Teams of 1–5. Each person applies and stakes individually.
- **Apply by Wed Dec 2, 10:30 pm IST.**
- **Stake ETH** from the Hacker Dashboard to confirm your spot. Returned within ~4 weeks if you submit a project. The amount is shown on the dashboard. If you can't stake, email hello@ethglobal.com.
- **Hacking:** Thu Dec 3, 10:30 pm IST → **Sun Dec 6, 10:30 pm IST** (12:00 pm EST). That is **72 hours**, not 36. Late submissions are not accepted.
- **Three paths**, picked at application:
  - **From Scratch (Classic):** empty repo. Public libraries and starter kits are fine; pre-existing project-specific code, designs or assets are not.
  - **Extend Open Source** and **Ship a Feature** (the Continuity Track): bring a repo, but judges only score the new work, and pre-existing work must be clearly documented.
- **At most 3 partner prizes** per project. Several tracks from one partner count as one.

## Schedule (IST)
| When | What |
|---|---|
| Wed Dec 2, 10:30 pm | Deadline to apply |
| Thu Dec 3, 8:30 pm (1.5 h) | Idea brainstorming and team formation |
| Thu Dec 3, 10:30 pm (1 h) | Opening ceremony; hacking begins |
| Fri Dec 4, 12:00 am (1.5 h) | Second brainstorming and team formation session |
| Fri Dec 4, 11:30 pm (2 h) | Project feedback session |
| Sun Dec 6, 10:30 pm | **Submissions due** |
| Mon Dec 7, Thu Dec 10 | Listed as "Week 2" and "Post-Event"; items not shown on the public page (likely judging and results) |

## Rules that differ from Mumbai or matter for the kit
- **Demo video: 2–4 minutes, at least 720p.** Uploads outside that are rejected. No sped-up video, no phone recording, no AI voiceover, no music-plus-captions instead of talking. Hedera's tracks say ≤5 min, so 2–4 min satisfies both.
- **AI tools are allowed, with attribution.** The submission must say where and how AI was used (which code, files or assets). Projects built entirely by AI without meaningful human contribution may lose partner-prize and finalist eligibility.
- **Spec-driven workflows** must include all spec files, prompts and planning artifacts in the repo. The template already commits `CLAUDE.md`, `.claude/` and `docs/`, so keep them.
- **Version control:** large single commits or missing history may be disqualified. `/commit-small` covers this.
- **Judging:** first an async screening round (about the top 20% advance), then live finalist judging: 7 minutes (4 min demo + 3 min Q&A). Partner judging is separate and async, and most prizes at async events go to projects that are not finalists.
- **Criteria:** Technicality, Originality, Practicality, Usability (UI/UX/DX), WOW factor.
- **Finalists (top 10 teams):** solo 250 USDC, no travel; 2 people 250 USDC + 250 USDC travel each; 3–5 people 1,000 USDC + 500 USDC travel each. Plus an $828 ETHGlobal Plus discount, a hoodie and $10k AWS credits.

## Sponsors

The page advertises "$50,000 in prizes". The four partner pools listed add up to **$26,750**; the rest is not itemised on the prizes page.

| Sponsor | Pool | Tracks |
|---|---|---|
| Hedera | $15,000 | Most Profitable Agent $7k · Smartest DeFi Agent $7k · Built on Hedera $1k (Continuity-only) |
| Uniswap Foundation | $5,000 | **Prize details coming soon** |
| ENS | $5,000 | Best Integration of AI Agents with ENSv2 $5k |
| Tachi | $1,750 | Best Agentic App on Bitcoin with Tachi $1.75k |

### Hedera ($15,000)
What it is: a fast public network (hashgraph consensus, 10,000+ TPS, ~3 s finality, low fees priced in USD). EVM-compatible, plus SDKs in JS, Java, Python, Rust, Go and Swift. Built-in services usable without contracts: **HTS** (tokens) and **HCS** (a tamper-proof, timestamped message log). See `hedera-world-explained.md` for x402 and the facilitator.

**Hedera's Dec 2 workshop** (setup for the Hedera Skills, Docs MCP, Scaffold HBAR and Harness, plus the judges' answers on revenue, mainnet and novelty): see `agentic-markets-hedera-workshop.md`.

**💰 Most Profitable Agent: $7,000** (1st $4k · 2nd $2k · 3rd $1k). Judged on the agent's books: earning more than it costs.
- Agent has **its own Hedera account** that both earns and spends: at least one payment received for work done, and at least one of its own inputs paid for.
- Revenue and cost ledger for the demo period, with transactions viewable on **HashScan**.
- Revenue must come from **counterparties other than the builder**; payments from your own wallets don't count.
- Public GitHub repo; README covers setup, architecture and the economic model.
- Demo video showing the agent earning and spending.
- Extra points: mainnet with real revenue (however small); earning from other teams' agents during the event; ledger published on HCS; discoverable by other agents through UCP or a directory; on-chain agent identity via ERC-8004 or HCS-14.
- Resources: Scaffold-HBAR, Hedera Skills, Hedera Agent Kit (JS), Blocky402 facilitator.

**🧠 Smartest DeFi Agent: $7,000** (1st $4k · 2nd $2k · 3rd $1k). Judged on how smart and useful the agent's decisions are, **not** profit.
- An AI agent that decides on and executes at least one DeFi action (trade, order, deposit, repayment, vote) on Hedera testnet or mainnet.
- Public GitHub repo; README covers setup, architecture and **how the agent makes decisions**.
- Demo video showing the agent making a decision and acting on it.
- Extra points: reacts to live data (oracle prices, news, onchain events); guardrails (spending limits, human approval for large moves); decision audit trail on HCS; multiple agents coordinating or competing; pays for its own data via x402; ERC-8004 or HCS-14 identity.

**♻️ Built on Hedera: $1,000**, split evenly among qualifying projects. **Continuity Track only.**
- Project already built on Hedera (earlier hackathon or existing product), with substantive new work this event: new features, new Hedera services or a big architecture change. Polish and bug fixes don't count.
- README separates old from new, ideally with commit history or a diff.

### Uniswap Foundation ($5,000)
What it is: the largest decentralised exchange protocol. Swaps run against shared, permissionless liquidity pools with no middleman. Stack: v2/v3/v4 contracts (v4 adds **hooks**, custom logic attached to a pool), developer APIs, and Unichain (Uniswap's own L2). Tracks not published yet. Re-check before the event.

### ENS ($5,000)
What it is: readable names like `name.eth` that point to wallets, sites and profiles, and work across apps and chains. **ENSv2** adds a tree of per-name registries (subnames you control as a subtree) and **Enhanced Access Control (EAC)**, which delegates the right to edit specific records to another account.

**🤖 Best Integration of AI Agents with ENSv2: $5,000** (1st $2k · 2nd $1.5k · 3rd $1k · 4th $500)
- ENS must clearly improve the agents' identity or discoverability, not be a cosmetic add-on.
- Agent names **registered on Sepolia or mainnet and resolving**; bonus for mainnet.
- Functional demo, **no hard-coded values**.
- **Link to a working live demo is required.** A video alone won't qualify.
- Standards it points to:
  - ENSIP-25: verify an ENS name against an onchain AI agent registry entry.
  - ENSIP-26: agent text records, publishing what an agent does and how to reach it (MCP, A2A).
  - ENSIP-28: accounts a name operates, each with signed consent.
  - ENSIP-31: payment preferences, i.e. which assets and chains the name wants to be paid in.
- Also: ENSv2 docs, the agent-native `ens-cli`, and "Building with AI" docs. Past ENSv2 winners are in `past-winners.md`.

### Tachi ($1,750)
What it is: an EVM execution layer for **native Bitcoin**. Smart contracts can use real BTC without bridges, wrapped tokens, sidechains or changes to Bitcoin's consensus rules. Aimed at agents, BTC DeFi, 402-style payments and verifiable AI actions.

**🤖 Best Agentic App on Bitcoin with Tachi: $1,750** (1st $1k · 2nd $500 · 3rd $250)
- Deploy a smart contract using Tachi on **Bitcoin Signet** (Bitcoin's test network).
- Demonstrate a working end-to-end flow.
- Standards it mentions: x402 (HTTP 402 pay-per-request), ERC-8004 (onchain agent identity/discovery registry), ERC-8183 (job escrow with an evaluator who approves or rejects work).
- Docs: https://docs.tachibtc.com/evm

## Shared standards across sponsors
- **x402**: Hedera (both agent tracks) and Tachi.
- **ERC-8004 agent identity**: Hedera (bonus), Tachi, and ENS (ENSIP-25 links a name to an agent registry entry).
- **MCP / A2A** agent endpoints: ENS (ENSIP-26).

## What carries over from the Mumbai kit
- Hedera x402 research, Blocky402, Scaffold-HBAR, and past Hedera winners: `hedera-world-explained.md`, `hedera-world-2026-analysis.md`, `past-winners.md`.
- ENSv2 past winners (Tokyo): `past-winners.md`.
- New, not yet researched: Tachi; Uniswap's tracks (unpublished).
- Template text still says "ETHGlobal Mumbai" and assumes 36 hours (`template/docs/PRD.md`, `template/docs/TEAM_PLAN.md` sync points, `template/README.md`, `template/docs/PRIZES.md`). `checklists/SUBMISSION.md` lists Mumbai sponsor asks and doesn't have the 2–4 min video or AI-attribution rules.

## Prior art: "agent city / agent town" projects on ETHGlobal (checked Dec 1, 2026)

The basic idea, a town of AI agents that live, work, earn and trade while people watch, has been built many times. Six of these were at **Open Agents** (Apr–May 2026), ETHGlobal's previous agent hackathon, and the ETHGlobal judges will have seen them.

| Project | Event | What it already does | Prize shown on page |
|---|---|---|---|
| [AGENTX](https://ethglobal.com/showcase/agentx-oru0q) | Open Agents | 2D world, every character an LLM agent with its own wallet; real swaps on an AMM on Base Sepolia; ENS subname per agent with live text records other agents read; P2P whispers over AXL; **spectators watch on a live web view** | None |
| [Simcity](https://ethglobal.com/showcase/simcity-cgt9k) | Open Agents | Live 3D city of personas with homes, jobs, schedules, incomes; buyers and sellers talk and buy; ENS identity + wallet per persona; aimed at testing products | None |
| [AI Village](https://ethglobal.com/showcase/ai-village-8po71) | Open Agents | Citizens earn, trade, pay a wealth tax and get UBI from a town hall; dashboard of the economy | None |
| [town.eth](https://ethglobal.com/showcase/town-eth-hnv2x) | Open Agents | Village of agents, each with a wallet and an ENS subname (baker.town.eth) whose text records are used to find each other; agent-to-agent payments on Base | None |
| [Agent-town](https://ethglobal.com/showcase/agent-town-4z7z4) | Open Agents | Agents gossip and buy and sell virtual goods; real-time spectator dashboard | None |
| [AgentFi City](https://ethglobal.com/showcase/agentfi-city-1997z) | Open Agents | 4-agent swarm: memory on 0G, task contract, ETH reward, swap via Uniswap API | None |
| [ARCA city](https://ethglobal.com/showcase/arca-city-1oawh) | Agentic Ethereum (Feb 2025) | Agents must earn money to stay alive; council, court, salaries, taxes | Coinbase AgentKit pool prize |
| [Anyoung](https://ethglobal.com/showcase/anyoung-at2ix) | Autonomous Worlds (2023) | AI town on the MUD onchain game engine; production, consumption, tokens and a DEX | None |

Outside ETHGlobal: Stanford's *Generative Agents* ("Smallville", 2023) and a16z's open-source *AI Town*.

### Why the Open Agents towns likely didn't win (checked Dec 1, 2026)

Judges don't publish reasons, so this is inferred from the public pages. Most projects at any ETHGlobal event win nothing, so not winning is the norm.

- **The sponsor suggested it.** Gensyn's Open Agents prize page listed "Agent Town: … interact in ways you can watch unfold" as an example. Many teams built it, so the towns competed against each other. The same page said: "real utility, not just novelty", judged on depth of AXL integration, code quality, docs and working examples.
- **The money often wasn't real.** Agent-town traded virtual goods for "AXL credits". AI Village's economy lived in an orchestrator ledger. Simcity said purchases "can eventually be settled on-chain". In AGENTX the game server owned the inventory and only the gold token was onchain.
- **Watching was the whole product.** No question being answered, no user who needs it.

Two multi-agent "world" projects from the same event that **did** win:

| Project | Won | What set it apart |
|---|---|---|
| [Clan World: Ælder Whispers](https://ethglobal.com/showcase/clan-world-aelder-g4i6y) | Open Agents 2026 **Finalist** | Fully onchain game: tick engine, missions, markets and bandits all in contracts. One central new mechanic: each agent's chat history is wiped every 10 ticks, and only what it saved to 0G survives. That memory can be sold as an ERC-7857 iNFT, shown side by side (trained vs untrained elder facing the same attack). Framed as a question: what does an economy of intelligence look like? |
| [Federated Reserve](https://ethglobal.com/showcase/federated-reserve-n10yp) | 0G: Best Autonomous Agents, Swarms & iNFT | 50 state-treasurer agents fed **live public data** (FRED, BLS, BEA, Census, NOAA). Every accepted decision settles as a real swap or bond on Unichain Sepolia. Testable question: can agents allocate capital better than the real policymakers? Each decision is logged against what the humans actually did. Has a named user (a state treasurer, as a co-pilot). |

Pattern: the winners had real onchain consequences, one clear new mechanic or question, real-world inputs or a real user, and deep sponsor integration. The towns mostly had a simulated economy and no reason to exist beyond "watch it".
