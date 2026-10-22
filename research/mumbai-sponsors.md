# ETHGlobal Mumbai: sponsor research

Researched Oct 21–22, 2026. Prize pages change, so re-check https://ethglobal.com/events/mumbai/prizes before relying on this.

## Event basics
- Nov 5–7, 2026, Jio World Convention Centre, Mumbai. 36 hours, teams of 1–5.
- **At most 3 partners per project.** Several tracks from one partner count as one partner.
- Three paths: From Scratch, Extend Open Source, Ship a Feature. The last two are the **Continuity Track**, chosen at application time. Same 36 hours for everyone.
- The FAQ still carries the old wording that continued projects can't be ETHGlobal Finalists. This is unclear for Continuity, so ask ETHGlobal.

## Sponsor status (as of Oct 22)

| Sponsor | Pool | Details |
|---|---|---|
| 0G | $15,000 | Published Oct 21 |
| Uniswap Foundation | $15,000 | Published |
| Arc | $15,000 | Published (some placeholder text remains) |
| Hedera | $15,000 | Published |
| Ethereum Foundation | $15,000 | Published (CROPS tracks marked "tbc") |
| 1inch | $7,000 | Published |
| Definitive | $5,000 | Published |
| Chainlink | $1,500 | Published |
| World | $7,500 | Published Oct 22. **Both tracks are Continuity-only** (World ID Agent Pass, $5k + $2.5k) |
| ENS | $10,000 | Published Oct 22: **Best Use of ENSv2, $7k, open** (3k/2k/1k/1k; mainnet or Sepolia) + a $3k Continuity-only track |
| Arkiv | $15,000 | **Coming soon** (first-time ETHGlobal sponsor) |
| Whitechain | $15,000 | **Coming soon** (first-time ETHGlobal sponsor) |

**Timing pattern from archived pages of past events:** about 20% of sponsors have posted details 25–29 days out, about 65% at 14 days, and 100% by 7 days. ENS has often been one of the last.

## What each sponsor does (simple terms)
- **World:** World ID proves you're a unique real human without revealing who you are. It solves bots and fake accounts gaming signups, votes and rewards. Tools: IDKit, World ID for Agents (a human vouches for or approves an agent's action), Mini Apps.
- **1inch:** finds the best swap price across exchanges. At Mumbai: **Aqua** (liquidity stays in your wallet but backs several strategies) and **SwapVM** (write your own swap logic).
- **0G:** a blockchain for AI. Compute runs models with proof they weren't tampered with, Storage holds memory and data, and Chain handles actions and payments. **iAI** gives daily compute credits that expire if unused.
- **Uniswap:** the largest decentralised exchange. Trading against shared pools with no middleman. Tools: v4 Hooks (custom pool logic), the Uniswap API, CCA (an auction system for launching new tokens).
- **Arc:** Circle's blockchain for stablecoin finance, with gas paid in USDC. **Arc Studio** is an AI app builder that every Arc prize requires. Also CCTP / Bridge Kit, Gateway, Nanopayments.
- **Hedera:** a fast network with low, fixed fees. It has built-in services usable without contracts: HTS (tokens) and HCS (a tamper-proof message log). **x402** lets an API charge per request, so agents can pay automatically.
- **Arkiv:** a "Web3 database" from Golem, on testnet. Records you can query, owned by a wallet, that expire so you only pay for as long as you need them.
- **Whitechain:** WhiteBIT exchange's chain. Becoming an Ethereum L2 on the OP Stack, fees under $0.01, mainnet targeted for Q4 2026. Standard Solidity works. Its pitch is distribution to WhiteBIT's 10M+ users.
- **Ethereum Foundation (Access Layer):** CROPS = Censorship-resistant, Open source, Private, Secure. **Anon-RPC** hides who is reading from the chain. The **alternative mempool** accepts EIP-8141 frame transactions (native account abstraction).
- **ENS:** readable names like `name.eth` with portable profiles. **ENSv2** is in beta on Sepolia, with subname registries and fine-grained permissions. Agent identity is a recurring theme.
- **Definitive:** the Flash API / MCP offers advanced orders (limit, stop, DCA, TWAP) across 12 EVM chains plus Solana, without taking custody of your funds.
- **Chainlink:** oracles bring outside data onchain. **CRE** links chains to APIs and AI; a simulation is enough for the prize.

## Past prizes of the pending sponsors
- **World:** in 2024, "Best use of World ID". In 2025, "Best Mini App" ($10k at New Delhi). In 2026: AgentKit, IDKit, World ID for Agents, Selfie Check. **Tokyo, Sep 2026:** IDKit $5k, World ID for Agents $7.5k, a Continuity-only IDKit track $2.5k. Requirements included a denied/expired/cancelled path, backend validation and an integration debrief.
- **ENS:** at nearly every event. **Tokyo:** ENSv2 $7k plus a Continuity track for adding ENSv2 to an existing project, $3k. Earlier events: "ENS for AI Agents" and "Most creative use".
- **Arkiv, Whitechain:** no history across 23 ETHGlobal hackathons from mid-2024 to now.

