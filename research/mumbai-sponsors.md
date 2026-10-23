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
| World | $12,500 | Changed Oct 24. **Open:** World ID Agent Pass $5k + Best Use of IDKit $2.5k. **Continuity-only:** Agent Pass $2.5k + [Cont] IDKit $2.5k |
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

**Update, Oct 24:** World's Agent Pass $5k and IDKit $2.5k tracks are open to From Scratch again, so Stack 2 (Hedera + World) is the final pick. See "Final selection" below.

**Avoid:** Hedera + Arc (two money layers); Chainlink with Hedera or 0G; Anon-RPC with Hedera or 0G; Chainlink inside an EF CROPS stack.

**Verified compatibility (Oct 22):** Chainlink CRE supports Arc Testnet, Ethereum Sepolia and World Chain, but not Hedera or 0G (docs.chain.link/cre/supported-networks). Anon-RPC is built around Ethereum RPC.

## Continuity: do you need prior work with that sponsor?
- **Yes:** 0G "Keep Building on 0G" (needs a link to the earlier state) and Hedera "Built on Hedera".
- **No:** Arc, Uniswap, 1inch, EF (CROPS upgrade) and Definitive. World and ENS probably also no, based on past tracks.
- Solai's **AgentPay** (HackMoney 2026: TypeScript, Yellow state channels, Sepolia) could be a starting point for the "No" sponsors, but only if Continuity was chosen at application.

## Final selection (Oct 24): From Scratch, solo → **Hedera + World**

On Oct 24, World's page changed again: back to **$12.5k across 4 tracks**, and two of them are now open to From Scratch. It changed twice in two days, so re-check it before the event.

| Role | Sponsor | Tracks you can enter (From Scratch) | Why |
|---|---|---|---|
| **Primary: money** | **Hedera** ($15k) | x402 "AI Agents That Pay" ($6.5k: 3k/2k/1.5k). A Solidity-free project can also qualify for "No Solidity Allowed" ($2k: 2 × $1k). | Matches your agent work. Two of the three recent agentic-payments winners were solo and SDK-only (Blocky402 facilitator, HCS audit log). An official Scaffold-HBAR x402 template exists. |
| **Second: human layer** | **World** ($12.5k) | **World ID Agent Pass** ($5k: 2.5k/1.5k/1k) and **Best Use of IDKit** ($2.5k: 2 × $1.25k) | No second blockchain: World results are validated on your backend. Same track shape Surety won at Tokyo. Matches your "human before every write" pattern. |

Still Continuity-only (not for you): World ID Agent Pass $2.5k and "[Cont] Best IDKit Use Case" $2.5k.

**How the two sets of requirements fit together:**
- **Hedera** requires at least one paid request **with no human approving**.
- **World** requires a protected action that **needs** a fresh human verification, plus a working denied, expired or cancelled path.
- Both can hold in one project, but **not on the same action**.
- Hedera's own extra-points list includes "human-in-the-loop approval above a set amount".

**World's submission asks:** integrate the official Agent Pass; validate results on a secure backend; show the full journey and the failure path; include an integration debrief (time to first success, friction, missing docs, the one improvement with the biggest impact). Use `template/docs/FEEDBACK.md` for the debrief.

**Backups if World changes again:** 0G (AI compute), or ENS (Best Use of ENSv2, $7k, 4 places).

**Out:**
- **Arc:** a second money layer next to Hedera.
- **Chainlink:** doesn't support Hedera.
- **EF:** a different stack.
