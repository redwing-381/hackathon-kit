# Hedera + World at ETHGlobal 2026: research for Mumbai

> Saved to the kit on Nov 23, 2026, after ETHGlobal Mumbai, as reference for future hackathons with Hedera and World. The winner data covers the 2026 events up to Tokyo and was collected on Oct 24. Mumbai's own winners are not part of the dataset; only a few Mumbai entries appear, as **[post-event]** evidence. Produced by a 47-agent research run: winner repos read with `gh`, sponsor docs and blogs, and two independent checks per opportunity area, followed by a critique and a revision.

This report is for one builder entering ETHGlobal Mumbai (Nov 5–7, 2026) alone, From Scratch, with Hedera and World as the target sponsors. It describes problem spaces, patterns and evidence. It does not propose projects.

> **Date check, please read first.** The task assumes today is 2026-10-24. The machine clock and the live web headers the checkers saw both say **2026-11-23**, which is after Mumbai. Some checker evidence therefore comes from Mumbai entries or from docs as they stood after the event. Each such item is marked **[post-event]**. Treat it as hindsight that was not available on Oct 24.

**Terms used in this report**
- **Lift** = a theme's share of winners divided by its share of all projects. Above 1 means the theme wins more often than its size alone predicts.
- **x402** = a standard for paying per web request. The server replies "402 Payment Required", and the client pays and retries. On Hedera, a **facilitator** pays the network fee and submits the payment.
- **HCS / HTS / HSS** = Hedera's Consensus Service (an ordered message log), Token Service and Schedule Service (transactions that run later). The **Mirror Node** is Hedera's read API.
- **ATS / Stablecoin Studio** = Hedera's ready-made toolkits for issuing regulated securities and stablecoins.
- **Nullifier** = a World ID value that comes out the same each time one human proves for one action. Apps use it to enforce "one human, one X".
- **Agent Pass** = Mumbai's name for World's OIDC sign-in service at auth.world.org. Tokyo called it "World ID for Agents" and auth.world.org calls it "Human continuity". **Step-up** = asking for a fresh login right before a sensitive action.
- **Continuity** = ETHGlobal tracks for projects that existed before the event. A From Scratch entry cannot enter them.

---

## 1. TL;DR

- **The 2026 picture.** 2,909 projects across 7 ETHGlobal events, and 516 of them (17.7%) won a prize from some sponsor. "AI agent" is the default framing: about 43% of projects outside the two skewed events (HackMoney and Open Agents). On its own it gives no edge (lift about 1.0). Prediction markets (2.35), DePIN/physical (1.73), dev tools (1.36), privacy (1.30) and identity (1.24) won more often than their size suggests. x402/micropayments as a theme (0.71) and generic stablecoin payment apps (0.95) won less often. Much of this pattern follows how sponsors designed their tracks, not neutral judge taste.
- **Hedera's 40 wins** fall into four groups:
  - agents that pay per use for something specific;
  - tokenized cash flows and debt: **11 wins** by the landscape tagging, which counts the booking and sublet wins Yourturn and Nook, or **9** in the cluster analysis, which files those two elsewhere;
  - HCS as an evidence trail;
  - the Schedule Service as a clock.

  Most winners combined two or more native services and showed checkable on-chain IDs, but not all did. Accrue won AI & Agentic Payments with Hedera EVM only. Alba used Solidity HIP-1215 scheduling plus the Mirror Node and no HTS or HCS. Only 22 of 34 readable READMEs link HashScan. All 8 winners that used an x402 facilitator on Hedera used Blocky402.
- **World's 38 wins.** In most of them World ID did more than log a user in. It acted as a uniqueness gate on a payout, slot or account (the nullifier is the anti-sybil key in about 28 of 30 IDKit winners), or it changed the terms of a deal (about 10 of 38 changed price, credit, payout or allocation). There are exceptions. Aragorn (NY ProveKit 1st) used no World ID at all. pinch's check was legacy IDKit at Device level and did not block: the client marked the user verified before the server answered. The three Tokyo "World ID for Agents" winners (Surety, Airlock, Lifeline) put a fresh human check in front of an irreversible agent action. They are also the only 2026 winners on auth.world.org, the service behind Mumbai's Agent Pass track.
- **Both sponsors together.** 79 projects selected both. 13 won Hedera, 10 won World, and only DIVE (about 5 people) won both. At Mumbai, Hedera's x402 track needs at least one paid request with **no human approving**. World's Agent Pass track needs a **fresh human verification** in front of a protected action, plus a path where the user denies, cancels or lets it expire. Those must be different actions, or the two must be separated by an amount threshold.
- **Direction (inference).** Hedera appears to be moving toward agents that pay within limits, richer payment shapes than one fixed price, and regulated tokenization through its own Studios. World appears to be moving from its x402 registry, AgentKit, to standard OIDC (step-up, device flow, human-in-the-loop). AgentKit's repo was archived on Oct 20, but as of Oct 24 the shift had not been formally announced: AgentKit docs were still online and World's marketing still called it "beta".
- **The opportunity check found no open gaps.** 14 candidate areas went through two checks. The **gap skeptic refuted all 14**: in each case it found strong prior work, a sponsor-shipped fix, or both. The feasibility and rules checker passed 12 of them, always with corrections, and refuted 2. So the result is **0 verified, 12 contested, 2 refuted**. "Contested" here means *feasible and within the rules, but not an open gap*.
- **What survived is narrow and mostly upstream-shaped** (§8.1):
  - Hedera-settled x402 payments reconciled against an HCS log;
  - hosted-facilitator support for allowance-funded payments;
  - unknown-outcome handling and a replay cache in the TypeScript x402 Hedera facilitator;
  - KYC/freeze/pause checks missing from the x402 Hedera preflight;
  - Stablecoin Studio's missing transfer method, broken ESM build and lack of a published agent plugin;
  - no official Python Hedera x402 mechanism or facilitator;
  - no World-IdP relying-party conformance or drift kit and no first-party Python reference;
  - no sample `sybil_score` threshold policy;
  - an RFC 9470 challenge-and-retry on an MCP server against World IdP;
  - action binding at World's issuer, which only World can add.

  Structured feedback (Hedera's bounty-feedback issues, World's required debrief) is a recognized way builders add value.