## Fit for Solai (portfolio: multi-agent systems, MCP, human-approval gates, audit trails, TS/Python, light Solidity)
- **Best fit:** Hedera, 0G, World.
- **Good backups:** Arc, the Ethereum Foundation, ENS, Chainlink.
- **Weaker fit (set aside):** 1inch, Uniswap, Definitive, Whitechain. Arkiv is unknown, so watch for its details.

## Complexity for Solai (1 = easy, 5 = very hard)

| Track | Prize | Rating |
|---|---|---|
| Chainlink: CRE workflow | $1.5k (2 × $750) | 1.5 |
| Hedera: No Solidity Allowed | $2k (2 × $1k) | 2 |
| World: IDKit (Tokyo version) | ~$5k | 2 |
| EF: Anon-RPC, as an app using it | $5k | 2 |
| Hedera: x402 agents that pay | $6.5k | 3 |
| World: World ID for Agents (Tokyo version) | ~$7.5k | 3 |
| 0G: Build with iAI | $5k | 3 |
| 0G: Wildcard | $2k | 3 |
| EF: CROPS app | $3.5k | 3 |
| Arc: DeFi / stablecoin contracts / consumer agent | $3k each | 3 |
| ENS: ENSv2 (Tokyo version) | ~$7k | 4 |
| Hedera: Tokenize Anything | $5k | 4 |
| 0G: Physical AI (simulation) | $5k | 4 |
| Arc: Bridge Kit, non-USDC | $3k | 4 |
| EF: Alternative mempool | $5k | 5 |

## Stacks (each sponsor plays a different role)
Roles: 🧠 brain = 0G · 💰 money = Hedera *or* Arc · 🙋 human/identity = World, ENS · 🔌 connector = Chainlink CRE · 🕶️ privacy = EF.

1. **0G + Hedera + World:** the best fit. Medium-high complexity, 2 networks. Top payout if you won each track: about $8k.
2. **Hedera + World** (2 partners): the lowest complexity, 1 network. About $6.5k.
3. **Arc + World + Chainlink:** medium complexity, 1 network (Arc testnet). About $6.25k.
4. **EF + ENS + World:** medium-high complexity, Ethereum Sepolia, the most unknowns. About $8k.

**Update, Oct 22:** World is Continuity-only at Mumbai, so the stacks above that include World don't apply to a From Scratch entry. See "Final selection" below.

**Avoid:** Hedera + Arc (two money layers); Chainlink with Hedera or 0G; Anon-RPC with Hedera or 0G; Chainlink inside an EF CROPS stack.

**Verified compatibility (Oct 22):** Chainlink CRE supports Arc Testnet, Ethereum Sepolia and World Chain, but not Hedera or 0G (docs.chain.link/cre/supported-networks). Anon-RPC is built around Ethereum RPC.

## Continuity: do you need prior work with that sponsor?
- **Yes:** 0G "Keep Building on 0G" (needs a link to the earlier state) and Hedera "Built on Hedera".
- **No:** Arc, Uniswap, 1inch, EF (CROPS upgrade) and Definitive. World and ENS probably also no, based on past tracks.
- Solai's **AgentPay** (HackMoney 2026: TypeScript, Yellow state channels, Sepolia) could be a starting point for the "No" sponsors, but only if Continuity was chosen at application.

## Final selection (Oct 22): From Scratch, solo

Two partners, with the third slot left empty on purpose. Past winners placed higher when a sponsor's tech was the core of the product, and two partners is a realistic scope for one person in 36 hours. Evidence is in `past-winners.md`.

| Role | Sponsor | Tracks to target | Why |
|---|---|---|---|
| **Primary: money** | **Hedera** ($15k) | x402 "AI Agents That Pay" ($6.5k: 3k/2k/1.5k). A Solidity-free project can also qualify for "No Solidity Allowed" ($2k: 2 × $1k). | Matches your agent and approval-gate work. Two of the three recent agentic-payments winners were solo. Winners used the SDK only (no Solidity), the Blocky402 facilitator and HCS audit logs. An official Scaffold-HBAR x402 template exists. |
| **Second: AI compute** | **0G** ($15k) | "Build with iAI" ($5k) or "Wildcard" ($2k: 2 × $1k) | 0G Compute can be the agent's model provider, so it's central rather than bolted on. Proof needed: a Compute request id, a Storage root hash, and (for Wildcard) a 0G Chain contract. Caution: Cannes winners were teams, and 0G only pays projects above its quality bar. |
| **Swap-in if 0G fails your pre-event check** | **ENS** ($10k) | Best Use of ENSv2 ($7k, 4 places) | The identity layer. A solo, ENS-only build took 2nd at Tokyo. But ENSv2 must be central, and the deeper winners wrote ENSv2 contracts (complexity 4 for you). |

**Out:**
- **World:** Continuity-only.
- **Arc:** single-winner tracks, and it would be a second money layer next to Hedera.
- **Chainlink:** doesn't support Hedera or 0G.
- **EF:** a different stack (Ethereum privacy), and only one EF prize per project.

**Before the event:** run Hedera's x402 quickstart and a 0G Compute call in throwaway folders, then delete them. If 0G's setup is painful, switch the second partner to ENS. Writing no project code before the start keeps you within the From Scratch rules.