- **Fragile facts to re-check before relying on them:**
  - which @x402/hedera version works with which facilitator;
  - World's `acr` values (`orb` versus `orb-v3`);
  - device-flow `max_age` and freshness (World's own pages disagree);
  - how the event's mocked World proofs behave, including whether the user ID (`sub`) stays stable. The prize text says the sandbox app is no longer needed, while the docs still describe a TestFlight sandbox app with about 1 hour to issue an identity;
  - Hedera's facilitator list, which differs between doc pages;
  - the Mumbai World track page, which changed between Oct 22 and Oct 24.

---

## 2. What people built at ETHGlobal in 2026

### 2.1 Coverage and win rates

| Event | Projects | Prize-winning projects | Share that won |
|---|---|---|---|
| HackMoney (Jan, online, DeFi theme) | 639 | 170 | 27% |
| Cannes (Apr) | ~268* | ~67* | 25% |
| Open Agents (online, agents only) | 482 | 32 | 7% |
| New York (Jun) | ~240* | 103 | 43% |
| Lisbon (Jul) | ~179* | ~59* | 33% |
| ETHOnline (Sep, online, 12 days) | 837 | ~59* | 7% |
| Tokyo (late Sep) | 261 | 26 | 10% |
| **Total** | **2,909** | **516** | **17.7%** |

\*These cells are derived, not given in the data: the events outside HackMoney and Open Agents total 1,788 projects and 314 winners, Lisbon, ETHOnline and Tokyo together have 144 prize-badged projects, and each event's win rate is known. Rounding leaves about 3 projects unaccounted for in the total.

HackMoney supplies 33% of all winners and New York 20%, so all-year winner percentages lean toward HackMoney's DeFi and identity mix. Open Agents was 100% agents by design. Most figures below therefore exclude both events. Mumbai is in person and 36 hours long, closest to Cannes, NY, Lisbon and Tokyo. (Source: landscape_2026.md coverage table.)

### 2.2 Theme sizes and lift (excluding HackMoney and Open Agents)

| Theme | % of projects | % of winners | Lift |
|---|---|---|---|
| AI agents | 42.9 | 44.4 | 1.04 |
| DeFi | 27.0 | 28.1 | 1.04 |
| Stablecoin payments | 18.7 | 17.7 | 0.95 |
| Identity | 15.0 | 18.6 | 1.24 |
| Privacy | 10.3 | 13.4 | 1.30 |
| x402 / micropayments | 10.3 | 7.3 | 0.71 |
| Agent safety (keyword tag) | 9.0 | 6.9 | 0.77 |
| RWA / tokenization | 4.3 | 5.0 | 1.18 |
| Dev tools | 4.0 | 5.4 | 1.36 |
| Prediction markets | 3.1 | 7.4 | 2.35 |
| DePIN / hardware | 2.5 | 4.4 | 1.73 |

### 2.3 Trends across the year

- **AI agents as a share of projects:** 27% (HackMoney) → 41% (Cannes) → 47% (NY) → 44% (Lisbon) → 44% (ETHOnline) → 37% (Tokyo). Flat since April. At Tokyo only about 7 of 26 winners were agent-themed.
- **Agent safety, guardrails and mandates** grew steadily from 4% to 12% of projects, the fastest steady riser. The keyword tag undercounts it by about 2.2x: hand-tagging finds 28 of 138 recent winner lines (about 20%), against about 13 found by regex.
- **x402** jumped to 15% of projects at ETHOnline (about 126 of 837) and 10% at Tokyo, from 3–7% earlier. Winners kept pace only at ETHOnline.
- **Prediction markets** fell to 1–2% of projects from Lisbon on. Their share of winners stayed at or above their share of submissions at every event except Open Agents.
- **RWA / tokenization** grew late: 6% of ETHOnline projects and 13% of ETHOnline winners, driven by Hedera's and Arc's tokenization tracks.
- **Privacy / ZK / TEE** fell from 15% to 6% of projects, and its winner premium shrank.
- **Identity** swung between 11% and 25% of projects. It peaked at Tokyo (25% of projects, 38% of winners), when World and ENSv2 tracks ran. Inference: the peaks follow sponsor tracks.
- **Share of World's prize money on agent tracks:** 40% at Cannes, 50% at NY, 53% at Lisbon, 50% at ETHOnline, 50% at Tokyo, and 60% at Mumbai. The Mumbai figure counts the Continuity-only $2.5k agent prize. Counting only money open to From Scratch entries, it is $5k of $7.5k, or 67%. The MiniKit track disappeared after Cannes.
- **Hedera's tracks consolidated.** AI & Agentic Payments and Tokenization ran at all four 2026 Hedera ETHGlobal events. No Solidity ran at Cannes, NY and Lisbon, was dropped at ETHOnline (whose 10 winners were AI/Agentic 3, Tokenization 3, Harness 2, Continuity 2), and returns at Mumbai. Together these three tracks account for 29 of Hedera's 40 wins (10 + 10 + 9). Mumbai keeps x402 ($6.5k), Studios tokenization ($5k) and No Solidity ($2k).
- **Competition per sponsor:**
  - Share of projects selecting World: 27% (Cannes), 23% (NY), 33% (Lisbon), 13% (ETHOnline), 46% (Tokyo, 121 of 261). World wins per selector fell from 12–15% early in the year to about 5% at ETHOnline and Tokyo.
  - Hedera at the in-person events: 21–32% of selectors won (30 of 122 combined, 24.6%).
  - Hedera at ETHOnline: 279 projects selected it and 3.6% won.

### 2.4 What winners did differently (from winner summaries and READMEs)

1. **Personhood changes the economics instead of serving as a login.** About 10 of 38 World winners use verified-human status to change price, credit, payout or allocation. Examples: BookerBob (bots prepay, humans pay later), Turing Swap (humans pay lower fees), Lifeline (a human is liable for an agent's debt), Vouch DeFi (zero-collateral credit).
2. **The payment rail is a commodity; what is sold matters.** All 10 winners of Hedera's "AI & Agentic Payments" track sold something specific: reused research, onchain analysis, travel booking, audited skills, or DePIN payouts released only after sensor checks. A few, like Glassbox402, sold tooling over the rail.
3. **Agents get explicit, checkable limits.** About 20% of second-half winners centre on authority limits: mandates, scoped keys, checks before signing, hardware approval, human-consent gateways or financial backstops.
4. **Hedera winners mostly used native services beyond a plain transfer:** HCS trails, Schedule Service obligations, HTS-tokenized cash flows. 10 of 40 Hedera wins came from the SDK-only No Solidity track. Exceptions exist, such as Accrue (EVM only) and Alba (Solidity HIP-1215 plus Mirror Node).
5. **Hedera tokenization winners tokenize cash flows and obligations** (invoices, credit, a KYC-gated bond, bookings), not collectibles.
6. **Anchoring to something physical pays.** Physical-world projects are about 2.5% of submissions but 10% of Hedera winners and 10.5% of World winners.
7. **Winners show verification and the failure path.** Denied, rejected or expired paths appear in 19 of 34 readable Hedera winner READMEs and 12 of 27 World winner READMEs.
8. **Some improved the sponsor's own tooling:** Scenario Engine and Hanvil on Hedera's Harness track, and Glassbox402's npm package.
9. **Team size is not decisive.** Carpool and Turnstile won Hedera prizes solo at ETHOnline, the most crowded Hedera event.
10. **Iteration compounds, mostly for Continuity teams.** Three teams took 7 of Hedera's 40 prizes. HORS and Novi Corpus each won World twice.
11. **Some READMEs open with a concrete failure, often with a number** (Ognef's 21:40 scene, Surety's agent-wallet loss, Turnstile's 197 registrations, Carpool's token counts). This is not universal: 12 of 61 READMEs have a "The problem" heading, against 28 with "Architecture" and 23 with "How it works". Many taglines state the split between human and agent as a tension. 18 of 61 have a limitations or caveat section.

### 2.5 Crowded versus underexplored (as of the data)

**Crowded:**
- Generic AI-agent apps: about 767 of 1,788 projects outside the skewed events, at lift 1.04.
- **x402 / micropayments as a theme:** about 159 second-half projects (12.4%) for about 12 winners (8.5%), lift 0.68. Within it, pay-per-call sellers of APIs, data and inference make up 17 hand-tagged winner entries (8 Hedera, 5 World, 4 other).
- **Coverage of Hedera's own suggested x402 ideas:**
  - Pay-per-call APIs: winners exist (AgentGate, Glassbox402).
  - Agent marketplaces: winners exist (AgentRouter, Mars).
  - Budgeted research agents: winners exist (Carpool, Turnstile).
  - Metered pipelines: one winner (NAR _ NET).
  - Metered MCP servers: only partly covered (Glassbox402's MCP server for paid APIs).
  - An open-source facilitator: no 2026 ETHGlobal winner shipped one as its product. AutoVoyage and Hanvil only self-hosted or wrapped the reference one.
  - Micropaywalls: no winner evidence found.
- General stablecoin payment, remittance and payroll apps: lift 0.95, falling to 0.80 in the second half.
- Agent mandates and pre-sign guards: about 26 distinct entries from Lisbon to Tokyo. Crowded *and* rewarded, so winners differed in where enforcement lives and what evidence they showed.
- **DeFi market structure** (Uniswap v4 hooks, 1inch Aqua, options, market making): 36 hand-tagged *winner entries* across all sponsors. Only 2 were Hedera wins (Alpha Dawg and PolyAgents, both Cannes) and 2 were World wins (Genie, and Turing Swap, a 1inch Aqua/SwapVM project that won World AgentKit 3rd because it priced personhood inside the swap). Separately, generic DeFi is about 27% of *submissions* outside the skewed events (about 483 projects) at lift 1.04. Inference: both sponsors mostly reward DeFi only when it carries the sponsor's own mechanism.
- Invoice factoring on Hedera (3 wins already), HCS document notarization, and verified-human drops, raffles and ad/attention markets.

**Underexplored in the data** (small counts, wide error bars):
- **Prediction-market and resolution infrastructure:** about 56 projects and 23 winners outside the skewed events.
- **Proving a physical event or data source is real before money moves.**
- **Tokenized assets that are not debt:** 7 of 9 Hedera tokenization-track wins were debt.
- **Developer tooling for the sponsors' stacks:** 4% of projects, lift 1.36. Caveat: the second-half lift of 1.77 was driven by ETHOnline's Harness track (2 wins), and **Mumbai has no Harness or tooling track**. The only tooling-shaped item in Mumbai's Hedera brief is "an open-source facilitator" in the x402 suggestions.
- **Privacy for agent payments:** Hedera's x402 docs list no native privacy.
- **What happens after an agent pays:** refunds, disputes, stale data.
- **Whole domains with zero or one winner:** health, education, public benefits, climate, local Indian payments (no winner mentions UPI or the rupee).
- Insurance and underwriting give a mixed signal: keyword lift is about 0.6, yet several hand-read winners sit there. Public goods and DAOs are about 1% of projects and 1% of winners, which looks like low sponsor demand rather than an opening.

### 2.6 Caveats on these numbers

- Themes come from regex over titles and one-line taglines only, and a project can match several themes.
- Source percentages are rounded, so small themes have wide ranges. DePIN's lift could be anywhere from about 1.0 to 2.3.
- "Winner" means a prize from any sponsor. Win rates per event range from 7% to 43%.
- Over-indexing mostly reflects which tracks sponsors funded.
- Cluster counts for Hedera and World winners are judgement calls from short summaries (±2).

---

## 3. Hedera winners in 2026

**40 wins by track:**

| Track | Wins |
|---|---|
| AI & Agentic Payments | 10 |
| No Solidity Allowed | 10 |
| Tokenization | 9 |
| Autonomous On-Chain Automation | 4 |
| Naryo | 2 |
| Harness open source | 2 |
| Continuity | 2 |
| Cross-Chain Automation Hub | 1 |

**By event:** Cannes 9, NY 11, Lisbon 10, ETHOnline 10.

**Eligibility caveats.** These winners say little about what a From Scratch entry can win:
- **Continuity or earlier projects:** F2F, Aivy Quorum, YourTurn Concierge, YourTurn 2.0, and probably Azimuth.
- **Possibly Continuity-only tracks.** Wafer's docs call the NY "Autonomous On-Chain Automation" track Continuity-only. YourTurn won it as "Continuity Track", and AgentRanker also won it, so its eligibility rules are unclear. F2F's docs say the Lisbon Automation prize was Continuity-only.
- **Built on earlier work:** Kickoff was part of its author's existing Aivy ecosystem, whose repo was created in March for another hackathon. F2F had 155 commits before the event.
- **Repo history:** Accrue's repo was created on judging day with large squashed commits.

### 3.1 Idea clusters (a project can sit in more than one)

**Agents paying per use for data, inference, research, audits or APIs (10)**
- *Carpool* (ETHOnline, AI & Agentic Payments, solo): agents buy finished research over x402 in USDC. Authors are paid in batched HTS transfers, with Merkle roots anchored on HCS.
- *Turnstile* (ETHOnline, AI & Agentic Payments plus The Graph, solo): sellers publish priced services in ENSv2 records. Buyers spend inside mandates enforced by a hierarchy of keys and pay per request in HBAR.
- *Glassbox402* (Lisbon, AI & Agentic Payments plus Finalist, solo): an npm CLI that puts any existing API behind an x402 paywall settling on Hedera.
- *AutoVoyage* (ETHOnline, AI & Agentic Payments, 4 contributors): a travel agent pays per query from the user's own account through a HIP-336 allowance.
- *AgentRouter* (Lisbon, No Solidity, 4): an inference exchange with stakes, slashing and an HCS registry.
- *ZoneProof* (NY, No Solidity, solo): paid zoning reports over a self-hosted x402 in HBAR, logged on HCS.
- Also AudiThor, NAR _ NET, Alpha Dawg and Mars.

**Credit, invoices and securities on tokenized assets (9 in the cluster analysis; the landscape tagging counts 11 by adding the booking/sublet wins Yourturn and Nook, listed below under "Others" and "Trust gates")**
- *Folio* (Cannes, Tokenization, solo): shares mirrored as HTS tokens back a 0% USDC credit line.
- *Finvoice* (Cannes, Tokenization, 2): a private invoice risk grade minted as an HTS attestation NFT.
- *Wafer* (NY, Tokenization, solo): a KYC-gated HTS pool share funds DePIN reward streams, with HIP-1215 scheduled payouts.
- *cashmeifyoucan* (NY, Tokenization, solo): AI underwriters bid on invoices, and an HTS custom fee routes the agent's fee.
- *Facture* (ETHOnline, Tokenization, solo): each receivable is an ATS zero-coupon bond.
- *NameGate* (ETHOnline, Tokenization, solo): an ATS bond whose compliance list mirrors ENS records, with scheduled coupons.
- *Rialto* (ETHOnline, Tokenization, 2): lending against ATS bonds with no oracle, settled at maturity by a HIP-1215 scheduled call.
- *Mint & Chill* (Lisbon, Tokenization, 2): an agent operator runs HTS issuance and compliance keys, with World ID gating KYC.
- *Alba* (Lisbon, Cross-Chain Automation, solo): credit facilities fired by Hedera scheduled calls through Axelar. It used no HTS or HCS.

**Scheduling as the core mechanism, with no keeper bots (8)**
- *Dead Men Tell Tales* (NY, No Solidity, solo): a release deadline is a scheduled transaction, and World ID check-ins replace it with a later one.
- Also Alba, Rialto, Wafer, Vouch, Aivy Quorum, F2F and Azimuth (inferred). The schedule is usually a deadline or maturity date, not a recurring payment.

**Trust, mandate or proof gates before an agent pays (6 core)**
- *AgentRanker* (NY, Automation, solo): a trust-score threshold is checked before payment. Approvals and blocks are both logged to HCS, using a HIP-551 batch.
- *Ognef* (Lisbon, No Solidity, solo): default-deny mandates, where an HTS token's supply equals the spend cap.
- *Vouch* (Lisbon, AI & Agentic Payments, solo): DePIN rewards precommitted as schedules and released only on an ALLOW verdict.
- *Nook* (Lisbon, Tokenization, solo): bounded agent mandates for sublets, with HTS escrow.
- Also YourTurn Concierge and YourTurn 2.0 (Continuity).

**Several agents negotiating, bidding or debating before settlement (6)**
- *Kickoff Aivy Studio* (NY, AI & Agentic Payments, solo): a seller agent with a committed reserve price haggles over HCS-10.
- *Pastel* (Lisbon, No Solidity, 3): buyer agents bid in HCS auctions and settle through an atomic HTS swap.
- Also DIVE, cashmeifyoucan, Alpha Dawg and Mars. All used custom HCS topics. None used A2A or ACP live.

**HCS as a notary or evidence anchor (4 core):** Provenance Chain (Cannes, solo), Proof of Plate (NY, 2), ZoneProof, F2F.

**DePIN and physical world (4):** Wafer, Vouch, Azimuth, MilFi (no repo).

**Tooling for Hedera itself (3):**
- *Scenario Engine* (ETHOnline, Harness, solo): PR #61 to hedera-harness, still unmerged.
- *Hanvil* (ETHOnline, Harness, solo): a local Hedera emulator in one 10 MB Rust binary.
- Glassbox402.

**Others:**
- Prediction markets and trading: PolyAgents, DIVE, Alpha Dawg.
- Insurance: Aivy Quorum.
- Booking resale: the Yourturn repo, three times.
- *Accrue* (NY, AI & Agentic Payments plus Finalist) won using Hedera EVM only, with no native services. That shows the NY track accepted EVM-only use.

### 3.2 How they built

**Feature use across 38 readable repos** (Azimuth returned 404; MilFi has no repo):
- **HCS:** 33 of 38, mostly as an append-only audit or event log. A separate keyword count over READMEs gives 27 of 34; the methods differ, and one checker could not reproduce "33 of 38" from the data file.
- **Mirror Node:** 32 of 38.
- **HTS:** 24 of 38. NFTs 12, custom fees 7, KYC/freeze/pause keys 6.
- **Scheduled transactions:** 20 of 38. 17 used native ScheduleCreate and 3 used HIP-1215 contract scheduling.
- **x402 settled on Hedera:** 11 of 38.
  - 8 went through a facilitator, all Blocky402. AgentRouter also used x402.org as a fallback, and AutoVoyage and Hanvil also self-ran one.
  - 3 hand-rolled the flow. 5 more ran x402 on other chains.
  - Only AgentRouter and Carpool settled in HTS USDC; the rest used HBAR.
- **Agent Kit:** imported in 8, of which 5 were From Scratch. 4 more claimed it without importing it.
- **MCP:** 6 wrote their own MCP server. Hedera's hosted MCP server: 0.
- **Solidity deployed on Hedera EVM:** 9.
- **Other SDK languages:** Python 2, Go 1.

**Solo versus team.** About half had a single GitHub contributor: 21 of 40 in the per-project notes, 18 of 33 in a separate committer count. Solo winners include Carpool, Turnstile, Facture, NameGate, Hanvil and Scenario Engine, all at ETHOnline. A contributor count is not team size.

**Proof and presentation:**
- 22 of 34 READMEs link HashScan, and 18 include Hedera entity or transaction IDs.
- 15 of 34 give test commands or counts (Turnstile 570, Rialto 461, NameGate 194).
- Strong examples:
  - Carpool's evidence folder, with 61 independent checks and an open retraction of earlier figures.
  - Rialto's 13 scheduled calls executed unattended.
  - Pastel's measured run of 56 HCS messages and 6 atomic swaps.
  - YourTurn's per-flow transaction log.

### 3.3 What made them win (inferences, mostly from the winners' own documents)

- **Literal mapping to the track rubric.** PolyAgents copied the bonus list into its validation doc. Dead Men Tell Tales answered Hedera's weighted rubric section by section. YourTurn kept a requirement-by-requirement qualification matrix.
- **Native services carrying real weight.** cashmeifyoucan's custom fee was its business model. Dead Men Tell Tales used a schedule as its clock. Pastel's atomic HTS swap replaced an escrow contract.
- **On-chain evidence judges could check** without trusting the team.
- **Useful feedback and code returned to the sponsor.** AgentRouter filed 5 issues. Vouch reported that the Agent Kit audit hook swallows failures. Kickoff, Aivy Quorum and NameGate contributed plugins or PRs upstream.
- **The YourTurn team's postmortem lesson:** ask in the first hour which live Hedera state change a judge will actually see.
- **Judges were flexible at the edges.** ZoneProof kept a side Solidity contract and still won No Solidity. Ognef won No Solidity although its docs say it dropped that track. Nook won Tokenization although it marked that track "not targeted". These mismatches are not explained.

---

## 4. World winners in 2026

**World tracks by event:**

| Event | Tracks |
|---|---|
| Cannes | AgentKit $8k, World ID 4.0 $8k, MiniKit 2.0 $4k |
| NY | AgentKit $7.5k; World ID, Existing Projects, ProveKit at $2.5k each |
| Lisbon | AgentKit New Use Cases $8k; Selfie Check beta, Identity Check beta (plus Continuity versions) |
| ETHOnline | AgentKit Continuity $3.5k; Selfie Check $3.5k |
| Tokyo | World ID for Agents $7.5k; IDKit $5k; Continuity IDKit $2.5k |
| Mumbai | Agent Pass $5k open; IDKit $2.5k open; $5k Continuity-only |

Projects selecting World: 75, 54, 59, 108 and 121 across the five events. World's prize pool did not rise with that interest. It went $20k, $15k, $15k, $7k, $15k, then $12.5k at Mumbai, not a steady trend.

### 4.1 Idea clusters (one primary cluster each; Justify, TreasureHunt and Automator could not be read)

**C1. Per-human quotas, pricing or terms for agent traffic at an API, commerce or MCP gateway (7)**
- *AgentGate* (Cannes AgentKit 1st, 2): human-backed agents get 3 free calls; wallet-only bots pay HBAR per call.
- *Proof-of-Human Drops* (NY AgentKit 1st, 2): one raffle slot per human, entered from the web or through an AgentKit-signed MCP call.
- *Turing Swap* (Lisbon New Use Cases 3rd, solo): a swap opcode reads AgentBook on-chain to give human-backed flow a lower fee.
- *BookerBob* (Lisbon New Use Cases 2nd, 2): the human behind an agent changes who carries the risk, not the price.
- Also Groundtruth, hors-luma and Maneki.
- All of these rest on AgentKit, archived on Oct 20, 2026. Mumbai has no AgentKit track.

**C2. Agent ownership and authorization by human origin (5)**
- *HORS* (Lisbon New Use Cases 1st, solo): a per-function "same human" policy for MCP calls, stepping up to Selfie Check or Identity Check.
- *AgentRank* (NY AgentKit 3rd, solo): one human's fleet of agents collapses to one weighted voice in a trust score.
- *Novi Corpus* (won twice): a verified human guardian for an agent's legal entity.
- Also CaaS.

**C3. A fresh human checkpoint before an agent's irreversible action (4)**
- *Surety* (Tokyo World ID for Agents, 2): an insurance payout needs a fresh re-login by the same human who bought the policy. Failed checks leave the claim held and never paid.
- *Airlock* (Tokyo World ID for Agents, solo): confidential agent requests wait until a verified approver approves that exact payload hash. High-risk requests need two different humans.
- *Lifeline* (Tokyo World ID for Agents, solo): over-cap agent payments are held until a fresh World ID approval through the device flow.
- *Commitment Issues* (Lisbon Selfie Check 2nd, 3): a git signature is withheld until a live human passes Selfie Check bound to the diff hash.

**C4. One human, one account where money is paid out or credit is given (6)**
- HumanAttentionToken, Distro (NY World ID 2nd plus Finalist, solo), Vouch DeFi, Creance (ETHOnline Selfie Check, solo), ArcAsset, equitas (Cannes World ID 3rd). The nullifier is what makes their economics work.

**C5. Fair participation in markets, games and social spaces (6)**
- DIVE (Cannes MiniKit 1st), Joust, Justify, Void Tactics, Placed (Tokyo IDKit), Lortnoc Tahc.
- Prediction markets appear three times despite the Cannes rule against gambling. They were reframed as an oracle or as "conviction staking".

**C6. Humans at the physical or network edge (5)**
- pinch (NY World ID 1st), Hands Unchained (Lisbon 1st plus Finalist), BananaMesh (Lisbon Selfie Check 1st), TreasureHunt, VEIL VPN (Cannes World ID 4.0 1st).

**Smaller clusters:** Mini App personal finance (Genie, Human Bond); photo provenance (Pupille, Tokyo IDKit); ProveKit privacy (Aragorn, NY ProveKit 1st, which used no World ID).

### 4.2 How they built (35 readable repos)

- Cloud proof verification through the Developer Portal: 30 of 35.
- Nullifier as the anti-sybil key: about 28.
- Orb-level Proof of Human as the main credential: about 20.
- RP request signing on the backend: about 20.
- A signal binding context into the proof (a WireGuard key, a diff hash, a payload hash): at least 12.
- Legacy compatibility paths: 20 of the 30 IDKit users.
- AgentKit `lookupHuman`: 15 of 35.
- Per-human quotas: about 8.
- MiniKit commands: 5.
- Identity Check: 5.
- A written debrief or feedback file: about 15.

13 of 38 are marked solo in the per-project notes: Groundtruth, HumanAttentionToken, CaaS, Aragorn, AgentRank, Distro, Void Tactics, Turing Swap, HORS, hors-luma, Creance, Airlock, Lifeline. Maneki also showed one committer. Live deployments were common, but only 7 of 27 READMEs gave test counts.

### 4.3 What made them win (inferences)

- **In most wins World ID did a job beyond login.** It worked as a uniqueness gate on a payout, slot or account, or it changed the terms. The equitas note calls it "a real eligibility gate, not a login button". This is not universal: Aragorn used no World ID, and pinch's legacy Device-level check did not block the user.
- **Proofs were bound to context** through the signal, so they could not be reused elsewhere (VEIL, Airlock, Commitment Issues, Creance).
- **The credential choice was stated and argued.** Placed explained why Proof of Human rather than a passport. Pupille allowed one profile per human. Lortnoc used three presets.
- **Beta tracks rewarded concrete feedback.** BananaMesh wrote a friction table. Turing Swap timed its integration. Maneki found a real incompatibility between AgentKit's client and x402 2.25.
- **The denied path was shown.** Hands Unchained's demo opens on an HTTP 402 lock. Surety's held claims are never paid.
- **Designs moved through three stages over the year:** a verified human uses an app; then a human-backed agent gets different treatment; then, by Tokyo, a fresh human check arrives at the moment of a high-stakes agent action.

---

## 5. Hedera + World together

**The numbers** (hedera_winners_2026.md and the dual-selection analysis):
- 79 projects selected both sponsors across the four events where both ran.
- 13 of them won Hedera (16.5%, against a 10.0% Hedera baseline).
- 10 won World (12.7%, against a 10.8% World baseline).
- **Only 1 won both: DIVE** (Cannes, about 5 contributors, three sponsors).

If the two outcomes were independent, about 1.6 double wins would be expected. Selecting both did not lower either sponsor's odds, but winning both is rare by simple arithmetic.

**Winners that used both sponsors.** This list is non-exhaustive, and some of these projects used the other sponsor's components without selecting it in the showcase. Each was paid by one sponsor only, except DIVE:

| Project | Paid by | How it used the other sponsor |
|---|---|---|
| Nook, Mars, Kickoff, cashmeifyoucan, Provenance Chain, Mint & Chill, Pastel, Glassbox402, Ognef, Accrue, Turnstile, YourTurn 2.0 (Continuity); MilFi selected World (no repo) | Hedera | World ID showed a verified human behind an agent, enforced one-per-human (one offer, one auction seat, one freelancer), gated KYC, or priced human callers lower (Glassbox402 and Turnstile via Selfie Check; YourTurn 2.0 via AgentKit/AgentBook) |
| AgentGate, pinch, BookerBob, hors-luma, Hands Unchained, BananaMesh, Creance, equitas, Novi Corpus (ETHOnline) | World | Hedera was the settlement or logging rail: HBAR payments or bounties, Blocky402 x402, a scheduled pay-later transaction, HCS anchoring, an HTS eligibility NFT |
| DIVE | Both | Went deep on both: MiniKit, World ID and AgentKit for World; multi-agent payments, HCS commit-reveal, HTS payouts and scheduled transactions for Hedera |

**What this implies for a solo builder (observations, not plans):**
- Winners that used both mostly went deep on one sponsor and used the other as supporting infrastructure. The only double winner was a 5-person team.
- The Mumbai rules connect the two:
  - Hedera x402 requires at least one paid request with no human approving, and gives extra points for human approval above a set amount.
  - World Agent Pass requires a fresh verification at a protected action, plus a denied, expired or cancelled path where nothing happens.
  - So the autonomous paid request and the human-gated action must be different actions, or split by a threshold.
- Two sponsors means two qualification checklists, two debriefs or READMEs, and a settled transaction ID linked on HashScan. On the World side the event uses mocked proofs (see §7.3), so how identities behave under the mock is the open question.
- One checker mentioned a limit of 3 partner sponsors per project. This was not verified.
- **[post-event]** At Mumbai, several entries combined an Agent Pass step-up above a threshold with Hedera x402: EzPC and Bouncer, plus hedera-council-agent, which used IDKit rather than Agent Pass. Till, zowall and ShipLock were close neighbours. Paradigm's README says it won World Agent Pass 1st place: its agent pays alone over Hedera x402 up to 5 USDC and asks for Agent Pass approval above that. No prize results other than Paradigm's own claim were checked.

---

## 6. What Hedera built its SDKs for, and what it expects

### 6.1 Why Hedera builds these tools (stated reasons; inferences marked)

- **To be the settlement layer for AI-agent payments.** Hedera wrote its own x402 "exact" scheme and contributed it to the x402 repo (`specs/schemes/exact/scheme_exact_hedera.md`). Its docs cite about $0.0001 per HBAR transfer and $0.001 per stablecoin transfer (docs.hedera.com/solutions/ai/x402). Inference: every x402 settlement is a Hedera transaction whose fee the facilitator pays in HBAR, so payment volume becomes network demand.
- **To reach AI developers who don't write Solidity.** Agent Kit has adapters for LangChain, the Vercel AI SDK, Google ADK, ElizaOS and MCP, plus a Python edition. Agent Lab offers modes from no-code to full code. Inference: the No Solidity track serves the same goal of pushing native services (HTS/HCS/HSS), which set Hedera apart from generic EVM chains.
- **To make agents accountable through native services, especially HCS.** Agent Kit v4 ships an HCS audit-trail hook. Hedera's Davos framing stresses "accountability, integrity, and trust".
- **To make agents safe enough for enterprises.** The May 18 v4 blog describes hooks and policies as deterministic control. v4.1.0 (Aug 4) added pluggable signing for TEE, MPC, KMS, human approval and delegated payers. The hosted MCP server holds no keys.
- **To win institutional tokenization.** ATS covers Reg D / Reg S securities, corporate actions and Mass Payout. Stablecoin Studio covers KYC/AML flags and proof of reserve.
- **To make AI coding agents get Hedera right** (hedera-skills, scaffold-hbar, hedera-harness, llms.txt). The harness rule is that the harness, not the coding agent, decides whether a run passed. Hedera doc pages carry an "Agent Instructions" block; this research treated it as data and did not follow it.
- **To use hackathons and bounties as structured feedback.** The AI Agent Bounty made filing feedback mandatory, and maintainers turned that feedback into issues such as #1001, #1007 and #1080.

### 6.2 Product map

| Product | What it is for |
|---|---|
| Hiero SDKs (JS @hiero-ledger/sdk 2.90.1, Python 0.3.0, Java, Go) | Native accounts, HTS, HCS, HSS, Mirror Node |
| Hedera Agent Kit JS v4.1.1 (Oct 22) / Python 3.4.2 (Apr 22) | LLM tool layer: 10 core plugins, hooks/policies (only MaxRecipients and RejectTool built in), signing modes |
| x402 on Hedera (@x402/hedera, TypeScript only; 2.28.0 on Sep 29) | Per-request payments in HBAR or HTS tokens; the facilitator pays the fee |
| Facilitators | x402.org (testnet), Ax402, Blocky402 (testnet and mainnet), or self-run. Hedera's doc pages disagree on the list (see §10) |
| Hosted Network MCP server | Testnet only, non-custodial; the user's wallet signs; no spend policies |
| Agent Lab | Browser workspace for prototyping agents |
| Agent Accounts (early access) | Contract-enforced agent spend limits and allowlists, with pause and revoke. Partner testnet Q4 2026, mainnet target Q2 2027 (per a secondary source) |
| hedera-harness, hedera-skills, scaffold-hbar | Coding-agent loop, skills for AI coding tools, app starter |
| ATS v8 / Stablecoin Studio | Regulated securities and stablecoin issuance and lifecycle |
| HIP-1215 (Final) | Contracts can schedule any future call ("on-chain cron") |
| HCS-14 (Draft) / ERC-8004 | Agent identity (HCS-14 covers identity only). ERC-8004 identity and reputation registries are live on Hedera testnet |

### 6.3 What Hedera expects at Mumbai (source: mumbai_requirements_and_user.md, recovered copy)

**x402 "AI Agents That Pay" ($6.5k: 3k / 2k / 1.5k)**
- An x402-protected endpoint that settles on Hedera through a listed or self-run facilitator.
- An agent or client that finds it and completes a paid request end to end with no human approving.
- A README with a settled transaction ID, and a video of 5 minutes or less with a HashScan link.
- **Extra points:**
  - spending controls (budgets, per-merchant limits, allowlists, human approval above an amount);
  - HCS-14 or ERC-8004 identity and reputation;
  - an HCS topic used as a tamper-evident spend log;
  - A2A or ACP negotiation before payment;
  - settling in HTS USDC *or* splitting revenue with HTS custom fees (one either/or item);
  - recurring payments through Scheduled Transactions;
  - Agent Kit or Network MCP use.
- **Suggested categories:** pay-per-call APIs, agent marketplaces, metered MCP servers, budgeted research agents, micropaywalls, an open-source facilitator.

**"Tokenize Anything with Hedera Studios" ($5k: 2.5k / 1.5k / 1k):** ATS or Stablecoin Studio on testnet, with lifecycle operations shown.

**"No Solidity Allowed" ($2k: 2 × $1k):** at least two native services through the JS/TS or Python SDK. Extra points for Mirror Node use, creative HCS use, Agent Kit and security.

**Continuity ($1.5k):** not open to this builder.

### 6.4 Signals and how focus shifted

**Dated timeline:**
- **Q1 baseline:**
  - Hello Future Apex hackathon ($250k, five broad tracks: AI & Agents, DeFi & Tokenization, Sustainability, Open, Legacy Builders; winners announced May 12).
  - A $10k OpenClaw bounty at ETHDenver.
  - Python Agent Kit shipped in January.
  - x402 blog post, Feb 10.
- **Mar 26:** Agent Lab launched.
- **Apr 16:** Agent Kit v4.0.0. **May 18:** v4 blog on hooks and policies.
- **May 18 – Jun 21:** AI Agent Bounty. Weekly themes climbed from a basic agent to a policy-constrained payments agent, and the top weekly prize ($1,500) went to the policy week.
- **Jul 7:** Hosted MCP server and Agent Skills launched.
- **Jul 13–31:** x402 bounty (winners Aug 31).
- **Jul 27:** hedera-harness repo created.
- **Aug 4:** Agent Kit v4.1.0.
- **Sep–Oct:** Scaffold-HBAR template bounty. Sources give different end dates. It weighted "load-bearing" ecosystem integration at 35 of 100.
- **Oct 8:** Agent Accounts announced.
- **Oct 16:** an external MCP security review was filed as issues #1123–#1142.
- **Oct 22:** Agent Kit v4.1.1.

**Shift (inference from that sequence).** Early in the year the message was broad: "any AI plus Hedera". It narrowed to two things: agents that pay on their own within limits, with HCS accountability, and regulated lifecycle tokenization on Hedera's own Studios. Partner challenges (Naryo, Axelar) disappeared after Lisbon. Scheduling moved from a standalone track into an x402 extra-points item.

**x402 bounty winners (Aug 31).** At most 3 of the 5 clearly went beyond fixed per-request "exact" pricing: Tally (an "upto" ceiling), Pinout (metered sessions with on-chain refunds) and Qisma (an "exact-multi" atomic split). Mystic used the exact scheme with per-minute billing. Xorv's per-job quota resale is not described as a non-exact scheme.

### 6.5 Known limits (per Hedera's own docs and issues)

- **x402 on Hedera:**
  - Payments are per request only: no streaming, no multi-hop, no native privacy.
  - Facilitator concentration is a stated risk.
  - Only the "exact" scheme exists.
  - HTS tokens must be associated first. Under HIP-904, the first transfer to an unassociated account bills the payer for association: Carpool measured 0.674 HBAR versus 0.0134.
  - A payTo alias can trigger auto-account creation that the facilitator pays for. Each facilitator sets its own policy, the reference implementation rejects aliases by default, and a cost-policy proposal (x402#3008) is open.
  - Verify does not fully guarantee settle: the 2.18.0 changelog leaves paused, frozen and KYC state, custom fees and expiry out of scope.
  - Package versions are fragile: #1029 reports 2.19.0 failing against Blocky402.
- **Agent Kit:** policies are thin (#1001); audit hooks fail open; there is no x402 plugin (#943, #1007); Python lags JS (py#373); built-in EVM tools need an ECDSA operator key.
- **Hosted MCP:** testnet only, single-key accounts, no spend policies.
- **Scheduled transactions:** expiry of at most 62 days, run once, and only whitelisted transaction types can be scheduled.
- **ATS SDK:** no raw private-key signing (#1397), stale addresses in the docs, broken ESM build.
- **Stablecoin Studio:** transfer is not implemented in the Hedera adapters (#1477), and the ESM build is broken (#1459).

---

## 7. What World built its SDKs for, and what it expects

### 7.1 Why World builds these tools

- **Thesis (stated).** Agents now browse, call APIs and buy things, and services need to know whether a real person is behind a request. World splits trust into two questions: which agent is asking, and whether a human originated the action. Proof of Human answers the second (world.org blog, Oct 2).
- **Business model (stated).** World's "Simple Plan" post (June 2026) moves growth from token incentives to product use. Apps pay World ID fees, use stays free for people, and enterprise security is the nearest source of revenue.
- **Network (stated, plus inference).** About 18M people hold Proof of Human, with more than 475M presentations (Oct 18 post). Inference: each integration gives people a reason to verify, so SDK adoption feeds network growth.
- **Distribution through standard identity plumbing.** auth.world.org presents World ID as a normal OIDC/OAuth issuer using standards such as RFC 8628 device flow, RFC 9470 step-up and Cross App Access. Partners include Okta (Human Principal beta), Vercel (human-in-the-loop), Browserbase and Exa. Inference from the docs and partner pattern: this lets existing auth stacks plug World in without handling zero-knowledge proofs.
- **World ID 4.0 (Apr 17, stated)** added accounts, recovery, multiple keys, sessions, one-time nullifiers and an open authenticator SDK, framed as "human continuity".
- **Agent hosts as a channel (inference from docs and GitHub).** A benefits catalog listing lets agents discover perks for verified humans through a `get_benefits` tool. World's Maître demo plugin shows this.
- **Vertical push (stated):** enterprise (Zoom, Docusign); banking at Money20/20 on Oct 18 (human-bound approvals for ACH and wires, account recovery); consumer platforms; robots.

### 7.2 Product map

| Product | What it is for |
|---|---|
| auth.world.org issuer ("Agent Pass" / "World ID for Agents" / "Human continuity") | OIDC sign-in with a pairwise `sub` per sector; step-up (`max_age=0` or `prompt=login`, then check `auth_time` and `acr`); human-in-the-loop pauses; device flow for headless agents; federation into your own auth server; XAA (sandbox only); developer MCP |
| IDKit 4.x (JS/React/RN 4.6.0 Oct 21; Swift, Kotlin, Go; no Python) | Ask for a specific credential at a trust moment and verify it on the backend or on-chain. Uniqueness proofs, session proofs, signals, `require_user_presence` |
| Credentials | Proof of Human (Orb, highest assurance); Proof of Attributes (NFC passport); Selfie Check (medium assurance, `sybil_score`); Identity Check (preview, by contact) |
| @worldcoin/human-in-the-loop | Pauses a Vercel Workflow agent until a human approves. GitHub main switched to the IdP device flow on Oct 14; npm 0.2.1 (Apr 16) is still IDKit-based |
| AgentKit (beta) | x402 extension plus AgentBook registry. Repo marked deprecated and archived on Oct 20; docs and npm remained as of Oct 24 |
| MiniKit 2.x | Apps inside World App; no Mumbai track |
| On-chain verifiers (IDKit) | World Chain, Ethereum, Base, Optimism. Hedera is not listed. Agent Pass is OIDC and has no on-chain verifier on any chain |

### 7.3 What World expects at Mumbai

**World ID Agent Pass ($5k: 2.5k / 1.5k / 1k, open to From Scratch)**
- Integrate the official Agent Pass.
- Show the full journey: request, user completes, validated result, protected action.
- Show a denied, expired or cancelled path where the action does not run.
- Validate on a secure backend.
- Include a debrief: time to first success, friction, missing capability or docs, and the one improvement with the most impact.
- World says it is especially interested in agentic products, and wants an action that truly needs a human identity or approval layer, "not simply a login screen".
- **Mocked proofs.** The captured prize text says "We are mocking proofs now, so you don't need sandbox app anymore" and "Proofs are using fake identities" (req_recovered.md; hedera-world-explained.md line 96). auth.world.org's testing guide still describes the older route: a sandbox World ID app via iOS TestFlight from a World contact, with about 1 hour to issue an identity. No current doc explains how the mock works or whether `sub` stays stable under it. At Tokyo, which also used test identities, teams saw a new `sub` on every sign-in (Airlock) or in every browser (Lifeline). Confirm at kickoff. The TestFlight route is a fallback that needs lead time, not the expected path.

**Best Use of IDKit ($2.5k: 2 × $1.25k)**
- Verify on the server or on-chain.
- Show a success path and an alternative path.
- Include a debrief.
- Justify why the chosen credential is the proportionate one. World says it rewards "the best decision about which credential is needed and why", not the most credentials.
- In the recovered requirements, the "mocked proofs" note sits under Agent Pass, not IDKit. For IDKit, Selfie Check, `sybil_score` and presence results can only be shown through World's approval-gated Sandbox or the production World App, because the staging simulator cannot produce them.

**Continuity:** $2.5k per track, not open to this builder.

**Is "Agent Pass" the same thing as auth.world.org?**
- *Pre-event evidence:* the Mumbai prize page's Agent Pass links point to auth.world.org (captured prize text, cited in the W2 feasibility check). Tokyo's "World ID for Agents" winners all used sandbox.auth.world.org. As of Oct 24, worldcoin/developer-docs had an `agent-pass` section that was a hidden tab "until launch", and auth.world.org itself calls the product "Human continuity" and never says "Agent Pass".
- *Post-event evidence* **[post-event]:** the developer-docs `agent-pass/*.mdx` pages are generated from the auth.world.org IdP guides, and docs.world.org now redirects AgentKit "integrate" to `/agent-pass/quickstart` (added Nov 17).
- *Conclusion:* the link was strongly supported before the event and confirmed after it.

### 7.4 Engineering qualities World's own guides stress (inference: likely what judges probe)

- Bind each approval to the exact operation and its parameters.
- Consume it once, atomically.
- Check freshness when the action executes, not at the callback.
- Fail closed on cancellation, expiry, a different account or an unknown outcome.
- Validate only on the backend.
- Keep ID tokens and secrets out of the model's context.

The Mumbai qualification list matches World's step-up and human-in-the-loop guides almost one to one.

### 7.5 Known limits (per World docs, issues and winner debriefs)

- **No action context in World's own flow.** The issuer never sees or approves the business action, and the ID token is not a signed record of what was approved. `binding_message` and action terms are not supported, and there is no RAR or CIBA in discovery.
- **The device-flow docs conflict. Treat this as an open question to check, not a settled limit:**
  - The human-in-the-loop guide says the device flow "does not implement max_age or prompt".
  - The OIDC guide says device tokens omit `nonce`, and that an existing browser session can approve while "preserving that session's original auth_time".
  - The step-up guide says the device endpoint accepts `max_age`, `acr_values` and `claims`, that "prompt is not supported on device requests", and that device authentication "always requires fresh authentication".
  - **[post-event]** Paradigm used the device grant with `max_age=0`.
  - Whatever the docs say, checking `auth_time` against the attempt's start time is the safe approach.
- **Production and sandbox advertise different features.** As of Oct 24/25, production offered only the authorization-code and device grants and the `openid` scope. Sandbox adds refresh, token exchange, offline access, CIMD and XAA.
- **`acr` values have drifted.** On Oct 24/25 production listed only `.../acr/orb`. **[post-event]** On Nov 23 it listed `orb` and `orb-face`, and sandbox added `selfie` and `selfie-face`. All three Tokyo agent winners, and World's own human-in-the-loop main branch, check for `.../acr/orb-v3`.
- **Tokens.** Access tokens only reach UserInfo and last up to 5 minutes. There are no refresh tokens outside XAA. Revoking at the issuer does not revoke grants an app has already stored.
- **MCP.** Basic MCP OAuth support does not mean a client handles RFC 9470 or the device grant. XAA needs host support and a World review.
- **Test identities.** See §7.3. Mocked at the event per the prize text. Docs describe a TestFlight sandbox. Tokyo teams saw an unstable `sub`.
- **Nullifier confusion:**
  - Airlock's debrief: the docs call v4 nullifiers one-time-use, yet v4 verify returned `success:true` with a "nullifier reuse" message, so the app must block replays itself.
  - Lifeline's finding: a uniqueness proof works once per person per action, and the portal has no setting to raise that limit, which forced a redesign around sessions.
  - Related open design issues: world-id-protocol #747 (proving a link between a uniqueness proof and a session proof) and #890 (whether RP signatures should cover `session_id`).
  - Revocation and credential TTL are still at the design stage (#871).
- **IDKit churn.** Versions 4.4 to 4.6 all shipped in October. Session builders need `.constraints()`.

### 7.6 How focus shifted

- **Early year:** a crypto-native, x402-first agent story. AgentKit and AgentBook topped Cannes, and AgentKit tracks ran at NY, Lisbon and ETHOnline.
- **Tokyo:** introduced "World ID for Agents" on the OIDC issuer.
- **October:** human-in-the-loop moved to the IdP (Oct 14) and AgentKit was archived (Oct 20).
- **Mumbai:** offers only Agent Pass and IDKit.
- **Credential tracks** moved from "use World ID 4.0", to beta-testing Selfie Check and Identity Check, to "choose the proportionate credential". MiniKit and ProveKit dropped out.
- **Inference:** World appears to be moving to standard OIDC/OAuth. As of Oct 24 this was not formally announced: AgentKit docs were live and marketing still called it beta.

---

## 8. Where new work would add value (opportunity areas only)

**How these were checked.** Each candidate area went through two independent checks:
- **(a) A gap skeptic** asked whether the gap is really open. It searched for prior art and sponsor-shipped fixes, and treated "uncertain" as refuted.
- **(b) A feasibility and rules checker** asked whether the area can be addressed today, within the Mumbai rules, by one person in 36 hours.

**Status rule:**
- **Verified:** both checks passed.
- **Contested:** the checks disagreed.
- **Refuted:** both refuted it.
- **Unverified:** the checks did not run.

**Result:** Verified 0. Unverified 0. Contested 12. Refuted 2.

**The main finding: the gap skeptic refuted all 14 areas.** In all 12 contested cases, "contested" means the feasibility checker found the area feasible and on-rules (always with corrections), while the skeptic found it was *not an open gap*. Its recurring objections:
1. Strong prior work exists outside the ETHGlobal winner lists: Hedera's own bounties, open-source packages, non-winning submissions.
2. The sponsor has already shipped or documented the fix.
3. **[post-event]** Mumbai entries worked in the same space.

Corrected facts are used below.

### 8.1 Short answer: narrow gaps that survived the checks

These are capability gaps, not project proposals. Most are upstream-shaped, so they would show up as a PR, issue or debrief finding, and a sponsor may already be working on some of them. Mumbai has no tooling track, so on their own they would likely be judged as infrastructure rather than an application.

**Hedera**
1. **Completeness checking for Hedera-settled x402 payments.** No tool reconciles Mirror Node payment records against an HCS spend log to catch missing, duplicated or out-of-order entries. ARR-1 Level 3 "Reconciled" exists, but its reference product reconciles Base and Solana only. Every Hedera verifier found starts from a receipt. HCS-25's x402 collector scans Base only. (H2, H5)
2. **Hosted-facilitator support for allowance-funded and `transferExecutor` payments.** x402#3010 is open with 0 comments, and @x402/hedera 2.28.0 contains no `transferExecutor` code. (H1)
3. **Unknown-outcome handling in the TypeScript @x402/hedera facilitator.** `settle()` throws away the transaction ID on an error after submission. It never emits `settlement_pending` and has no replay cache. A Go port with this handling is in draft PR #3752. (H3)
4. **The x402 Hedera preflight checks only balance and token association,** not KYC, freeze or pause. KYC-gated Studio assets therefore fail at settle (verified in code). (H7)
5. **Stablecoin Studio:** transfer not implemented in the Hedera adapters (#1477), broken ESM build (#1459), and no published agent plugin (two exist on GitHub, none on npm). (H7)
6. **Python:** no x402-foundation Python Hedera mechanism, and no open-source Python Hedera facilitator found. (H6)
7. **Upto for Hedera is not merged upstream** (PR #2919 stalled), and the listed facilitators advertise only "exact". (H4)

**World**

8. **Action binding at World's issuer** (RAR / CIBA / `binding_message`). Only World can add this, and AgentLatch's Tokyo debrief already reported it. (W1)
9. **No shared World-IdP relying-party conformance or drift kit, and no first-party Python reference.** World's own human-in-the-loop main still pins `acr` `orb-v3`. (W7)
10. **No sample `sybil_score` threshold policy.** World leaves this to integrators on purpose. (W5)
11. **An end-to-end RFC 9470 401 challenge-and-retry on an MCP server against World IdP** was not found. Stock MCP hosts and the Python MCP SDK do not handle it. (W2)

**Both sponsors**

12. **Structured feedback is a recognized channel.**
    - Hedera turned bounty-feedback issues into backlog (#1001, #1007, #1080; label `bounty-feeback`), and winners like AgentRouter (5 filed issues) and Vouch (hook strict-mode request) were cited for it.
    - World requires a debrief at Mumbai, ran beta-feedback tracks at Lisbon and ETHOnline, and Maneki's debrief found a real AgentKit/x402 incompatibility.

### Verified

None.

### Contested: Hedera

#### H1. Spending limits that hold even if the agent misbehaves
- **Problem space.** Budgets, per-merchant caps, allowlists and step-up above a threshold, enforced where the agent's own code cannot bypass them.
- **Why Hedera values it:**
  - It is the first x402 extra-points item at Mumbai.
  - The v4 blog frames hooks and policies as deterministic control.
  - The top AI Bounty week was "Policy Agent".
  - Hedera productized the idea as Agent Accounts (early access).
  - The x402 spec added a `transferExecutor` method for spend-policy contracts on Sep 24.
- **Gap evidence, after corrections:**
  - **App-side controls already exist.** The x402 core client has `spendControls` (a $1 default cap per payment and an asset allowlist, but no running budget), a `PaymentPolicy` filter, and an `onBeforePaymentCreation` hook that can abort a payment. Agent Kit docs ship templates for threshold, allowlist, time-window and rate-limit policies. Built-in policies may land soon: #1001 was filed by a BlockyDevs engineer who is a top Agent Kit contributor, and #936 has an open PR (#1060).
  - **Without Solidity, the ledger itself can enforce only two things:** (a) a total budget, as the balance of a separately funded account; and (b) co-signing via a threshold key, which the 2.28.0 facilitator verifies. Per-merchant caps and allowlists in x402 exact must live in app, client or co-signer logic, or in contracts.
  - **Allowance-funded payments** fail with stock facilitators since @x402/hedera 2.25, because payer-signature verification became mandatory. AutoVoyage pinned 2.13.2 and self-hosted a facilitator to work around this.
- **What remains open:**
  - hosted-facilitator support for allowance-funded and `transferExecutor` payments (x402#3010);
  - an official Agent Kit recipe for an agent spending a session budget from an allowance (#923);
  - built-in spend policies (#1001), not shipped as of the checks.
- **How crowded.** The most crowded agent theme of 2026: about 19 mandate entries plus 9 pre-sign guards in the hand-tagging. AutoVoyage already combined allowance-funded spending, mandates and an HCS audit trail on this same x402 track and won. YourTurn 2.0 used Agent Kit policies plus a HIP-336 USDC allowance budget. Many public Week 5 Policy Agent repos exist, and Tally's author has a contract-enforced "upto" ceiling.
- **Risks:**
  - It overlaps with Agent Accounts, which also advertises extra approval before large amounts move.
  - A threshold key applies to every transaction on the account. That would break the "no human approving" path unless accounts are split or co-signing is automated.
  - Agent Kit has no x402 tool.
  - Agent Kit peer-requires @hiero-ledger/sdk ^2.86.2 while @x402/hedera pins 2.85.0, and duplicate SDK copies throw at runtime.
- **What the skeptic objected to.** App-side controls are shipped and documented, the narrow native version was already shown by a winner on the same track, and Hedera is building it as a product.

#### H2. Proving the spend log is complete and tied to each payment
- **Problem space.** An HCS log being present is not the same as it being complete. Every payment should be logged once, with nothing missing, duplicated or out of order, and each entry tied to its payment and request.
- **Why Hedera values it.**
  - The HCS spend log is a Mumbai extra point.
  - Agent Kit's hooks doc admits an agent may execute a transaction that was never logged.
  - Maintainer issue #642 (atomic hook transactions via a HIP-551 batch) is open.
  - Vouch asked for a strict mode.
- **Gap evidence, after corrections.**
  - Both Agent Kit audit hooks fail open. #1139 reports that a post-execution hook that throws drops a completed transaction's ID.
  - Making the payment and its log atomic *inside* x402 exact is impossible under the spec. The payload must be a bare TransferTransaction, and HIP-551 inner transactions need batch fields inside the body the client signs. AgentRanker's batch was a direct transfer, not x402.
  - Tying a payment to its request through the memo is already done: ProofBound402, hiero-x402, NOMOS, and Tally's `resourceHash`.
- **What remains open.** Reconciling Hedera-settled payments, read from the Mirror Node for a declared set of accounts, against the topic's sequence numbers and running hash. Every Hedera verifier found starts from a receipt, so none of them flags a payment that has no receipt.
- **How crowded.** A plain HCS log is the most crowded Hedera pattern. Completeness itself is already specified elsewhere:
  - ARR-1 (CC0, Sep 28) defines Level 3 "Reconciled". Its x402receipts reference anchors to Hedera mainnet through HCS-27, but reconciles Base and Solana only.
  - HCS-27 provides Merkle checkpoints with consistency proofs.
  - Hedera's x402 bounty rewarded Tally's receipt-audit CLI and Qisma's receipts.
  - Harness PR #58 prototyped detection of withheld records (closed, unmerged).
  - More than 30 Hedera x402 repos publish HCS receipts.
- **Risks.**
  - Hard to show in a 5-minute video unless a planted omission is caught live.
  - Mirror lag is 1–10 s.
  - Completeness is provable only for declared accounts.
  - The x402 part must be written in TypeScript.
- **What the skeptic objected to.** It is specified and shipped elsewhere (ARR-1, HCS-27), binding through the memo is solved, and what remains is porting a standard to a new chain.

#### H3. Knowing whether value moved: settlement certainty, safe retries, unknown outcomes
- **Problem space.** An autonomous payer that gets an ambiguous result may pay twice, or may report failure on a payment that actually settled.
- **Why Hedera values it.**
  - Qualification requires a settled transaction ID.
  - The exact spec says facilitators should check for replays.
  - The 2.18.0 changelog says verify-to-settle parity is incomplete.
  - The docs invite independent facilitators.
- **Gap evidence, after corrections.**
  - Hedera bounds the problem natively:
    - duplicate transaction IDs are rejected;
    - transactions are valid for at most 180 s;
    - receipts are free and kept for 3 minutes;
    - the client generates the transaction ID before settlement.
  - The facilitator waits for the consensus receipt, so Mirror lag mostly affects evidence and HashScan, not whether value moved.
  - x402 already ships a `payment-identifier` idempotency extension and a `settlement_pending` status for EVM/SVM. A Hedera port sits in Go draft PR #3752.
- **What remains open.**
  - The TS @x402/hedera facilitator's `settle()` turns any error after submission into an empty transaction ID with `transaction_failed`, and it has no replay cache.
  - No hosted Hedera facilitator advertises `payment-identifier`.
  - There is no official Hedera guide for unknown outcomes. The community .NET SDK has one.
  - Three Agent Kit bugs filed Oct 16 by one reviewer: #1132, #1124, #1139.
- **How crowded.**
  - About 10 winners hit this friction, and at least 5 Hedera winners built reconciliation (Carpool, Nook, Pastel, YourTurn, Alpha Dawg).
  - Carpool's MIT-licensed settler classifies outcomes as success, failed or unknown.
  - UltravioletaDAO/x402-rs, an Apache-2.0 Hedera facilitator not on Hedera's list, already runs durable, idempotent settlement with recovery on mainnet.
- **Risks.**
  - Low demo appeal unless faults are injected, and hosted facilitators cannot be fault-injected.
  - Blocky402's repo returns 404. Its testnet fee payer showed 48 INVALID_SIGNATURE failures up to about Sep 13, which fits Facture's finding that `/verify` did not check payer signatures. Whether this is fixed is unknown.
  - The Mumbai rules do not reward reconciliation specifically.
- **What the skeptic objected to.** The ledger, the x402 extensions and an open-source facilitator already cover it. What is left is small upstream PRs.

#### H4. Payment shapes beyond one fixed price per request
- **Problem space.** Metered or capped ("upto") payments, revenue splits, and recurring payments on Hedera.
- **Why Hedera values it.**
  - Two Mumbai extra-point bullets cover it: (a) HTS USDC *or* custom fees, and (b) recurring payments through Scheduled Transactions.
  - Three of Hedera's five x402 bounty winners went beyond exact pricing: Tally, Pinout and Qisma.
  - The docs list per-request-only as a current limit.
- **Gap evidence, after corrections.**
  - The merged spec and the official package offer only "exact" on Hedera, and so do the listed facilitators. A working Hedera upto still exists: npm `x402-hedera-upto` 0.1.0, a testnet proxy contract 0.0.9556979, and PR #2919, which uses a Solidity proxy.
  - USDC is not a gap. It has been the default asset in @x402/hedera since Aug 13.
  - Circle USDC has no fee-schedule key, so it can never carry a custom fee. That means "settle in USDC" and "split via custom fees" cannot use the same token.
  - The spec's custom-fee rejection applies only to `transferExecutor`. On the default path, custom-fee tokens pass: MeterX402 showed a live 2% split through Blocky402. Inference: a plain fractional fee quietly breaks the "exact amount" property.
  - The spec forbids wrapping the x402 payment in a ScheduleCreate. Recurring payments must therefore be a separate SDK flow, for example schedules pre-signed up to 62 days ahead (MeterX402, x402-work-receipts).
  - DIVE built a scheduled HBAR subscription at Cannes, but its x402 ran on Base.
- **What remains open.** Upstream standardisation: merging upto for Hedera, and listed facilitators supporting more than "exact".
- **How crowded.** Low among ETHGlobal Hedera winners. Moderate to high within Hedera's own bounty and among ETHOnline submissions.
- **Risks.**
  - Anything beyond "exact" needs a self-run facilitator.
  - Version regression with Blocky402 (#1029).
  - HIP-1215 recurrence needs Solidity, which conflicts with No Solidity.
  - Token association friction.
- **What the skeptic objected to.** Each shape already has a working Hedera implementation, several of them by prize winners.

#### H5. Agent identity and reputation, read before payment and updated after it
- **Problem space.** Agents paying agents need to know who they pay and whether that agent delivers. Reputation should reflect settled outcomes.
- **Why Hedera values it.**
  - Mumbai extra points for HCS-14 or ERC-8004 identity and for A2A or ACP negotiation.
  - DevRel issue #561.
  - A tutorial repo combining A2A, x402 and ERC-8004.
- **Gap evidence, after corrections.**
  - Official ERC-8004 Identity and Reputation registries have been live on Hedera testnet since Feb 13, so plain contract calls work with no Solidity. The DevRel tutorial uses an older interface and its own registry, so its version has drifted from the official one.
  - HCS-14 is a Draft and explicitly excludes reputation.
  - HCS-25 (in standards-sdk) already has x402 and ERC-8004-feedback adapters, but its x402 collector scans Base only.
  - Hashgraph Online's Registry Broker indexes agents across 14+ protocols.
  - ERC-8004 already has a `proofOfPayment` field meant for x402.
  - Carpool, a Hedera winner, accepts ratings only from buyers whose Hedera x402 purchase checks out on the Mirror Node. The ratings are off-chain and rate artifacts, not agents.
- **What remains open.** No example writes a Hedera-settled x402 payment into a standard, portable registry on Hedera. The search was not exhaustive.
- **How crowded.**
  - Identity over-indexes among winners: 22% of winners against 15% of projects.
  - 40+ repos combine ERC-8004, x402 and reputation across chains.
  - Close Hedera winners: AgentRanker, Mars, DIVE, AgentRouter, Kickoff.
- **Risks.**
  - Reputation cold start and self-dealing are hard to show credibly in 36 hours.
  - HCS-14 is a Draft.
  - The x402 package and standards-sdk are TypeScript only.
  - A one-time "verified human behind this agent" link does not meet World Agent Pass rules by itself.
- **What the skeptic objected to.** Discovery and payment-informed scoring exist, and a winner already closed the loop. What remains is porting to another chain.

#### H6. A Python path for agents that pay on Hedera
- **Problem space.** The official x402 Hedera mechanism is TypeScript only, so Python agent stacks write their own.
- **Why Hedera values it.** Hedera maintains Agent Kit Python and accepts Python on No Solidity. Parity epic py#373 and the porting issue #1080 are open.
- **Gap evidence, after corrections.**
  - **No official Python mechanism.** x402-foundation has no Python Hedera mechanism; Ax402's docs confirm this, and its own Python SDK pays only on EVM. The Go Hedera PR (#3752) is still a draft.
  - **Third-party options exist:**
    - uvd-x402-sdk on PyPI: native Hedera since 0.85.0 (Sep 17), USDC only, defaults to a facilitator that is not on Hedera's list.
    - TaskForge plugged a Hedera scheme into the official Python x402 client, using Blocky402.
    - HashA2A, siren and zerokey-mcp.
  - **A Python MCP server exists** in hedera-agent-kit-py (#170, January), even though the docs say "Coming Soon".
  - **x402 is not an Agent Kit parity item**, because JS Agent Kit has no x402 code either. The real parity gaps are hooks, policies and transaction strategies (py#373, py#339).
  - **Pinned dependency.** Agent Kit Python 3.4.2 hard-pins hiero-sdk-python 0.2.0, which serializes a single-node transaction, so there is no node failover.
- **What remains open.**
  - An official Python mechanism.
  - An open-source Python Hedera facilitator (none found).
  - HBAR payments in a maintained Python library.
  - Demonstrated interop with the listed facilitators.
- **How crowded.** Few winners: AgentRanker hand-rolled its own. Several non-winning submissions.
- **Risks.**
  - Low novelty, since a client is a small adapter.
  - Mumbai has no tooling track.
  - Dependency pins and version churn.
- **What the skeptic objected to.** The client path already exists through third parties. Inference: a Python path alone is unlikely to impress judges who score products.

#### H7. Lifecycle operations on Hedera's Studios
- **Problem space.** Regulated issuance and lifecycle operations run by servers or agents: KYC, freeze, wipe, pause, payouts, cash-in and proof of reserve on ATS or Stablecoin Studio.
- **Why Hedera values it.** The Mumbai tokenization track requires a Studio with lifecycle operations shown. At ETHOnline, Hedera asked for real enterprise finance, "not a demo token".
- **Gap evidence, after corrections.**
  - **Usage among the 40 winners:** Stablecoin Studio 0, Mass Payout 0, ATS 3 (all at ETHOnline, where ATS was required). Calling the Studios "avoided" is an inference, because no track required Stablecoin Studio.
  - **Headless ATS works.** The SDK has no raw-key signing (#1397) but supports AWS KMS, DFNS and Fireblocks. All 3 ATS winners drove ATS server-side through direct contract calls.
  - **Mass Payout** is a headless service, but its SDK is private and it needs DFNS, the full monorepo and Postgres.
  - **Stablecoin Studio** already has:
    - a private-key wallet, a CLI and a multisig backend;
    - the hashpilot MCP server on npm, which runs 18 Stablecoin Studio operations;
    - two Agent Kit plugins on GitHub, one from a Hedera PM and one from BlockyDevs. Neither is on npm.
  - **Mint & Chill** already ran agent-operated issuer compliance with a World ID gate.
- **What remains open.**
  - Stablecoin Studio transfer is not implemented (#1477).
  - The ESM build is broken (#1459). The CommonJS export may avoid this, but that is untested.
  - No published Stablecoin Studio agent plugin.
  - On-chain KYC through ATS's identity registry in agent tooling.
  - Mass Payout without DFNS.
  - The x402 Hedera preflight lacks KYC, freeze and pause checks.
- **How crowded.** The ATS credit/invoice/bond niche is crowded: 3 winners plus at least 11 other 2026 repos import ATS contracts. Debt took 7 of 9 Hedera tokenization-track wins.
- **Risks.**
  - ATS contracts 9.0.0 (PR #1410, Oct 19–21) has breaking changes, so addresses are likely to go stale.
  - About 7M gas and 7.9 ℏ per bond.
  - Hashio under-estimates gas.
  - Inside the EVM, HBAR has 8 decimals; at the relay it has 18.
  - Both Studios last released in June.
- **What the skeptic objected to.** Headless paths and agent tools already exist, and the original claim understated how crowded ATS is.

### Contested: World

#### W1. Binding a fresh human authentication to the exact agent operation it approves
- **Problem space.** OIDC proves who authenticated and when, not what they approved. Something has to bind the approval to one exact operation, consume it once, re-check freshness when it executes, and fail closed.
- **Why World values it.** It is the core of the Agent Pass track. World's human-in-the-loop guide says the issuer never receives or approves the business action. The banking launch sells human-bound approvals for wires.
- **Gap evidence, after corrections.**
  - The issuer has no action context: no RAR, no CIBA, no `binding_message`, and no action digest in the token. Discovery confirms this.
  - This is a documented design choice, and World's step-up guide gives the full recipe for doing the binding in the app.
  - World's human-in-the-loop main issues receipts bound to the action. They omit the approving `sub`, can be verified more than once within 5 minutes, and check `acr` against `orb-v3`. The npm release is still IDKit-based.
  - IDKit, unlike Agent Pass, can bind a payload through its signal.
- **What remains open.**
  - **Issuer side:** action context (RAR, CIBA or `binding_message`). Only World can add it, and it has already been reported.
  - **App side:** the official package's receipts omit the approving `sub` and pin `orb-v3`. Its IdP-based version is unreleased on npm.
- **How crowded.** The most crowded World area: Airlock, Surety and Lifeline at Tokyo, plus Commitment Issues, plus the non-winners AgentLatch, Meigi and Rebind. AgentLatch's Tokyo debrief already named the missing capability, with a CIBA `binding_message` as its top requested fix, and it did not win.
- **Risks.**
  - Crowding.
  - `acr` drift.
  - Uncertainty over how the event's mocked proofs behave, for example whether `sub` is stable. The TestFlight sandbox is only a fallback.
  - Device-flow tokens omit `nonce`, so binding there is a server-side mapping.
  - Callbacks must use exact HTTPS URLs.
  - Tension with Hedera's "no human approving" rule, which a threshold resolves.
- **What the skeptic objected to.** The pattern is documented, packaged, already prototyped, and already reported in a debrief.

#### W2. Agents reaching your own API or MCP server under a grant tied to a human
- **Problem space.** World access tokens only reach UserInfo. To gate your own API or MCP tools behind a human, your own auth server has to validate the World result and issue its own short-lived, scoped credential. Headless agents need the device flow. Step-up needs an RFC 9470 challenge and retry.
- **Why World values it.** The auth.world.org docs describe this pattern. World is "especially interested in agentic products". The IdP replaced AgentKit for this pattern (Oct 14 and Oct 20).
- **Gap evidence, after corrections.**
  - Tokyo winners already used the IdP (Surety). Tide called its flow "RFC 9470 step-up", but it did not issue a 401 challenge.
  - World documents federation and runs it itself: the Maître MCP server sits behind Supabase with World ID as the provider.
  - FastMCP's `OIDCProxy` (Python) federates to any OIDC issuer.
  - Production supports only the authorization-code and device grants. XAA is sandbox-only.
  - MCP hosts and the Python MCP SDK do not handle RFC 9470.
- **What remains open.** An end-to-end RFC 9470 401 challenge-and-retry on an MCP server against World IdP. XAA in production is not feasible at the event.
- **How crowded.** Not empty. Tokyo had entries here, and so did Mumbai **[post-event]**: Paradigm, Lore (a Python MCP gateway), Proofmark, Bouncer and others.
- **Risks.**
  - Running your own token-issuing layer is real work.
  - It needs a custom client.
  - Device codes last only 20 minutes.
  - It may read as infrastructure rather than an application.
- **What the skeptic objected to.** An official package, documented federation and an open-source proxy already exist, and many Mumbai entries did this.

#### W5. Choosing the proportionate credential, and graded assurance
- **Problem space.** Matching the credential to the risk of a specific trust moment: Proof of Human, a passport via NFC, Selfie Check with `sybil_score`, `require_user_presence`, or Identity Check.
- **Why World values it.** It is the IDKit track's judging criterion. The docs steer Selfie Check toward session proofs and `sybil_score`.
- **Gap evidence, after corrections.**
  - No 2026 winner used the 4.0 Selfie Check preset, Selfie Check sessions, or `sybil_score` as a decision input. These shipped Sep 2 – Oct 21, so the zero mostly reflects timing.
  - IC-Pay (Tokyo, non-winner) did use 4.0 Selfie Check sessions that required `sybil_score`.
  - IDKit natively supports `any()`, `all()` and `enumerate()` with priority fallback, presets with legacy fallback, and `require_user_presence`.
  - `sybil_score` is recalculated only at enrollment and renewal, so it signals at enrollment time, not per moment. Per-moment freshness comes from the session's camera check or the presence flag.
  - Adding presence on top of a Selfie Check session may count as credential stacking (inference).
  - The score bands are illustrative, not thresholds.
  - **[post-event]** A Python port of RP signing that matches World's test vectors now exists (Tessera, MIT, created Nov 5 at Mumbai).
- **What remains open.** No project branches on `sybil_score`, and World offers no sample threshold policy, on purpose.
- **How crowded.** IDKit is the most-used World surface (30 of 35 readable winners). Explaining the credential choice is already expected: Placed, Pupille, Lortnoc, and Tessera **[post-event]**.
- **Risks.**
  - The staging simulator cannot produce Selfie Check, `sybil_score` or presence results.
  - Sandbox access is approval-gated, and the mocked-proofs note covers Agent Pass, not IDKit.
  - Identity Check is preview-only.
  - Each user can hold one NFC credential.
  - A high-score branch can only be shown with fixtures.
- **What the skeptic objected to.** The gap is a timing artifact, the SDK already provides the mechanics, and the area misreads what `sybil_score` measures.

#### W6. Human-accountable thresholds on agent spending (Hedera x402 meets World step-up)
- **Problem space.** The point where autonomous per-request payments hand over to a fresh, accountable human approval above an amount.
- **Why World values it.** World sells human-bound approvals to banks, and quotes Vercel's view that verification should be saved for high-value actions. Separately, Hedera gives extra points for human approval above an amount, spending controls and an HCS log.
- **Gap evidence, after corrections.**
  - The cited agentkit-shopify-demo shows human-only discounts, not threshold approval, so the citation was wrong.
  - World's step-up doc already prescribes payment approval.
  - Existing tools already cover parts of this:
    - x402 has `spendControls` and an abortable hook.
    - Agent Kit has HCS audit hooks.
    - Fireblocks offers human-approval thresholds for x402.
    - An open-source Hedera x402 budget guard with HCS receipts existed by July.
  - Hedera has native ways to hold a payment: a scheduled transaction that needs a user signature, allowances, and threshold keys. Agent Pass has no on-chain verifier on any chain, so the missing Hedera verifier does not block anything.
  - A held payment cannot be pre-signed, because x402 payloads expire in about 120–180 s. It must be re-requested and re-signed after approval.
  - World does not sign the approval of the payment itself. That binding happens in the app.
- **What remains open.** No capability gap was found. The leftover items are debrief material:
  - World never signs the payment approval.
  - The device flow has the binding gap and the conflicting docs on freshness (§7.5).
  - Allowance-funded holds depend on H1's x402#3010.
- **How crowded.** Crowded across sponsors. **[post-event]** EzPC, Bouncer and hedera-council-agent did exactly this combination at Mumbai. Paradigm (World Agent Pass 1st, per its README) used a 5 USDC autonomy threshold.
- **Risks.**
  - Two qualification lists.
  - Direct comparison with Lifeline.
  - x402 is TypeScript-only.
  - The facilitator list has changed.
  - Portal registration can fail with `account_not_eligible`.
  - Confirm how the mocked proofs work at kickoff.
- **What the skeptic objected to.** It combines existing, documented primitives, and Mumbai entries filled the combination.

#### W7. Relying-party correctness beyond the TypeScript/Vercel path (Python, failure paths, drift)
- **Problem space.** Correct validation outside the official TS/Vercel examples, systematic testing of failure paths, and keeping up with drift between docs, packages, sandbox and production.
- **Why World values it.** Both tracks require a debrief. The testing guide lists the failure checks and recommends local signed fixtures.
- **Gap evidence, after corrections.**
  - Agent Pass is plain OIDC, so any OIDC library works (Authlib, PyJWT and others).
  - IDKit RP signing has a language-neutral spec, test vectors and a Go SDK.
  - Generic relying-party conformance tooling exists: OpenID Foundation tests, mock OIDC servers, World's OAuth Playground, and the developer MCP's "Debug sign-in".
  - Python World relying parties existed before Oct 24 (mantis and agents-list, Sep 26). More appeared at Mumbai **[post-event]**: Parable, Lore, Tessera, and a fake issuer in ACR.
  - Drift that is still real:
    - World's own human-in-the-loop main branch and its mock IdP use `acr` `orb-v3`, which discovery does not list.
    - npm 0.2.1 is IDKit-based while main uses the IdP.
    - Refresh, token exchange, CIMD and XAA exist only in sandbox.
  - On Oct 24 the docs.world.org human-in-the-loop page was IDKit-based. **[post-event]** By Nov 23 it was generated from the IdP step-up guide.
- **What remains open.** No shared conformance or drift kit specific to the World IdP, and no first-party Python reference. Parable's Mumbai debrief **[post-event]** asked for exactly that.
- **How crowded.** Many teams wrote their own validators by hand. This is not a standalone qualifying entry, because both tracks reward an application.
- **Risks.**
  - Judges may score tooling lower.
  - Drift findings may be fixed before the event and go stale.
  - Python signing pitfalls, such as Keccak-256 versus SHA3.
- **What the skeptic objected to.** Generic and World-provided tooling covers most of this, and Python relying parties are already common.

### Unverified

None. Every check ran.

### Refuted (briefly)

- **W3. Carrying "a human originated this" across chains of delegating agents.**
  - World's XAA already defines a portable assertion from agent host to app: a World-signed ID-JAG per target app, carrying a pairwise `sub` and the original `auth_time`, `acr` and `amr`, valid 5 minutes. It is sandbox-only and gated by World review.
  - Chains of more than one hop are covered by Agent Passport System, signet and IETF drafts.
  - World's own WIP-104 (Final) adds proving-only authenticators for delegating proof generation to agents. WIP-106 (Draft) lists delegated tokens for agents as future work.
  - Prototypes already exist: HORS and A2A before the event, and Mandate and the mppx World attestation extension **[post-event]**.
  - World's docs say a new downstream token does not prove fresh authentication, so carried origin earns no Agent Pass qualification credit.
- **W4. Human continuity over time** (reputation, lasting bans, recovery keyed on the pairwise `sub`).
  - The `sub` is documented as stable across sign-ins, devices and agent flows within a sector. Recovery is therefore a lookup, and bans and reputation are app data keyed on (`iss`, `sub`).
  - IDKit "session plus uniqueness" shipped and was documented on Oct 20–21. That is the recipe Lifeline asked for.
  - The cited issues were misread: #871 is about issuer revocation, and #189 is about World's own Recovery Agent.
  - Rebind (Tokyo) already built revoke-and-rebind, and Lifeline continued at Mumbai **[post-event]**.
  - With mocked event identities, the cross-device success path may not be demonstrable. Tokyo's test environment issued a new `sub` per sign-in or per browser.
  - Recovery on its own reads as a login screen, which the track excludes.

---

## 9. Underused SDK features and recurring friction

### Hedera: underused (out of 38 readable winners)

- **MCP:** Hosted Network MCP server 0. Six winners wrote their own instead.
- **Agent Kit v4 controls:**
  - Policies and hooks: 1 From Scratch (Vouch), plus YourTurn.
  - Built-in policies: 0.
  - Pluggable signing modes (`CUSTOM_*`): 0.
  - `RETURN_BYTES`: 1.
- **x402 settlement:**
  - HTS USDC: 2 of 8 facilitator-based winners.
  - Ax402 facilitator: 0. All 8 relied on Blocky402.
- **HTS custom fees used to split x402 revenue:** 0.
- **Scheduled transactions for recurring payments combined with Hedera-settled x402:** 0. DIVE built a scheduled HBAR subscription that bypassed its x402 gate, which ran on Base.
- **HIP features:** HIP-551 batch 1, HIP-336 allowances 3, HIP-991 paid topics 0. HFS: 2.
- **Agent identity:** HCS-14 via the official standards-sdk 0. ERC-8004 registry deployed on Hedera 1. Live A2A 1 (Continuity).
- **Tokenization Studios:** Stablecoin Studio 0, ATS 3, ATS Mass Payout 0.
- **Python:** Python SDK 2. Official Python x402 on Hedera 0, because none exists.
- **Developer tooling:** Agent Lab 0, Scaffold-HBAR 1, Hedera skills 2.
- **Keys and signing:** threshold keys or key lists 5, native Ledger signing 1.

### Hedera: recurring friction

- **Mirror Node lag and eventual consistency (about 10).** Projects added waits of 2–6 s, retries and "reconciling" states. YourTurn asked for an official pattern.
- **Key type and format confusion (8):** ED25519 versus ECDSA, DER versus hex. Silent wrong-key parsing leads to INVALID_SIGNATURE. The x402 Hedera signer expects ECDSA.
- **x402-on-Hedera rough edges (7):**
  - Version pins (AutoVoyage pinned 2.13.2).
  - Blocky402 `/verify` did not check payer signatures (Facture, September), and its repo returns 404.
  - A self-payment that nets to zero is rejected.
  - The payment does not commit to a URL.
  - Header names changed between versions.
- **Scheduled-transaction limits (6):** a 62-day maximum, one scheduled call per transaction, a lagging `block.timestamp`, the whitelist (`SCHEDULED_TRANSACTION_NOT_IN_WHITELIST`), and `SCHEDULE_EXPIRY_IS_BUSY`.
- **HTS mechanics (about 6):**
  - A fractional fee reverted with INVALID_ACCOUNT_ID.
  - A custom-fee token costs about 40 ℏ to create.
  - Association is billed to the payer under HIP-904, and the faucet silently refuses unassociated accounts.
  - NFT metadata is capped at 100 bytes.
  - There are no native soulbound tokens.
- **EVM relay quirks (5):** PUSH0 is rejected; HBAR has 8 decimals inside the EVM but 18 at the relay; Hashio under-estimates gas.
- **SDK split and version drift:** mixing @hashgraph and @hiero-ledger packages; Agent Kit pins the legacy SDK.
- **Agent Kit gaps:** the audit hook swallows failures; there is no KeyList support in account creation; upstream plugin PRs are unmerged.
- **Two transaction-ID formats,** and HashScan returns 404 to curl.
- **HCS limits:** no end-of-replay signal, 1,024-byte chunks, paging.
- **Running out of testnet HBAR:** Pastel drained its account twice, and AgentRouter went from 1,000 to about 315 ℏ.
- **Local development:** hiero-local-node needs about 50 s and 3.8 GB and is deprecated.
- **ATS cost and friction:** no batch issuance; an orphaned control list silently blocks transfers.

### World: underused

- **auth.world.org issuer:** used by 3 of 38 winners, all at Tokyo.
  - Device flow: 1.
  - Strict `max_age=0`: 1.
  - Essential `acr` via the `claims` parameter: 0.
  - Face Auth and passkey assurance classes: 0.
  - RFC 9470 challenge and retry: 0.
  - Federation: 0 confirmed.
  - XAA: 0.
  - Benefit catalog: 0.
  - `sub`-based reputation: 1 (Lifeline). Recovery: 0.
- **@worldcoin/human-in-the-loop wired into code:** 0.
- **IDKit sessions:**
  - Session proofs: 1.
  - Session plus uniqueness: 0. It shipped Oct 21, after every 2026 event.
- **Credentials:**
  - 4.0 Selfie Check with `sybil_score` used in a decision: 0.
  - `require_user_presence`: 1.
  - Passport via NFC: 2.
  - On-chain 4.0 verifier: 2.
- **Server SDKs other than JS/TS:** Swift 2, hand-written Rust 1, Go/Kotlin/React Native 0. Python does not exist.
- **Invite-code mode:** 0.

### World: recurring friction

- **Protocol version churn, v2/v3/v4 (about 10).** Legacy fallbacks were needed for on-chain verification and for the simulator.
- **Under-documented verify response and errors (about 8).** Builders had to work out where the nullifier and `signal_hash` sit, got generic `invalid_proof` errors, and hit casing mismatches.
- **Nullifier semantics (about 8):**
  - Docs say one-time-use, yet reuse returned success (Airlock).
  - A uniqueness proof works once per person per action (Lifeline).
  - Two actions give two nullifiers (Creance).
  - The simulator returned the same nullifier for every identity (Placed).
- **Sandbox, staging and simulator gaps (about 12):**
  - The staging token was discoverable only through the Portal MCP.
  - The simulator cannot produce Selfie Check and rejects extension origins.
  - A new `sub` per sign-in or per browser.
  - No sandbox AgentBook.
- **WASM and packaging failures (about 10).** Builds broke in Node, Vite, bun and from the CDN. IDKit 4.4.0 replaced WASM with portable JS on Oct 3; whether that fixes these is unverified.
- **AgentKit friction (about 14):**
  - Registration needs an Orb and World App, and has no headless path.
  - Docs disagree on Base versus World Chain.
  - SIWE domain and port quirks.
  - The client handles only 402 and was incompatible with x402 2.25.
  - Storage is in-memory only.
  - Now deprecated.
- **Agent Pass specifically:** no operation context on the approval screen (the top request from both Airlock and Lifeline), no stable sandbox `sub`, and guides that sit behind the MCP endpoint.
- **Drift since Tokyo:** the `orb-v3` versus `orb` `acr` mismatch, the npm human-in-the-loop package lagging GitHub main, and World's pages disagreeing on device-flow freshness.
- **Docs discoverability:** repeated requests for a single page of v4 prerequisites and one end-to-end staging example.

---

## 10. Method and limits

**Data sources**
- **Landscape files:** `landscape_2026.md`, `hedera_winners_2026.md`, `world_winners_2026.md` and `mumbai_requirements_and_user.md`, originally under the session scratchpad's `research2026/` folder.
- **Winner repos:** read with the GitHub CLI, read-only. Nothing was run.
- **Sponsor material:** docs, blogs, issues, PRs, npm and PyPI registries, and live OIDC discovery documents.
- **Secondary sources:** Genfinity (ETHOnline track text), ChainCatcher (Agent Accounts timeline), Decrypt and WinBuzzer (World banking).
- **Not fetched:** ethglobal.com, per instructions. The ETHOnline phrase "actual services you can pay for" came only from a search snippet.

**File availability when this report was assembled**
- These no longer exist:
  - `/private/tmp/claude-501/-Users-solai-Documents-ETH-Global-Mumbai/0bef6405-f8a3-4813-9a3d-21164541e177/scratchpad/research2026/`
  - `/private/tmp/claude-501/-Users-solai-Documents-ETH-Global-Mumbai/0bef6405-f8a3-4813-9a3d-21164541e177/scratchpad/scripts/calc.py`
  - `/private/tmp/claude-501/-Users-solai-Documents-ETH-Global-Mumbai/0bef6405-f8a3-4813-9a3d-21164541e177/scratchpad/scripts/kw.py`
  - `/private/tmp/claude-501/-Users-solai-Documents-ETH-Global-Mumbai/0bef6405-f8a3-4813-9a3d-21164541e177/scratchpad/tags.tsv`
- The numbers here come from summaries computed earlier in the workflow, and they could not be re-run.
- The Mumbai requirements were recovered from the session transcript into `/private/tmp/claude-501/-Users-solai-Documents-ETH-Global-Mumbai/0bef6405-f8a3-4813-9a3d-21164541e177/scratchpad/req_recovered.md`. They match `/Users/solai/Documents/ETH_Global_Mumbai/hackathon-kit/research/hedera-world-explained.md`.

**Keyword tagging caveats**
- Themes come from regex over titles and taglines only, and a project can carry several labels.
- Source percentages are rounded, so small themes have wide ranges.
- The agent-authority cluster is undercounted by about 2.2x.
- Figures "outside the skewed events" and for the "second half" were rebuilt from rounded per-event numbers weighted by counts. The per-event cells marked with \* in §2.1 are derived the same way.
- Hand-tagged cluster counts are judgement calls (±2). Two different tagging passes give different cluster totals: 11 versus 9 for Hedera cash-flow/debt wins.
- Cannes and NY appear only through their Hedera and World winners, so comparisons of early versus late events are directional.
- Winner over-indexing mostly reflects which tracks sponsors funded. Mumbai's track mix differs.

**Repos that changed after their events**
- Turnstile was pushed until Oct 22, and Surety until Oct 6.
- YourTurn has 80+ branches.
- Alpha Dawg, PolyAgents and Proof of Plate were reworked.
- cashmeifyoucan rewrote its README after winning, and Hanvil was updated after its win.
- Genie and Void Tactics kept changing into July and October.
- The HORS link now resolves to a newer repo; the Lisbon code is in HORS-mvp.
- Event-time commits were used where possible, but READMEs may show more evidence than judges saw.

**Repos that could not be read**
- Azimuth (404), MilFi (no repo), Justify (404), TreasureHunt (404), Automator (404).
- Some READMEs could not be read in the second pass: Folio, Joust, Genie.
- Scenario Engine is a PR, not a repo.

**Other limits**
- A GitHub contributor count is not team size.
- A prize badge does not distinguish 1st place from a small prize.
- "Not described" means absent from the summaries, not verified absent from the code.
- The dual-sponsor analysis rests on small numbers (13, 10, 1).
- Per-selector odds for Mumbai were not computed.

**Not checked**
- Live demos, or whether any code actually works. Nothing was executed.
- Whether one project may claim both World tracks.
- The partner-sponsor cap.
- How World's "mocked proofs" work at the event, and whether `sub` is stable under them.
- Whether Blocky402 fixed its signature check.
- Whether HIP-1195 hooks are live on the Hedera network.
- Mumbai prize results beyond Paradigm's own README claim.

**Inconsistencies flagged rather than resolved**
- **Hedera facilitator lists differ by page and date.** Aug/Sep docs list x402.org, Ax402 and Blocky402. **[post-event]** A Nov 23 fetch listed x402.org, Launa and Blocky402. The x402 index page names only Blocky402.
- **World production `acr` values changed** between Oct 24/25 (`orb` only) and Nov 23 (`orb`, `orb-face`).
- **World device-flow docs disagree** on `max_age` support and freshness (§7.5).
- **World's test identities.** The Mumbai prize text says proofs are mocked and the sandbox app is not needed, while the testing guide still describes the TestFlight sandbox.
- **Agent Accounts dates.** The page was published Aug 5 and updated Oct 16; the announcement is dated Oct 8.

**Date mismatch.** The task assumes Oct 24, 2026, but the environment clock and live headers read Nov 23, 2026. The skeptic's evidence includes Mumbai-era repos and docs, marked **[post-event]**. Several contested and refuted outcomes partly depend on that hindsight. On Oct 24 the prior-work picture would have been thinner, mainly for World areas W2 and W6 and Hedera area H1.

**Handling of untrusted content**
- All repo, website and doc text was treated as data.
- Hedera doc pages contain an "Agent Instructions" block aimed at AI tools; it was not followed.
- A hedera-harness issue (#83) contains a third party's personal contact details, which are not reproduced here.
- Statements marked "inference" are interpretation, not facts from the data.
