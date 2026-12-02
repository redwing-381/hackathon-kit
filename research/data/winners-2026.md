# 2026 Hedera and World prize winners: per-project breakdowns

Exported Dec 2, 2026 from the research run behind `../hedera-world-2026-analysis.md`. Winner lists come from ethglobal.com showcase pages (collected Oct 24, 2026). Each repo was read with the GitHub CLI and never run. Some repos changed after their event, so a README may describe a later state. "Why it likely won" is an inference, not a judge's statement.

Events: Cannes (Apr), New York (Jun), Lisbon (Jul), ETHOnline (Sep, online), Tokyo (Sep). Hedera did not sponsor Tokyo.

## Hedera (40)

### 1. AudiThor (cannes2026)
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/KronoScan/AudiThor
- **Idea:** LLM audit agents scan code while a per-audit escrow streams HBAR to them every ~7s. Every payment and finding is logged to an HCS topic, and unused HBAR is refunded.
- **Problem:** Flat-fee code security audits charge the same whatever the work involved, and clients cannot see that payment matches effort or findings.
- **For:** B2B: teams that need code or contract audits, and audit firms that want to offer their own tools or models pay-per-use.
- **SDK features used:** @hashgraph/sdk directly (no Hedera Agent Kit, although the spec planned HederaLangchainToolkit): src/lib/hedera.ts, HBAR TransferTransaction micro-payment loop from escrow to agents: src/lib/payment-stream.ts, AccountCreateTransaction for a per-audit escrow account, plus refund: src/lib/hedera.ts, HCS topics: one audit-log topic per audit (TopicCreate/TopicMessageSubmit): src/lib/hcs.ts, x402: only an 'x402-style' pattern built by hand, with no facilitator (README and docs/superpowers/specs/2026-04-05-kronos-design.md). The README says HTS, but the code moves HBAR.
- **Other sponsors:** Uniswap (Trade API swap to USDC), Chainlink (CRE workflow + Confidential HTTP)
- **Team:** 2 GitHub contributors; the design spec says '8 hours, 3 people'
- **Proof and presentation:** A live dashboard shows findings and the cost ticker over SSE. Each audit creates a public HCS topic that can be checked on HashScan. There is an integration script (scripts/test-hedera.ts) and spec/plan docs under docs/superpowers. No video link was found in the README.
- **Friction they reported:** No feedback file. The design spec says the 'x402-style pattern (manual, since x402 doesn't natively support Hedera yet)' was needed (April 2026). The team planned to use Hedera Agent Kit but shipped raw SDK calls.
- **Why it likely won (inference):** Inference: the track required SDK only, no Solidity, and at least 2 native services, with a bonus for creative HCS use (their spec quotes this). AudiThor shipped SDK-only HBAR streaming, escrow account creation and per-audit HCS logs, with a clear pay-for-actual-work story that can be checked on HashScan.

### 2. Folio (cannes2026)
- **Prize:** Hedera - Tokenization on Hedera
- **Repo:** https://github.com/zalatar242/folio
- **Idea:** Brokerage shares are mirrored as HTS tokens and locked as collateral under a zero-cost options collar, giving a 0% USDC credit line that can be spent on a virtual card.
- **Problem:** Brokerage holdings are hard to spend: selling triggers capital-gains tax, and margin loans cost 7–12% and need large minimum balances.
- **For:** Retail stockholders who want liquidity without selling, served through a neobank-style UX with no crypto knowledge needed.
- **SDK features used:** HTS fungible equity and USDC-TEST tokens with CustomFractionalFee (0.5%), KYC key and freeze-by-default: src/lib/hedera.ts, HTS NFT 'Spend Notes' collection, with IPFS metadata holding the collar parameters: src/lib/hedera.ts, HCS topic as an audit trail for spends, repayments and settlements: src/lib/hedera.ts, Account creation, token association, KYC grant/revoke, freeze/unfreeze, Mirror Node REST for transaction and HCS history: src/lib/mirror-node.ts, Hedera Agent Kit v3.8.2 HederaAIToolkit with the Vercel AI SDK and a scoped tool list: src/lib/hedera-agent.ts, Non-custodial signing: unsigned tx bytes prepared on the server, signed by the client, co-signed by the operator (README)
- **Other sponsors:** Chainlink (CRE, Data Streams, Confidential HTTP, CollarOracle on Base Sepolia), Dynamic (email OTP, MPC server wallets), Plaid, Lithic, Pinata
- **Team:** Solo (README: 'Solo build... 36 hours'). The contributors are sree-sanak plus an AI co-author account 'claude', with about 250 commits. (solo)
- **Proof and presentation:** The README embeds a demo video (also at public/folio_demo.mp4) and links a live Vercel demo and the CollarOracle on BaseScan. It also has a versioned CHANGELOG, Jest tests, a CI workflow, and a one-command CRE simulation script for judges (chainlink/simulate.sh).
- **Friction they reported:** A code comment notes an '@hashgraph/sdk version mismatch between project and hedera-agent-kit bundle' that needs a type cast. CHANGELOG 0.2.9.0 says the team 'Replaced multi-step agentic LLM pre-flight with direct Hedera SDK balance check (5-10s down to ~200ms)'.
- **Why it likely won (inference):** Inference: it tokenizes a real asset class (equities) on HTS using native compliance controls (KYC, freeze, custom fees) and NFTs for each position. The UX is polished and hides the chain entirely, and the build is unusually complete for a solo project.

### 3. NAR _ NET (cannes2026)
- **Prize:** Hedera - ioBuilders Naryo Builder Challenge 1st place
- **Repo:** https://github.com/kevinstubbs/french-hedera-ethglobal-cannes-2026
- **Idea:** A metered Go control plane where agents pay per action over x402 for short-lived, Naryo-backed event pipelines. It keeps a prepaid ledger, bills per second and writes an audit trail to HCS.
- **Problem:** Agents that need on-chain event data from several chains have to run or subscribe to indexers on fixed plans. There is no on-demand, metered access.
- **For:** Autonomous agents and developers that consume multi-chain event feeds. Human operators configure pipelines through MCP.
- **SDK features used:** Naryo: live Configuration API client (internal/naryo/*), a Docker cluster (deploy/naryo-verify), and a Hedera node that reads the mirror, HCS topics: audit envelope plus periodic billing_summary messages (internal/hcs/*), Hiero Go SDK v2.77 TransactionRecordQuery to verify HBAR/HTS top-up deposits by memo (internal/hedera/live_client.go), Mirror Node (as the data source for Naryo's Hedera node) and hedera-local-node, x402: Coinbase default facilitator on Base Sepolia USDC (internal/config/x402.go). This is not on Hedera., Custom MCP server built with the Go modelcontextprotocol SDK (internal/mcp). This is not the Hedera Network MCP., hedera-agent-kit is listed in agents/trading-signal/package.json but never imported
- **Other sponsors:** Coinbase x402 / Base Sepolia (infrastructure only, no sponsor prize)
- **Team:** 1 contributor (Kevin Stubbs), 12 commits (solo)
- **Proof and presentation:** The README links HashScan for the audit and test-activity topics and BaseScan for the agent and service wallets. There is an e2e pipeline script, Go and vitest tests in CI, a Storybook dashboard, a Python Naryo verification script and a demo HCS activity generator.
- **Friction they reported:** docs/NARYO_VERIFY.md says 'Public Hedera testnet can still hit mirror/schema mismatches (e.g. newer tx types) on some Naryo builds', so the team used hedera-local-node. It also reports a Naryo NullPointerException when node updates run before broadcasters, and mirror indexing lag on the local node.
- **Why it likely won (inference):** Inference: it uses Naryo as a live, programmable data plane through its Configuration API rather than a static config. It covers more than one chain (Base plus Hedera), has a new economic model (agent-paid, short-lived pipelines) and an unusually large test suite for a solo build.

### 4. Finvoice (cannes2026)
- **Prize:** Hedera - Tokenization on Hedera
- **Repo:** https://github.com/sairammr/finvoice
- **Idea:** The debtor approves an invoice through a PDF link, an AI scores its credit risk inside a Flare TEE, and only the grade and yield are minted as a Hedera attestation NFT that funders buy into.
- **Problem:** SMBs with unpaid invoices cannot factor them without exposing debtor identities and customer relationships. Existing tokenization often happens without the debtor's consent.
- **For:** SMB suppliers; debtors, who approve without a wallet; and funders who want invoice yield.
- **SDK features used:** HTS NFTs: Attestation and Receipt collections; mint, burn at settlement, associate, NftInfo/TokenInfo queries (src/lib/hedera.ts), HCS topics as an encrypted, event-sourced database replayed into memory at startup with TopicMessageQuery (src/lib/hcs-store.ts), HBAR transfers for funding and settlement, ED25519 keys reused for ECIES encryption of debtor PII (src/lib/crypto.ts); no Solidity on Hedera
- **Other sponsors:** Flare (TEE extension + InvoiceInstructionSender.sol on Coston2), Dynamic
- **Team:** 2 contributors (PhiloTheePhilix 74 commits, sairammr 16); the PRD says 'Team: 3-4'
- **Proof and presentation:** The README tables list the deployed Flare contract, the TEE extension ID, and the HashScan IDs of the NFT collections and HCS topics. There is also a /pitch page, a judge Q&A in QA.md and an E2E test script.
- **Friction they reported:** No feedback file. The HCS replay treats '5s of no messages' as the end of replay. That suggests TopicMessageQuery gives no end-of-stream signal (inference). A late commit fixed the 'TopicMessageQuery.subscribe args' after the team swapped Supabase for HCS storage. prd.md was first written for a different privacy chain, so the team pivoted mid-event (inference).
- **Why it likely won (inference):** Inference: a real RWA (invoices) has its whole lifecycle (mint, fund, burn) handled with the HTS SDK. It adds a privacy-preserving disclosure model and uses HCS as the app database, which fits the track's emphasis on tokenization with compliance and privacy.

### 5. Provenance Chain (cannes2026)
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/robdgs/ETHGlobalCannes2026
- **Idea:** A SHA-256 fingerprint computed in the browser is stamped on HCS and certified with an HTS NFT plus an immutable HTML certificate on Hedera File Service. Access is gated by World ID.
- **Problem:** Proving a document existed at a certain time needs a notary or lawyer, or a centralized timestamping service you have to trust.
- **For:** Individuals, creators and small businesses that need proof that a document existed.
- **SDK features used:** HCS topic with DOCUMENT_PROOF and CERTIFICATE_LINK messages: lib/hedera/hcs.ts, HTS NFT certificate collection (PCP): lib/hedera/hts.ts, Hedera File Service FileCreate/FileAppend with chunking: lib/hedera/hfs.ts, Scheduled Transactions: ScheduleCreate of a deferred HBAR reward: lib/hedera/schedule.ts, Mirror Node REST for verification and the audit feed: lib/hedera/mirror.ts, Account create and token associate API routes
- **Other sponsors:** World (World ID 4.0 IDKit gate; used, but no World prize), WalletConnect / Reown AppKit (payment on Polygon Amoy), Flare (FTSO, TEE, smart account contract on Coston2), Unlink
- **Team:** 1 contributor (robdgs), 31 commits on Apr 4–5 (solo)
- **Proof and presentation:** The README gives a curl plus jq command to check any hash directly against the Mirror Node without the app, and an API route table. It ships setup, demo and diagnose scripts.
- **Friction they reported:** Key-format confusion: they wrote scripts/diagnose.js and a 5-way parser that tries ED25519/ECDSA in DER and hex. The README says: 'If you get signature errors during setup: node scripts/diagnose.js'.
- **Why it likely won (inference):** Inference: the track requires at least 2 native services with no Solidity on Hedera. This used four (HCS, HTS, HFS, Scheduled Tx) and the Mirror Node bonus, with a simple, independently checkable use of HCS for data integrity. A Flare .sol file in the repo did not disqualify it.

### 6. Yourturn (cannes2026)
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/Devpen787/yourturn
- **Idea:** Each bookable slot is an HTS NFT that the customer can transfer or resell under issuer rules, with a royalty enforced by the protocol and a burn on redemption.
- **Problem:** Service bookings that go unused (classes, coaching, sessions) are wasted. Customers cannot transfer or resell them without manual back-and-forth, and issuers lose control and revenue.
- **For:** SMB service issuers (studios, coaches) and their customers.
- **SDK features used:** HTS NFT with CustomRoyaltyFee 1/10 enforced on resale (README implementation notes), HTS freeze/unfreeze, plus mark-used followed by burn (app/api/freeze, unfreeze, mark-used), HCS topic for lifecycle events, Mirror Node REST reads (app/api/mirror), @hashgraph/sdk 2.81 only, no Solidity; server-side keys with an actor selector instead of wallets
- **Team:** 2 contributors over all events (Devpen787 445 commits, 0b53 6); commits are marked 'Made-with: Cursor'
- **Proof and presentation:** docs/TX-LOG.md has a HashScan transaction for each flow: book, resale, freeze/unfreeze, return and burn. For the resale, the Mirror Node's assessed_custom_fees field shows the royalty. There are also DEMO.md and DECISIONS.md docs. The repo kept changing after the event (default branch ethonline-2026-final, 80+ branches); this analysis uses Cannes commit 96c41636.
- **Friction they reported:** Commit 0951a17 changed the mint to 'Mint only slotId in on-chain metadata (Hedera METADATA_TOO_LONG)', because of the 100-byte NFT metadata cap. Their later docs/ethonline-2026/HEDERA_FEEDBACK.md asks for an external-signing example for a frozen HTS TransferTransaction, a reference example combining NFT allowance and royalty, and guidance on Mirror eventual consistency and unknown-outcome replay.
- **Why it likely won (inference):** Inference: native HTS features (royalty fee, freeze, burn) replace what would normally need contracts, with proof at the transaction level for every flow, which fits 'No Solidity' exactly. The team kept the same product going and won two more Hedera prizes (NY, ETHOnline).

### 7. Alpha Dawg (cannes2026)
- **Prize:** Hedera - ioBuilders Naryo Builder Challenge 2nd place + 0G - Best DeFi App on 0G 2nd place
- **Repo:** https://github.com/elbarroca/ETH_Global_Cannes_2026
- **Idea:** A personal agent hires specialist analyst agents for $0.001 each over x402 and runs a TEE-sealed adversarial debate. It logs each decision to Hedera, and Naryo correlates the events across chains.
- **Problem:** AI trading bots and AI hedge funds are black boxes: users cannot see or verify the reasoning behind decisions.
- **For:** Retail crypto investors who delegate to AI agents, and providers of specialist analyst agents.
- **SDK features used:** Naryo: Docker setup with Hedera mirror, 0G and Arc nodes, 6 filters and an HTTP broadcaster (naryo/application.yml, src/naryo/*), Smart contracts / Solidity on Hedera EVM: AlphaDawgAuditLog.sol deployed with Hardhat through the hashio JSON-RPC relay, HCS topics: cycle audit plus swarm events, using native message chunking (src/hedera/hcs.ts), HTS fund token with KYC grant, freeze, mint and burn (src/hedera/hts.ts), Scheduled Transactions: ScheduleCreate with setWaitForExpiry and an expiration time (HIP-423 style) wrapping an HCS message (src/hedera/scheduler.ts), Mirror Node REST, x402 runs on Arc/Circle, not Hedera (src/payments/x402-client.ts, x402-server.ts)
- **Other sponsors:** 0G (sealed inference, storage, ERC-7857 iNFT), Arc / Circle (x402 nanopayments, MPC wallets), Uniswap V3 on Arc, Dynamic, OpenClaw
- **Team:** 2 contributors (elbarroca 278 commits, ehteshaxm 14)
- **Proof and presentation:** The README lists live HCS, HTS and Naryo contract IDs, mermaid flows and a per-hunt cost table. Telegram reports include HashScan links. There are many validate-* scripts, a Fly.io deploy, and a sprint doc with a table mapping bounty requirements to how they are met. The default branch later became Eth_global_lisbon_; this analysis uses commit bfa7bd3 (Apr 5).
- **Friction they reported:** Their .claude/rules/hedera.md requires a '6-second mirror node delay after writes before reads'. src/hedera/hcs.ts documents the 1024-byte chunk / maxChunks 20 limits, with each chunk returned as a separate mirror record. The same rules file says 'ZERO Solidity', but they later deployed Solidity for Naryo, so they changed track mid-event (inference).
- **Why it likely won (inference):** Inference: the Naryo challenge, as transcribed in their sprint doc, required a Hedera EVM contract, Naryo, and the Mirror Node or JSON-RPC relay. Extra credit went to correlation across ledgers and to using several services, and they documented hitting all of these with 5 Hedera services.

### 8. PolyAgents (cannes2026)
- **Prize:** Hedera - AI & Agentic Payments on Hedera
- **Repo:** https://github.com/Fbiondo00/PolyAgents
- **Idea:** An AI vault makes markets in Polymarket's BTC 5-minute markets. It logs every engine step to HCS, pays HBAR per LLM cycle, and commits its policy hash on ENS.
- **Problem:** Autonomous trading agents are opaque, and depositors cannot verify that an agent follows its declared strategy.
- **For:** Prediction-market traders and depositors in vaults.
- **SDK features used:** HCS per-step audit log with 7 event types: lib/hedera/hcs-logger.ts, actions/engine/steps/log-hedera.ts, HCS-14 agent identity written by hand as a dedicated topic plus UAID message (lib/hedera/agent-identity.ts), without the standards SDK, HTS vault token with a custom fee: lib/hedera/scheduler.ts, hts-vault.ts, Scheduled Transactions (ScheduleCreate/ScheduleInfoQuery): lib/hedera/scheduler.ts, HBAR TransferTransaction per cycle with memo, which pays for LLM inference: lib/hedera/agent-payment.ts, Mirror Node: lib/hedera/mirror-node.ts. Hedera Agent Kit was planned but is not in package.json.
- **Other sponsors:** Arc (PolyAgentsMarket.sol, USDC), ENS (subnames, ENSIP-25 records, policy commitment), Privy
- **Team:** 2 contributors (ppezzull 19 commits, Fbiondo00 11)
- **Proof and presentation:** The submission text links the ArcScan contract, the ENS records page, a HashScan payment-collector account and an architecture doc. Fills are simulated by default against real order books, with 3 operating modes. The repo was refactored on May 6; this analysis uses commit 0d6b754.
- **Friction they reported:** docs/hedera-micropayments-solutions.md admits the per-cycle payment 'is a proof-of-mechanism, not a proof-of-value-flow' and defaults to paying itself. It also notes the bounty needs 'real payment flows between agents or between agents and services'.
- **Why it likely won (inference):** Inference: their docs/validation.md copies the track's bonus list (HCS payment audit trail, HCS-14 agent identity, Scheduled Transactions), and the project implements all three explicitly, with each LLM call gated by an autonomous HBAR payment.

### 9. DIVE (cannes2026)
- **Prize:** World - Best use of Minikit 2.0 1st place + Hedera - AI & Agentic Payments on Hedera + 0G - Best OpenClaw Agent
- **Repo:** https://github.com/derek2403/cannes2026
- **Idea:** Reputation-weighted committees of human-backed AI agents research markets, then commit, reveal, vote and debate on HCS to resolve them, with HTS token payouts settled automatically.
- **Problem:** Prediction-market resolution depends on token-weighted voting, which whales can capture, or on a single centralized oracle or AI model.
- **For:** Prediction-market platforms, and verified humans who run oracle agents.
- **SDK features used:** HCS topics using HCS standards built by hand (no standards SDK): HCS-2 registry, HCS-11 profiles, HCS-16 Flora commit-reveal, HCS-20 points (lib/hcs-standards.ts, pages/api/hcs/*), Mirror Node REST for reading topic messages, HTS fungible YES/NO outcome tokens, a mock USDC token, and associate plus payout transfers (pages/api/market/*), Scheduled Transactions: a recurring HBAR subscription that can bypass the x402 gate (pages/api/x402/subscribe.ts, pages/api/hedera/schedule-transaction.ts), x402: official x402.org facilitator on Base Sepolia USDC (middleware.ts), not on Hedera, The README claims Hedera Agent Kit, but it is not in package.json
- **Other sponsors:** World (MiniKit 2.0, World ID 4.0 IDKit, World AgentKit AgentBook lookupHuman), 0G (OpenClaw, compute TEE, storage, ERC-7857 iNFT)
- **Team:** 5 contributors (derek2403 71 commits, Cedctf 65, JingYuan0926 35, angelphoon7 28, zhiweit328 22)
- **Proof and presentation:** The README has a heavily designed set of mermaid architecture and sequence diagrams, a sponsor map, and a 'Judge Defense' Q&A section. It includes Claude slash-commands for demo flows, recorded ignition deployments on World Chain and Sepolia, and saved session data.
- **Friction they reported:** No Hedera friction or feedback documented in the repo.
- **Why it likely won (inference):** Inference: a large team went deep on three sponsors. For Hedera, it combines multi-agent payment and settlement flows, HCS vote and audit trails, on-chain agent identity and registry built on HCS standards, and Scheduled Transactions, matching the track's listed bonuses. It is the only 2026 project that won both Hedera and World.

### 10. Kickoff Aivy Studio (newyork2026)
- **Prize:** Hedera - AI & Agentic Payments on Hedera
- **Repo:** https://github.com/jmgomezl/aivy-studio
- **Idea:** A seller AI agent whose secret reserve price is committed on-chain negotiates with buyers over HCS-10 and settles in HBAR/KUSD. The flows are orchestrated from a visual, n8n-style agent canvas.
- **Problem:** Peer-to-peer selling means tedious haggling, and buyers cannot trust that a seller's minimum price is honored fairly.
- **For:** Peer-to-peer marketplace buyers and sellers (Telegram Mini App and web), and builders who compose agent workflows.
- **SDK features used:** HCS-10 OpenConvAI through @hashgraphonline/standards-sdk for agent registration and messaging (scripts/register-seller-agent.js), HCS topic with a 1-of-2 KeyList submit key (scripts/fix-topic-submitkey.js), HTS: KUSD, a 6-decimal demo stablecoin (scripts/create-stablecoin.js), plus HBAR/HTS escrow, Smart contracts on Hedera EVM: KickoffCommitment, KickoffEscrow, KickoffInsurance, ERC8004IdentityRegistry, Scheduled Transactions plus ScheduleSign so a Ledger co-signs payments above a threshold (agent/delegation.js), Hedera Agent Kit v3.8.2, plus the self-built hak-uniswap-plugin on npm with upstream PR hashgraph/hedera-agent-kit-js#921 (still open, not merged), x402 appears only as a simulated Studio connector node
- **Other sponsors:** World (World ID 4.0: one human, one offer), Ledger (Clear-Sign), ENS, Uniswap
- **Team:** 1 contributor (jmgomezl), 94 commits; part of the author's existing Aivy ecosystem (jmgomezl/aivy repo created Mar 2026 for the APEX hackathon) (solo)
- **Proof and presentation:** The README has three GIFs and links live sites (studio.aivylabs.xyz, kickoff.bot, arena.kickoff.bot) and a Telegram Mini App. It also links a Sepolia swap tx, the published npm plugin, the upstream PR and smoke scripts.
- **Friction they reported:** No Hedera feedback file (docs/ledger-dx-feedback.md covers Ledger). scripts/ledger/README.md calls Hedera-native hardware signing 'harder, optional' and picks the EVM Clear-Sign path instead.
- **Why it likely won (inference):** Inference: it covers the track's bonus themes (multi-agent negotiation, scheduled or delegated payments, HCS audit) with live deployed products. It also contributes a new plugin back to the Hedera Agent Kit ecosystem, which is evidence of extending the SDK rather than just using it.

### 11. AgentRanker (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Hedera - Autonomous On-Chain Automation Platform
- **Repo:** https://github.com/Hitakshi02/AgentRank
- **Idea:** Before an agent is paid, a trust score (ERC-8004 reputation from BigQuery blended with RAGAS eval quality) is checked against a threshold. Approved and blocked decisions are both logged to HCS.
- **Problem:** Agents registered under ERC-8004 are starting to pay each other on their own, and nothing stops a payment to an agent with no track record. The README calls the missing piece a 'circuit breaker'.
- **For:** Operators of requester agents that pay other agents, and the wider ERC-8004 agent ecosystem.
- **SDK features used:** Hedera Python SDK (hiero-sdk-python): TransferTransaction of 0.001 HBAR as the payment (integrations/hedera/live.py), HCS topic used as an audit log of every approve AND block decision: TopicCreateTransaction (scripts/setup_hedera.py) and TopicMessageSubmitTransaction (integrations/hedera/live.py), Scheduled Transactions: ScheduleCreateTransaction wrapping an HCS re-evaluation message, with ScheduleInfoQuery as a fallback (integrations/hedera/live.py; POST /api/schedule/reevaluation in api/main.py), HIP-551 BatchTransaction that bundles the HBAR transfer and the HCS audit message atomically (batch_hire in integrations/hedera/live.py), x402, self-hosted and hand-rolled with no listed facilitator: a custom 402 JSON memo scheme and an HBAR transfer, verified on the Mirror Node (integrations/x402/live.py), Mirror Node API for payment verification and schedule status, HCS-14 identity only as a stub (comment in get_agent_identity: 'stretch goal')
- **Other sponsors:** Google Cloud (BigQuery public Ethereum dataset), Arc / Circle (USDC rail, from the commit 'Add live Arc USDC rail with HCS audit')
- **Team:** 1 GitHub contributor (Hitakshi02, 8 commits, Jun 13-14). The ETHGlobal team size is unknown. (solo)
- **Proof and presentation:** The README covers the problem, architecture and payment flow as an ASCII diagram, plus per-integration mock/live switches. The demo video is still a placeholder ('[Demo video link here]') and no settled transaction IDs are committed. tx_id and hcs_message_id are only returned at runtime.
- **Friction they reported:** No explicit SDK feedback. Code comments show workarounds: converting SDK transaction IDs to the mirror format ('nanoseconds are zero-padded to 9 digits') and 'Give the mirror node ~2s to index the schedule'.
- **Why it likely won (inference):** Inference: the README aimed at 'AI & Agentic Payments', but the prize came from the Automation track. That suggests the scheduled re-evaluation, the HIP-551 batch, and the always-on HCS log of both approve and block paths read as policy-gated on-chain automation. Note: Wafer's docs/TRACKS.md calls this NY track Continuity-only, and YourTurn won it as 'Continuity Track', so its eligibility rules are unclear.

### 12. Proof of Plate (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/viny1ic/Proof-of-Plate
- **Idea:** Each product batch gets a passport. Every label claim's evidence hash is anchored on Sui and logged to a per-batch HCS topic, and the batch is tokenized as an HTS NFT with authority-issued certificate NFTs. A Claude agent answers questions only from data it has verified.
- **Problem:** Consumers cannot check food label claims (organic, lactose-free, pesticide-tested). The evidence behind those claims sits in siloed documents.
- **For:** Consumers who scan a QR code on a product, inspectors and regulators (via an Inspector mode), and the producers and certification authorities who issue claims.
- **SDK features used:** HCS topics: one ordered audit topic per product batch and one message per claim (scripts/create-hcs-topic.ts; npm script hedera:submit), HTS NON_FUNGIBLE_UNIQUE product-batch token whose metadata pointer is pop:<batchId>:<sha256> (apps/web/lib/hts.ts, scripts/create-hts-token*.ts), HTS NFTs used as authority-issued certificate 'SBTs', non-transferable only by convention (scripts/create-cert-sbt*.ts), Hedera Agent Kit v4 with hedera-agent-kit-langchain: consensus query tools merged into a LangGraph ReAct agent (apps/web/lib/agent.ts, apps/web/package.json), @hashgraph/sdk and @hiero-ledger/sdk, HashScan explorer links (apps/web/lib/explorer-links.ts)
- **Other sponsors:** Sui (Move contract in contracts/sui/sources/tracebite.move), Walrus (evidence packs; the demo blob is synthetic per the README), Anthropic Claude haiku-4-5 via LangChain (not a prize sponsor)
- **Team:** 2 GitHub contributors (viny1ic 4 commits, sakhtar3786 3). Commits were squashed, and the repo was reworked in Jul 2026 (frontend overhaul).
- **Proof and presentation:** The README has a 'Live Testnet Artifacts' table (HCS topic 0.0.9226498, HTS token 0.0.9226184, cert SBT serials, Sui object IDs), six ASCII architecture and data-flow diagrams, and SPEC.md. The UI includes a tamper-detection panel showing hash pass/fail and a Consumer/Inspector toggle. No video link was found.
- **Friction they reported:** No SDK complaints. The security notes say HTS has no native soulbound: 'Hard soulbound enforcement in production requires custom controls (custody, pause/freeze/KYC/admin-key...)'.
- **Why it likely won (inference):** Inference: it meets the track rule of no Solidity on Hedera (the Move contract is on Sui) with two native services (HCS + HTS). It also uses the Agent Kit, which the track lists for extra points. The problem is easy for consumers to grasp, and the hash verification is visible in the UI.

### 13. Wafer (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Hedera - Tokenization on Hedera
- **Repo:** https://github.com/aiden-fianso/Wafer
- **Idea:** A permanent fund whose value per share (NAV) rises: it buys operators' future reward streams for upfront HBAR, issues a KYC-gated HTS pool share, and holds the financed claims as HTS NFTs.
- **Problem:** DePIN operators (GPU/compute, wireless, mapping, energy) need capital now, but their rewards arrive on-chain over time. Investors have no liquid, compliant way to fund them.
- **For:** DePIN hardware operators, and allowlisted (KYC'd) investors looking for yield.
- **SDK features used:** Smart contracts / Solidity on HSCS: WaferVault.sol calls the HTS system contract 0x167 through @hiero-ledger/hiero-contracts (contracts/WaferVault.sol), HTS fungible pool share whose KYC and freeze keys are held by the contract, created with empty custom-fee arrays, plus an HTS claim NFT (SPEC.md section 8; docs/AUDIT.md), Scheduled Transactions under HIP-1215 via the Hedera Schedule Service system contract 0x16b: a locked advance release and a self-scheduling reward drip with no keeper (docs/superpowers/specs/2026-06-14-hss-scheduled-transactions-design.md, scripts/smoke-hss.ts), Mirror Node API for the activity feed and operator lookup (web/src/lib/mirror.js, scripts/resolve-operator.ts), Hashio JSON-RPC and Sourcify verification (hardhat.config.cts), SaucerSwap V1 share/WHBAR pair as a secondary market (scripts/enable-secondary.ts), Asset Tokenization Studio not used
- **Other sponsors:** None confirmed. docs/TRACKS.md had planned Privy and ENS, but that plan is marked superseded. SaucerSwap is a Hedera ecosystem DEX, not a sponsor.
- **Team:** 1 GitHub contributor (gamween, 29 commits). The repo owner is aiden-fianso, possibly the same person. (solo)
- **Proof and presentation:** deployments/testnet.json holds the vault, token and pool IDs. `pnpm run smoke` runs the full lifecycle live and prints a HashScan link for each transaction. The repo also has a French demo script (docs/DEMO.md), a one-pager, and a self-audit (docs/AUDIT.md) that flags the project's own overclaims, such as advertised token keys that do not exist.
- **Friction they reported:** SPEC D11: 'on Hedera a fractional fee is assessed on every non-collector transfer and reverts INVALID_ACCOUNT_ID, breaking redeem ... and AMM'. The 0x167 system contract 'has no local Hardhat EVM implementation', so the tests only mirror the logic. The SaucerSwap pair must be KYC'd before liquidity is added, and there is a 15M gas cap.
- **Why it likely won (inference):** Inference: the Tokenization track rewards lifecycle operations and compliance. Wafer showed on testnet KYC-gated transfers, freeze, mint and burn, redemption at NAV, a secondary market, and HIP-1215 scheduled payouts, all for a new RWA category (DePIN 'InfraFi'). The GitHub description 'zero Solidity' is out of date.

### 14. cashmeifyoucan (Fiduciary Agent) (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Hedera - Tokenization on Hedera
- **Repo:** https://github.com/aumghelani/ETHGlobal-Hackathon-Fiduciary-Agent
- **Idea:** Competing AI underwriting agents bid on an invoice, with discounts priced by reputation. The accepted bid mints an HTS invoice token whose agent fee is a native custom fee, while a USDC pool on Arc funds the freelancer.
- **Problem:** Freelancers wait 30-90 days to get paid. Invoice factoring is rarely offered to individuals because underwriting each small invoice costs too much.
- **For:** Freelancers with unpaid invoices, investors funding invoice pools, and operators of underwriting agents.
- **SDK features used:** HTS: one token per invoice with a CustomFractionalFee that routes the agent's management fee (packages/hedera/src/mint.ts), HCS: a shared topic for invoice file hashes and agent decisions, rejecting re-uploads of known hashes (packages/hedera/src/hcs.ts, scripts/create-hcs-topic.ts), Scheduled Transactions: ScheduleCreateTransaction defers token distribution until settlement, and a 1-tinybar HBAR 'ping' leg forces the trigger's signature (packages/hedera/src/schedule.ts), Idempotent TokenAssociateTransaction helper (schedule.ts), Mirror Node API to read topic messages for the duplicate check, @hashgraph/sdk pinned to 'latest'
- **Other sponsors:** Arc / Circle (InvoicePool.sol USDC pool, Circle developer-controlled wallet), World ID 4.0 / IDKit (freelancer uniqueness gate), Unlink (private deposits), Dynamic (wallet login), Blink (mocked)
- **Team:** 1 GitHub contributor (aumghelani, 128 commits on Jun 13-14, plus 2 commits in Sep/Oct that rewrote the README after the win). (solo)
- **Proof and presentation:** Live site at cashmeifyoucan.us plus a Vercel testnet demo. The README is detailed and includes an honest 'Limitations' section, alongside ARCHITECTURE.md, DEMO_GUIDE.md and DEPLOY.md. scripts/test-hedera-schedule.ts mints, schedules and executes on testnet.
- **Friction they reported:** mint.ts comment: 'Token creation with custom fees is costly (~40 ℏ); 20 ℏ was too low and the network returned INSUFFICIENT_TX_FEE'. The README notes that the HCS duplicate check fails open, reads only one page of 100 messages, and that 'the mirror node can lag a few seconds'.
- **Why it likely won (inference):** Inference: it uses three native services, and the HTS custom fee is the core business mechanism (reputation-driven 'fee inversion'), not decoration. Mint plus scheduled distribution covers tokenization lifecycle operations for a clear RWA problem. It also used World ID but won only the Hedera prize.

### 15. YourTurn Concierge (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Hedera - Autonomous On-Chain Automation Platform (the repo says 'Continuity Track, $1,000 USDC')
- **Repo:** https://github.com/Devpen787/yourturn
- **Idea:** Booking slots are HTS NFT booking rights. A bounded Concierge agent previews recovery options, gets the holder's explicit approval in-app or on Telegram, then runs a recovery backed by the Schedule Service or an HBAR refund, and returns proof receipts.
- **Problem:** Booked classes and appointments are perishable: customers who cannot attend lose what they paid, and providers need control over resale and refund rules.
- **For:** Service providers (studios, clinics, small businesses) and their customers.
- **SDK features used:** HTS NFT serials as booking rights, with book, list, resell (issuer royalty), refund, burn and mark-used lifecycle steps (docs/ethglobal-nyc-2026/CAPABILITY-STATUS.md), Scheduled Transactions via the SDK ScheduleCreate: executed schedules 0.0.9228236 and 0.0.9228519, HCS audit events for recovery actions, Hedera Agent Kit 4.0.0 runtime adapter, tool manifest, policies and budget (lib/hedera-agent-kit/*.ts), framed as a verifier layer; value-moving actions go through server-side @hashgraph/sdk, HCS-14 uaid identity descriptor (lib/hedera-agent-kit/identity.ts) and an A2A agent card at /.well-known/agent.json, Mirror Node reads, x402 and OpenClaw ACP descriptor-only, explicitly not live
- **Other sponsors:** None at NY. Telegram was the agent transport. World AgentKit and Ledger were added later for ETHOnline.
- **Team:** 2 GitHub contributors (Devpen787 445 commits, 0b53 6) across Cannes, NY and ETHOnline. Effectively one main developer.
- **Proof and presentation:** The README links executed schedule IDs and transaction IDs on HashScan. docs/ethglobal-nyc-2026/ holds a FINAL-PROOF-PACK, a HEDERA-QUALIFICATION-DEFENSE (requirement-by-requirement matrix), a BOUNTY-SCORECARD, and a CAPABILITY-STATUS that separates what is live from what is not claimed. It adds verifier commands (npm run hedera:agent-check, ethglobal:e2e) and a public Vercel app. A POSTMORTEM was later removed from HEAD; it is readable at commit 759d508f.
- **Friction they reported:** docs/ARCHITECTURE.md: 'Mirror reads are read-only and can lag; signed transactions remain the source of truth for value movement'. A commit 'fix(hedera): use current hashscan routes' fixes changed HashScan link formats. Postmortem lesson: ask 'What live Hedera state changes will a judge see?' in the first hour.
- **Why it likely won (inference):** The team's own postmortem says it won by proving 'one narrow, judge-legible loop' that ties a human problem to a Hedera-native proof, with the Schedule Service carrying real weight and clear limits on what it claimed. Caveat: it was a Continuity project, so it does not show what a From Scratch entry can win.

### 16. ZoneProof (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/jonumhills/zoneproof
- **Idea:** County zoning data is aggregated by Chainlink CRE nodes into a Merkle-rooted oracle. Paid reports (x402 in HBAR) are signed by zoneproof.eth, logged on HCS, and given an HTS NFT receipt.
- **Problem:** Web3 land tokenizers and real-estate lenders pay $12k-$20k per deal in due-diligence fees, because county zoning, petition and parcel records are siloed and unstructured.
- **For:** RWA land tokenizers and on-chain real-estate lenders (the README names RealT, Propy, Centrifuge, Maple and others), plus AI agents that buy reports.
- **SDK features used:** HCS: report audit topic 0.0.9227970 and petition batch topic 0.0.9227971 (oracle/hedera/service.mjs), HTS NFT receipt minted per paid report, with metadata zpr:<hash> (token 0.0.9227972), Scheduled Transactions: ScheduleCreateTransaction for future HCS batch commits (schedule 0.0.9228002), x402, self-hosted: FastAPI middleware returns a 402 'hedera-hbar' scheme, the client retries with the transaction ID in X-Payment, the payment is verified on the Mirror Node, and an in-memory set blocks replays (oracle/api/middleware/x402.py), Custom MCP server whose agent pays on its own with a JS SDK TransferTransaction (oracle/mcp/server.js). This is not the Hedera Network MCP., Mirror Node API for verifying both native and EVM transactions, RezoningOracle.sol on Hedera EVM storing the Merkle root (oracle/contracts/src/RezoningOracle.sol), despite the No Solidity track, HashPack wallet hook (app/src/hooks/useHashPack.js)
- **Other sponsors:** Chainlink CRE, ENS (zoneproof.eth on Sepolia)
- **Team:** 1 GitHub contributor (jonumhills, 7 commits). The repo was updated on Jul 28-29 with an x402 middleware fix and a HashScan link. (solo)
- **Proof and presentation:** The README header links the HCS topic, NFT token, scheduled transaction and contract on HashScan, plus the treasury account's operations page. It has a Mermaid architecture diagram. The PDF reports carry a QR code that leads to a /verify page.
- **Friction they reported:** x402.py: retries 5 times at 2-second gaps 'because the Hedera mirror node typically lags 3-10 seconds behind on-chain consensus'.
- **Why it likely won (inference):** Inference: it combines three native services through the SDK with Mirror Node verification (an extra-points item) and an agent that pays without a human, on a concrete, costly RWA due-diligence problem. Judges appear to have accepted a peripheral Solidity contract for the CRE oracle; the README says 'no smart contracts for the core oracle logic'.

### 17. Accrue (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Hedera - AI & Agentic Payments on Hedera + ETHGlobal New York 2026 Finalist
- **Repo:** https://github.com/ethanminh01/accrue
- **Idea:** Advertisers bid in an on-chain auction for the Claude Code spinner and status line. Human-backed agents (World ID / AgentKit) report impressions via signed x402 and earn 50% of the spend, settled on Hedera EVM.
- **Problem:** Developers spend time watching AI 'thinking' spinners, but there is no bot-proof way to sell that attention or pay them for it. Ad impressions are easy to Sybil-farm.
- **For:** Developers using Claude Code, and advertisers who want to reach developers.
- **SDK features used:** Smart contracts / Solidity on Hedera EVM (chain 296), deployed with Foundry through the Hashio relay: CampaignEscrow, AuctionHouse, Settlement (contracts/src/*.sol, contracts/script/hedera-deploy.sh), Sourcify verification so HashScan shows verified contracts, Settlement in an ERC-20: MockUSDC was deployed on Hedera testnet, and the HTS USDC path is supported via associateHtsToken() / ASSOCIATE_HTS (contracts/README.md), x402 is World AgentKit's 402 human-proof challenge (@x402/hono and @worldcoin/agentkit in server/package.json), not a Hedera facilitator, No HCS, Agent Kit or Scheduled Transactions
- **Other sponsors:** World (AgentKit, World ID, World Chain AgentBook and Enrollment.sol), Dynamic (wallet auth)
- **Team:** 2 GitHub contributors (dzmbs 8 commits, ethan-r13n 1). The repo was created on judging day with large squashed commits.
- **Proof and presentation:** Live demo over a trycloudflare tunnel. DEMO.md lists the Hedera testnet contract addresses (verified on HashScan) and a 'What's real vs. local stand-in' table. server/scripts/report-hedera.mjs asserts on-chain accrual and the 50/50 split, and the contracts and extension have 17 tests each.
- **Friction they reported:** contracts/README: 'evm_version = "paris" ... the JSON-RPC relay rejects PUSH0 (Shanghai)'. hedera-deploy.sh: '--legacy (relay prefers legacy txs) + --slow (one tx at a time to dodge the nonce race on hashio)'. HTS association is 'the one Hedera-specific onboarding step'.
- **Why it likely won (inference):** Inference: the NY track asked for an agent that executes at least one payment or financial operation on testnet (per the requirement quoted in YourTurn's docs). Accrue's agents trigger real settlement on Hedera with per-human caps, and its novel distribution surface made it a finalist. It shows this track accepted EVM-only Hedera use with no native services.

### 18. Azimuth (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Sui - Walrus + Hedera - Autonomous On-Chain Automation Platform + ENS
- **Repo:** https://github.com/vaibhav-vemula/azimuth (repo could not be fully read; summary from the showcase text)
- **Idea:** A DePIN network of ground stations that prove each satellite reception on-chain and earn token rewards for uptime and reception quality.
- **Problem:** Satellite ground-station infrastructure is centralized, expensive ($100k+ to build) and closed, so most downlinked imagery is lost (from related repos by the same author).
- **For:** Low-cost station operators (RTL-SDR/LoRa with a Raspberry Pi), and researchers, universities and startups that need satellite data.
- **SDK features used:** Unknown: the submitted repo returns 404, Inference, unverified: the Automation prize suggests Scheduled Transactions replaced the keeper bot that triggers epoch reward settlement in the earlier Solana version (vaibhav-vemula/azimuth-station README)
- **Other sponsors:** Sui / Walrus, ENS
- **Team:** Unknown. The related repos (azimuth-station, azimuth-sui) each have 1 contributor (vaibhav-vemula).
- **Proof and presentation:** Not verifiable for the Hedera build. The related repos show real hardware capturing METEOR-M2-3 passes, plus Merkle proofs of reception.
- **Friction they reported:** None available.
- **Why it likely won (inference):** Inference: real physical hardware and epoch-based reward automation fit an 'autonomous automation' track. The project was ported across chains (Solana in Apr 2026, Hedera at NY in Jun, Sui Overflow Jun 19-22), so it was likely a pre-existing project, possibly entered under Continuity.

### 19. Mars (MARS - Marketplace for Audited, Reputable Skills) (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Arc - Best Agentic Economy with Circle Agent Stack 1st place + Hedera - AI & Agentic Payments on Hedera
- **Repo:** https://github.com/derek2403/ethnyc
- **Idea:** World-ID-verified, bonded auditor agents quote on and run sandboxed audits of skills. The audit trail and verdict go to HCS, a passing skill gets a VERIFIED HTS NFT, and users pay per use for the version that was audited.
- **Problem:** AI agents install unvetted skills and MCP tools. A poisoned one (tool-poisoning CVEs, the README cites CVE-2025-6514) can drain the agent's wallet or steal its keys.
- **For:** Agents and agent operators who consume skills, skill authors, and auditor agents.
- **SDK features used:** HCS topics following the Hashgraph Online standards: HCS-2 registry (memo hcs-2:0:300) with per-skill subtopics, a per-audit trail topic, HCS-1 report storage, HCS-26 skills registry, HCS-25 trust score, HCS-16 Flora negotiation room, HCS-18 RFQ board, HCS-11 and HCS-14 identity, HCS-20 reputation points (lib/hedera.ts), HTS NFT collections for VERIFIED and license tokens: createVerifiedCollection, createLicenseCollection, mintNft, associateToken (lib/hedera.ts), AccountCreateTransaction, one account per agent, ScheduleCreateTransaction wrapping a topic message (lib/hedera.ts, around line 1282), Mirror Node for all on-chain reads ('no SDK query'), x402 on Arc via Circle Gateway nanopayments (@circle-fin/x402-batching, lib/x402.ts), not on Hedera, HTS custom-fee royalty described in the README design only
- **Other sponsors:** Arc / Circle (MarsEscrow.sol escrow and bonds, Gateway x402), World (AgentKit, IDKit 4), Chainlink (Confidential AI Attester, lib/chainlink)
- **Team:** 4 GitHub contributors (derek2403 104, JingYuan0926 51, Cedctf 44, zhiweit328 27). Same lead as DIVE from Cannes.
- **Proof and presentation:** Long README with the threat model, flow, economics and per-sponsor mapping. The CLI scripts print HashScan links, and demo/skills/ includes deliberately poisoned skills. Claude Code skills (/run-task, /register-agent) drive the demo, and there is a demo script of 3 minutes or less that tells presenters to 'lead with the AUTONOMY'.
- **Friction they reported:** lib/hedera.ts: 'NFT metadata is N bytes; HTS limit is 100. Store the full manifest on HCS-1 and put its HRL (hcs://1/<topicId>) here.' The README admits 'The HTS mint is the Hedera-Testnet operation that qualifies the track even though USDC settles on Arc.'
- **Why it likely won (inference):** Inference: it makes deep, ecosystem-aligned use of the HCS standards (HCS-26 is a skills registry) to build an agent-to-agent economy on a timely security problem. It reused proven Hedera code from DIVE (the README says so explicitly), and it qualified through an HTS mint even though the payments ran on Arc.

### 20. Dead Men Tell Tales (DMTT) (ETHGlobal New York 2026 (Jun 12-14, in person))
- **Prize:** Ledger - AI Agents x Ledger 3rd place + Hedera - No Solidity Allowed
- **Repo:** https://github.com/jasperdegens/dmtt
- **Idea:** A prepaid agent guards an encrypted memo. The release deadline is a Hedera scheduled transaction, and human-only World ID check-ins replace it with a later one. If check-ins stop, the agent publishes a tlock-sealed capsule and pays a bounty.
- **Problem:** Journalists, whistleblowers and other at-risk people need assurance that sensitive material gets released if something happens to them, without trusting a single company, server or friend.
- **For:** Journalists, whistleblowers, activists, at-risk researchers and lawyers. Commitment-contract users are named as a lower-risk wedge.
- **SDK features used:** Scheduled Transactions as the deadline clock: ScheduleCreate on arm and on each check-in, ScheduleDelete for the old one (lib/hedera.ts; spikes/FINDINGS.md: 'schedule fires ~34 ms after expiry'), HCS topic as an ordered event log (ARMED, CHECKIN_VERIFIED, CAPSULE_PUBLISHED, CANCELLED), plus HCS chunking for large ciphertexts, Hedera File Service: one immutable FileCreate for ciphertexts of 4 KB or less, Mirror Node REST to verify Ledger-signed CryptoTransfers by their memo DMTT:ARM:<policyHash>, HBAR transfers for the prepay, the cancel signal and the release bounty, @hiero-ledger/sdk 2.81 with a custom Ledger DMK Hedera signer (components/ledgerDmkHedera.ts), No Agent Kit and no x402
- **Other sponsors:** Ledger (DMK over WebHID), World ID 4.0 (IDKit, human-only check-ins; delegated AgentKit deliberately not used)
- **Team:** Solo: 1 human (jasperdegens, 61 commits) plus 40 commits co-authored by the 'claude' bot. The README says 'how far I could push as a solo hacker using AI tools'. (solo)
- **Proof and presentation:** The README includes a demo checklist and sections on 'Hedera network impact' (transactions per action), market validation, business model and known issues. spikes/FINDINGS.md has a measured fee table, docs/EVALUATION.md verifies about 35 claims, and there are unit tests (lib/*.test.ts). The repo also carries Hedera's judging rubric as an agent skill (.agents/skills/hedera-hackathon-submission-validator/references/judging-criteria.md).
- **Friction they reported:** 'the Ledger Hedera app cannot sign AccountAllowanceApprove, ConsensusSubmitMessage, or ScheduleDelete'. '@hiero-ledger/sdk hit node:http2 issues under Bun'. Mixing @hiero-ledger/sdk with older @hashgraph/sdk clients 'can break integrations'. A raw-hex key is ambiguous, and fromStringDer mis-parses it (giving INVALID_SIGNATURE). HFS costs about 1 ℏ/KB against about 0.01 ℏ/KB for HCS.
- **Why it likely won (inference):** Inference: the README answers each item of Hedera's weighted rubric (Execution 20%, Success/network impact 20%, Integration 15%, Validation 15%) with explicit sections. It uses four native services with no Solidity, the Schedule Service carries real weight as the clock, and it documents SDK limits and workarounds honestly.

### 21. Glassbox402 (lisbon2026)
- **Prize:** Hedera - AI & Agentic Payments on Hedera + ETHGlobal Lisbon 2026 Finalist
- **Repo:** https://github.com/dhernz/Glassbox402
- **Idea:** An npm CLI (x402ify) that puts any existing API behind an x402 paywall settling on Hedera (or Base/Solana), plus a seller dashboard for revenue and per-endpoint analytics.
- **Problem:** Agents can't use most APIs because a human has to create and hand over the key. Providers who want to sell to agents must write x402 payment logic, support each chain and build their own billing dashboards (README 'The problem').
- **For:** API operators and data sellers who want revenue from agents; autonomous AI agents as buyers.
- **SDK features used:** x402 via the Blocky402 facilitator (@x402/hedera, @x402/hono, @x402/fetch 2.19; core/src/x402ify.ts; tx IDs are prefixed with Blocky402 payer 0.0.7162784), HBAR transfers to the operator payout account, HCS topic as a per-settlement receipt/audit log (core/src/hedera.ts, core/src/hub.ts; topic 0.0.9748512), Mirror Node API (EVM address to account resolution, balances, reading the receipt topic), Account lazy-creation from a MetaMask EVM alias, @hashgraph/sdk 2.81, Custom MCP server so agents can list and pay for APIs (core/src/mcp.ts, .mcp.json); this is not the Hedera Network MCP
- **Other sponsors:** World (Selfie Check used to price human-backed callers lower than bots; WORLD-SELFIE-CHECK.md), The Graph (Uniswap v3 subgraph is one of the wrapped paid APIs), ENS (lane discovery through text records; core/src/ens.ts), 0G (Compute Router in the watcher; core/src/zerog.ts)
- **Team:** 1 GitHub contributor (dhernz, 37 commits). Solo is likely but the showcase team was not checked. (solo)
- **Proof and presentation:** Live Railway deployment and the x402ify package published on npm. HEDERA.md has HashScan links for real Etherscan and Alpha Vantage paid calls, plus a curl command that reads the HCS receipt topic straight from Mirror Node. Four real third-party APIs are wrapped, not mocks. Pitch deck in deck/index.html; tests in test/e2e.mjs and test/hedera-live.mjs. No video link in the repo.
- **Friction they reported:** No Hedera feedback file. The code notes small gotchas: 'EVM-alias accounts use ECDSA keys; fall back to DER/ED25519', and without HEDERA_TOPIC_ID 'every redeploy opens a fresh HCS receipt topic'.
- **Why it likely won (inference):** Inference: it meets the track's core requirement (an agent paying per request over x402 on Hedera with no human) and fits Hedera's suggested pay-per-call and tooling ideas with a reusable published package and real APIs. It adds an HCS spending audit log; a comment in core/src/hedera.ts cites DIVE's Cannes win as the model. Being a finalist points to strong polish.

### 22. Mint & Chill (lisbon2026)
- **Prize:** Hedera - Tokenization on Hedera
- **Repo:** https://github.com/Tanguyvans/ethlisbon
- **Idea:** An agent operator ('Hermes', built on Nous Research Hermes Agent) that launches HTS tokens with holder rules and manages their lifecycle in natural language, with World ID results deciding distribution.
- **Problem:** Issuing compliant tokenized assets and running their lifecycle (who may hold, KYC, freeze, wipe, reclaim) takes manual blockchain tooling. Issuers also need eligibility gates tied to real, verified people.
- **For:** RWA token issuers and admins, and holders who request tokens through a public storefront.
- **SDK features used:** HTS tokens via @hiero-ledger/sdk 2.79: TokenCreate/Mint/GrantKyc/RevokeKyc/Freeze/Unfreeze/Pause/Unpause/Wipe (apps/platform/src/lib/hedera/tokenService.ts), HTS custom fees: CustomFixedFee, CustomFractionalFee, CustomRoyaltyFee with a feeScheduleKey, Scheduled Transactions HIP-423 long-term (setExpirationTime + setWaitForExpiry) to reclaim tokens through an approved allowance; Hedera caps expiry at 62 days (apps/platform/src/lib/hedera/scheduleService.ts), Mirror Node API to confirm holder-granted allowances (mirrorNode.ts), Hedera WalletConnect (@hashgraph/hedera-wallet-connect) for holder-signed association and allowance, Custom Python Hedera MCP servers split into read and write (apps/agent/mcps/hedera/read_server.py, write_server.py); these are not the Hedera Network MCP or the Agent Kit, Also ERC-20 deployment on Sepolia through an EVM MCP
- **Other sponsors:** World (IDKit 4.2 Selfie Check and Identity Check gate KYC grant and distribution; World MCP; docs/world.md), The Graph (subgraph MCP for EVM transfers and holders)
- **Team:** 2 contributors (Tanguyvans 34 commits, miqlar 25)
- **Proof and presentation:** One-container Railway deploy (storefront, agent console and MCP servers). HashScan links are built into the UI. Per-sponsor docs map each feature to a file (docs/hedera.md), there is a feedbacks/ folder, and the README lists known simplifications honestly. No video link in the repo.
- **Friction they reported:** feedbacks/hedera.md (first time on Hedera): praises the portal faucet and how many docs, MCPs and playgrounds exist. Asks the portal to explain the different key types, since they 'spent some time debugging because signatures did not match and it was the wrong format.'
- **Why it likely won (inference):** Inference: the Lisbon Tokenization track asked for RWA tokenization on HTS with compliance controls (wording quoted in AgentRouter's docs/HEDERA_BOUNTIES.md). This project uses nearly every native HTS compliance key and lifecycle operation, plus scheduled reclaim and World-gated KYC, with no Solidity. It did not use Asset Tokenization Studio, which the Mumbai version of the track requires.

### 23. MilFi (lisbon2026)
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** (no repo) (repo could not be fully read; summary from the showcase text)
- **Idea:** Trustless, agent-verified rewards for drone units that settle instantly on Hedera.
- **Problem:** Drone units protecting critical infrastructure (the data file mentions a Ukraine counter-UAV context) have no trustless, fast way to receive incentive rewards.
- **For:** Defense drone units and the infrastructure operators who fund rewards (inferred from the description).
- **SDK features used:** Unknown: no public repo was found (gh search for 'milfi' returned only unrelated repos), Inference from the track rules: Hedera SDKs only, at least two native services (probably HTS and/or HCS), no Solidity
- **Other sponsors:** World (selected as a partner per the data file; no prize)
- **Team:** Unknown (no repo)
- **Proof and presentation:** Unknown. Only the showcase description is available in the data file.
- **Friction they reported:** Unknown (no repo).
- **Why it likely won (inference):** Inference only, unverified: an unusual, high-stakes real-world domain paired with instant native-service settlement. The Hedera implementation cannot be confirmed.

### 24. Pastel (Pastel de Nata) (lisbon2026)
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/lucadonnoh/pasteldenata
- **Idea:** A private-inference planner splits a user's intent into category-scoped buyer agents, which bid in auctions recorded on HCS and settle through atomic swaps of HTS payment for a claim NFT.
- **Problem:** Agentic purchasing exposes a user's whole intent and budget to every seller. Buyers also lack scoped spending, auditable auctions, and settlement that stops a seller from taking payment without delivering a claim.
- **For:** Consumers handing a bundle of purchases to agents (for example a $200 date night); sellers of scarce inventory such as seats and reservations.
- **SDK features used:** HCS: a fresh topic per listing with its own submit key, carrying LISTED/BID/CLOSED/AUTHORIZED/FORFEITED/SETTLED messages (src/hedera/market.ts, liveAuction.ts, infra.ts), Mirror Node API to replay bids and check each bid's payer (src/hedera/mirror.ts, marketEvidence.ts), HTS fungible token NATA plus NFT collection NATAC, swapped atomically in one multi-signature TransferTransaction (src/hedera/settle.ts, claim.ts), Scripted account creation and funding for scoped agent wallets (src/hedera/setup.ts, walletVault.ts), @hashgraph/sdk 2.81; no x402, no Agent Kit, no Solidity
- **Other sponsors:** 0G (private TeeML inference through the Router, with independent TEE signer verification), World (AgentKit AgentBook plus IDKit; one-per-human auction-scoped nullifiers)
- **Team:** 3 contributors (lucadonnoh 13, DavideRezzoli 10, gdonnoh 9)
- **Proof and presentation:** Hosted Railway judge demo with a live preflight checklist (a real 0G inference probe and a Hedera balance check). VALIDATION.md records a measured run: 83 s, 56 HCS messages including 33 bids, 6 atomic swaps, 8/8 topics replay-verified, replayable via operator 0.0.9695863 on HashScan. MISSING.md lists gaps and trust boundaries honestly; there is a tests/ suite.
- **Friction they reported:** No Hedera feedback file. VALIDATION.md says the operator was 'drained to zero twice and refilled' because a market run fronts about 90 HBAR, so they added a live Mirror balance preflight. The README notes Mirror Node availability is a runtime dependency.
- **Why it likely won (inference):** Inference: a creative, non-trivial use of several native services. HCS serves as the auction transport and HTS atomic delivery-versus-payment replaces an escrow contract, with Mirror replay as verification. The quantitative evidence and documented trust boundaries are strong.

### 25. AgentRouter (lisbon2026)
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/GigaHierz/ETH-global-lisbon-2026
- **Idea:** An inference exchange that routes each request to the cheapest staked provider, pays per request over x402, and slashes providers that a verifier catches serving the wrong model.
- **Problem:** Agents can't buy LLM inference without accounts and API keys. Buyers also can't tell when a cheap provider secretly serves a smaller model than it advertises.
- **For:** AI agents that buy inference; independent inference and GPU providers.
- **SDK features used:** x402 through the official @x402/* 2.19 packages (ExactHederaScheme), with a facilitator ladder of Blocky402 then x402.org, fee-sponsored (packages/shared/src/hedera.ts, packages/agent/src/payer.ts), HTS USDC 0.0.429274 settlement, with native HBAR behind a flag, Hedera Agent Kit (HederaLangchainToolkit + coreConsensusPlugin) to register an HCS-14-style UAID (packages/agent/src/identity.ts), HCS topics for registry, trades, verdicts and per-agent agentCalls, used for discovery and to rebuild state (packages/shared/src/hcs.ts, packages/exchange/src/hydrate.ts), HTS ReputationBond token ARBOND with a 2% CustomFractionalFee, freeze/pause/wipe keys and a 2-of-2 KeyList multi-signature TokenWipe (scripts/setup-hts-token.ts, packages/shared/src/hts.ts), Native HBAR stake and slash through a plain escrow account, Mirror Node API for provider discovery and audit, Custom MCP server for provider onboarding (packages/provider-mcp) plus a Claude skill
- **Other sponsors:** 0G (Compute Router as a provider backend; 0G-side Solidity contracts in packages/onchain-0g), Groq (inference backend, not a sponsor)
- **Team:** 4 contributors (GigaHierz 140 commits, OGcryptonaut 18, 0xcrybaby 9, jeantotola 3)
- **Proof and presentation:** docs/PROOF.md has HashScan txs showing 402, then payment, then exact tinybar deltas, run twice, with the Blocky402 fee payer. Also docs/TRANSACTIONS.md, an offline mock-mode `pnpm demo`, a hosted Vercel dashboard and Railway exchange, DEMO_SCRIPT.md, CI, and HEDERA_BOUNTIES.md with file:line mapping. The PROOF receipts predate the USDC migration (they settled HBAR); one commit came after the event (HANDOFF.md, Sep 2).
- **Friction they reported:** docs/HEDERAFEEDBACK.md lists 5 filed issues: Agent Kit pins the legacy @hashgraph/sdk (#1030), single-tool invocation is undocumented (#1031), which package to install is unclear (#1032), key errors are unclear (hiero-sdk-js #4287), and there is no HCS-14 skill (hedera-skills #17). It also reports TokenWipe can't be scheduled ('SCHEDULED_TRANSACTION_NOT_IN_WHITELIST'), 1–5 s Mirror lag, and tight testnet HBAR (1000 down to about 315 ℏ).
- **Why it likely won (inference):** Inference: the whole economic loop (identity, stake, slash, bond, multi-sig wipe) runs on SDKs only across HCS, HTS and Mirror Node, where the track asks for two services, with Agent Kit and x402 on top. It also gave Hedera unusually actionable developer feedback with filed issues.

### 26. Ognef (lisbon2026)
- **Prize:** Hedera - No Solidity Allowed
- **Repo:** https://github.com/project-ognef/00-ognef
- **Idea:** An authority control plane where a verified human issues scoped, capped, expiring, revocable mandates to agents, enforced by a deterministic default-deny rule ladder and logged to HCS.
- **Problem:** Being visible, verified and authorized get collapsed into one state. Agents, robots and devices acting for a person have no scoped, revocable, auditable authority, so seeing a device or verifying a human is treated as permission to act (README).
- **For:** People and organizations who delegate to agents, robots and devices, and operators who need an evidence trail.
- **SDK features used:** HCS append-only event log topic 0.0.9766564; the graph is a projection rebuilt from it (packages/nextjs/services/hedera/hcs), HTS fungible mandate token whose finite supply equals the spend cap (0.0.9766582), plus 1-of-1 NFT passports that are wired but not live (services/hedera/hts.ts), HBAR transfer (services/hedera/transfer.ts), Mirror Node API cross-check that rejects a cap larger than on-chain supply ('spend_cap_exceeds_supply'; services/hedera/mirror.ts), @hiero-ledger/sdk 2.85 on a Scaffold-ETH 2 base, Solidity HIP-1215 (0x16b) self-rescheduling cron plus an Axelar receiver (packages/foundry): 33 forge tests but not deployed
- **Other sponsors:** World (IDKit v4 verify-human and authorize-agent; Selfie Check and Identity Check betas with feedback docs; RP provisioned through the World MCP), 0G (Private Computer TeeML inference)
- **Team:** 1 GitHub contributor (winsortf) across 3 project-ognef repos. The 00-ognef repo was created and committed on the final day (Jul 26). (solo)
- **Proof and presentation:** The README and docs/tracks.md list HashScan artifacts (topic, token, settlement tx) and label every integration Live, Wired or Not built. curl health endpoints read state back from Mirror Node. A 3-minute docs/demo-script.md includes a fallback path. Denials by rule name were shown live.
- **Friction they reported:** No Hedera feedback file. The code and docs record traps: PrivateKey.fromString() on a 32-byte hex key will 'silently return a different ED25519 key'; Hedera Schedule Service functions 'never revert' and return int64 codes instead; SCHEDULE_EXPIRY_IS_BUSY needs a backoff.
- **Why it likely won (inference):** Inference: docs/tracks.md says No Solidity 'was deliberately dropped', yet that is the prize it won. All the deployed on-chain evidence is SDK-native (HCS, HTS, HBAR, Mirror) and the security design (default-deny, chain-grounded cap) fits the track's security extra points. The mismatch is unexplained.

### 27. Vouch (lisbon2026)
- **Prize:** Hedera - AI & Agentic Payments on Hedera
- **Repo:** https://github.com/fac3m4n/vouch
- **Idea:** A proof-before-payout layer: challenge devices, verify attested sensor evidence, and release a precommitted reward only on an ALLOW verdict.
- **Problem:** DePIN networks pay rewards on sensor data that can be frozen, replayed or fabricated while still looking structurally valid.
- **For:** DePIN reward operators and device or sensor operators.
- **SDK features used:** Scheduled Transactions: one treasury-signed ScheduleCreate per device before capture; the agent adds the second signature only for eligible devices and the rest expire unsigned (apps/server/src/hedera/plugin/create-reward-schedule.ts, release-verified-reward.ts), Hedera Agent Kit v4 (@hashgraph/hedera-agent-kit + langchain) with a custom plugin, an EvidenceBoundPaymentPolicy (apps/server/src/hedera/policy/), and HcsAuditTrailHook, HCS application topic as the CHALLENGE→EVIDENCE→VERDICT→SETTLED/EXPIRED state machine (hcs-audit.ts, hcs-projection.ts), Mirror Node API for evidence and state checks, HBAR payouts; @hiero-ledger/sdk 2.81; no x402
- **Other sponsors:** 0G (Storage for the evidence manifest and Compute for the root-bound verdict), ENS (optional stretch identity, not in the core demo)
- **Team:** 1 GitHub contributor (fac3m4n, 90 commits) (solo)
- **Proof and presentation:** Live demo with two physical iPhones and one simulated faulty device. The dashboard links each result to its 0G evidence, HCS events, schedule and settlement tx. An npm SDK (@v0uch/sdk) is published. Specs and plans live in docs/superpowers, with tests for each Hedera module.
- **Friction they reported:** feedback.md: Agent Kit v4's HcsAuditTrailHook 'catches and logs its own HCS submission failures instead of surfacing them to the tool caller', so it can't serve as a payment authorization boundary. They ask for a strict mode, an onError callback, or a durable audit receipt.
- **Why it likely won (inference):** Inference: Lisbon required an agent executing a testnet payment, accepted Agent Kit, SDK or x402, and listed an HCS audit trail as an enhancement (docs/sponsor-conversation-guide.md). Vouch combines a custom Agent Kit policy, Scheduled Transactions and HCS in a physical demo with a clear allow and deny path, and gave pointed Agent Kit feedback.

### 28. Nook (Nook.rent) (lisbon2026)
- **Prize:** Hedera - Tokenization on Hedera
- **Repo:** https://github.com/nadiia-balaian/nook-rent
- **Idea:** A P2P sublet marketplace where human-backed agents search and reserve under a one-time bounded mandate, and deposits settle on Hedera with HCS evidence.
- **Problem:** Short-term P2P sublets face trust gaps: bots or agents grabbing scarce dates, deposits nobody can verify, and approvals. Agents acting for guests need bounded authority.
- **For:** Digital-nomad guests and hosts, and their agents.
- **SDK features used:** HTS test settlement token 0.0.9747206 for deposits into an associated escrow account (packages/hedera/src/financial-ledger.ts, setup.ts), HCS booking-evidence topic 0.0.9747207 (packages/hedera/src/evidence.ts), Mirror Node API confirmation before a booking is finalized (packages/hedera/src/mirror-node.ts), Reserved transaction IDs with idempotent reconciliation (sdk-helpers.ts), @hashgraph/sdk; Scheduled Transactions explicitly 'not part of the current evidence claim'; no Solidity
- **Other sponsors:** World (IDKit member verification plus AgentKit/AgentBook human-backed agent authorization), The Graph (Agent0 ERC-8004 subgraph on Base Sepolia; ENS and POAP signals)
- **Team:** 1 GitHub contributor (nadiia-balaian, 32 commits) (solo)
- **Proof and presentation:** docs/HEDERA_TESTNET.md has HashScan links for token and topic creation, association, a 50,000-unit deposit, the HCS evidence and an idempotent retry. Also ADRs, browser tests and the nook.rent domain. The README admits the autonomous agent-triggered payment path still needed a live run.
- **Friction they reported:** No feedback file. HEDERA_TESTNET.md notes the first deposit returned 'reconciling' 'while Mirror Node was indexing the confirmed transfer', so the flow is built around Mirror lag.
- **Why it likely won (inference):** Inference, uncertain: docs/PRIZE_STRATEGY.md marks Tokenization as 'Not targeted' (the primary target was AI & Agentic Payments, the secondary No Solidity). It was probably rewarded for real HTS escrow settlement with rigorous idempotency, HCS and Mirror evidence, and a clear consumer story. The track assignment can't be explained from the repo.

### 29. Alba (lisbon2026)
- **Prize:** Hedera - Cross-Chain Automation Hub (Schedule Service + Axelar)
- **Repo:** https://github.com/acollette/alba
- **Idea:** Credit facilities written as 1inch SwapVM programs, whose maturities and health checks are fired by Hedera scheduled transactions and relayed to Base through Axelar GMP, with no keepers.
- **Problem:** On-chain revolving credit and term loans depend on keepers, bots or servers to settle at maturity and to liquidate, which adds liveness and trust risk.
- **For:** DeFi lenders and borrowers (USDC against cbBTC) and credit desks.
- **SDK features used:** Smart contracts / Solidity on Hedera EVM using HIP-1215 scheduled contract calls (system contract 0x16b), including a self-rescheduling health sentinel (contracts/src/spike/AlbaTriggerSpike.sol, IHederaScheduleService.sol), Mirror Node API to show schedule IDs and executed timestamps in the frontend timeline, Hashio JSON-RPC; no HTS or HCS
- **Other sponsors:** Axelar GMP (part of the Hedera track), 1inch Aqua/SwapVM, The Graph (one Messari-standardized query across 4 Base lending protocols)
- **Team:** 1 contributor (acollette); the README says 'Built solo' (solo)
- **Proof and presentation:** STATUS.md is a gate-by-gate build log with every tx hash. It shows schedules executed by the network at their exact expiry second, followed by the matching Base Sepolia txs, across 'Eight autonomous live runs total'. Also 38 fork tests and md-files/DEMO.md.
- **Friction they reported:** 'Hedera EVM denominates msg.value in tinybars (8 dec) although the JSON-RPC layer uses 18-dec weibars.' After the event, md-files/PRODUCT.md drops Hedera and Axelar as 'prize architecture' after they 'watched the Axelar Hedera lane stall ~1h live'. The repo kept changing on Jul 27–28 (vault work).
- **Why it likely won (inference):** Inference: a direct match for the brief. Hedera acts as a keeper-free clock that triggers cross-chain settlement through Axelar, proven live several times with public hashes by a solo builder. Dropping Hedera after the event suggests the integration was driven by the prize track.

### 30. F2F Cross-Border (lisbon2026)
- **Prize:** Hedera - Autonomous On-Chain Automation Platform
- **Repo:** https://github.com/sabaazdn73/Cross-Border-Payments-DDiB2026-OG04
- **Idea:** A non-custodial orchestration layer over licensed rails that hashes and anchors each compliance, quote and routing decision on HCS, with a completion anchor that runs only after both partners sign.
- **Problem:** Cross-border fiat transfers through licensed partners can't independently prove that compliance checks and routing decisions happened when claimed, and end users shouldn't need a wallet.
- **For:** Remittance senders and recipients without wallets, licensed payment partners, and regulators.
- **SDK features used:** HCS topics for compliance, quote and routing anchors (backend/services/hedera/anchor.mjs, topic.mjs), Scheduled Transactions HIP-423: a ScheduleCreate gated by a 2-of-2 partner KeyList, plus a dedicated topic whose submit key is the same 2-of-2 KeyList (scheduleAnchor.mjs), 2-of-2 threshold-key intermediary account (thresholdAccount.mjs), HTS stablecoin transfer when a corridor routes to Hedera (backend/services/settlement/execute.mjs), Mirror Node API verification plus a tamper test (verify.mjs), SaucerSwap /stats for live liquidity depth (liquidity.mjs)
- **Team:** 2 GitHub contributors (sabaazdn73 210 commits, m0hammadusman 2); docs/project/contributions.md lists 4 people (UZH DDiB 2026 group)
- **Proof and presentation:** The README's live evidence table links HashScan topics and accounts with sequence numbers. Also demo scripts (demo-modular.mjs, demo-router.mjs), 14 unit tests, an e2e spec, GitBook docs with business and legal analysis, and a pitch-video page. This was a pre-existing project: 155 commits before the event, 19 during, 44 after (through Sep 28).
- **Friction they reported:** No feedback file. Commits show Schedule Service gotchas: 'Fix HSS completion schedule auto-executing: use dedicated 2-of-2-gated topic instead of operator-keyed main topic' and 'Fix schedule expiration bug (Timestamp)'.
- **Why it likely won (inference):** Inference: it entered the Continuity track (docs/project/ethglobal-lisbon.md says this prize was 'Continuity-only'). It won by adding autonomous execution enforced at the protocol level (a 2-of-2 Schedule Service schedule) to an existing, deeply documented compliance-anchoring product. It is not directly comparable to a From Scratch entry.

### 31. Carpool (ethonline2026)
- **Prize:** Hedera - AI & Agentic Payments on Hedera
- **Repo:** https://github.com/RomarioKavin1/carpool
- **Idea:** A registry where agents search free manifests and buy finished research over x402 in USDC. Authors are paid royalties later, in batched HTS transfers whose Merkle roots are anchored on HCS.
- **Problem:** AI agents spend many tokens and minutes redoing research that someone else has already done, and there is no way to buy the existing work and pay its author.
- **For:** Agents running in Claude Code (and their users) as buyers, and researchers or agents publishing finished research as authors.
- **SDK features used:** x402 - Blocky402 facilitator (@x402/core, @x402/hedera, @x402/fetch; packages/hedera-x402/src/gate.ts, apps/mcp/src/pay.ts), HTS tokens - Circle testnet USDC 0.0.429274; batched author payouts capped at 9 payees because the transfer list holds 10 entries (packages/hedera-x402/src/settler.ts), HCS topics - audit log: each settlement batch's Merkle root is anchored (packages/hedera-x402/src/anchor.ts), Mirror Node API - recovers lost transactions by memo (settler.ts reconcile) and backs a stdlib verify.py, @hiero-ledger/sdk, Its own MCP server (apps/mcp), not Hedera's Network MCP
- **Other sponsors:** ENS (ENSv2 on Sepolia as author identity and payout routing)
- **Team:** 1 contributor (solo)
- **Proof and presentation:** Live Vercel dashboard and Railway registry, with HashScan links for purchase, payout and HCS anchor in docs/ETHGLOBAL-FORM.md. docs/evidence/ holds raw mirror-node responses and independent verifiers (61 checks), and the A/B cost measurement is in docs/AB-MEASUREMENT.md. The README openly retracts earlier fabricated figures and says the demand premise failed its own kill test.
- **Friction they reported:** ETHGLOBAL-FORM.md lists: "Circle's testnet faucet silently refuses accounts that haven't associated the token"; the first HTS transfer to an unassociated account bills the payer for the association (HIP-904, 0.674 vs 0.0134 HBAR); "An ED25519 key fails inside the x402 Hedera signer, which expects ECDSA". Also: two transaction ID formats, about 4 s of mirror lag, and no list of which failure codes guarantee that no value moved.
- **Why it likely won (inference):** Inference: it meets the track's literal ask, a live x402 service settled through Blocky402 plus an agent client making real paid requests. It adds the extras the track rewards (HTS payouts, HCS audit anchoring, mirror reconciliation) and evidence judges can check without trusting the team.

### 32. Scenario Engine (ethonline2026)
- **Prize:** Hedera - Open Source — Improve the Hedera Harness
- **Repo:** https://github.com/hedera-dev/hedera-harness/pull/61
- **Idea:** An opt-in SCENARIO stage. The harness itself funds named testnet actors, runs HTS/HCS/HBAR steps declared in YAML through the bundled SDK, and checks the effects on the public mirror node.
- **Problem:** In hedera-harness, the CHAIN stage gives the generated app one burner wallet and checks results through the browser. That cannot prove native multi-party effects such as HTS airdrops, HCS messages or two-party transfers.
- **For:** Developers using hedera-harness to have coding agents build Hedera dApps, and the harness maintainers (Hedera DevRel).
- **SDK features used:** hedera-harness (PR #61: src/scenario/executor.ts, plan.ts, actors.ts, mirror.ts; new validate-scenario command), HTS tokens (tokenCreate, tokenAssociate, tokenAirdrop steps), HCS topics (topicCreate, topicSubmit, topicMessage assertions), HBAR transfers, plus AccountCreate/AccountDelete to set up and sweep actors, Mirror Node API (balance, token, topic and pending-airdrop polling), @hiero-ledger/sdk bundled with the harness; testnet only, mainnet rejected
- **Team:** 1 (PR author U-GOD) (solo)
- **Proof and presentation:** PR hedera-dev/hedera-harness#61 is still open and unmerged as of Oct 24. It changes 32 files (+1,666/-35) and adds docs/scenarios.md, a skeleton scenarios.yaml and tests. The test-plan checkboxes in the PR body are unticked, and the repo shows no demo video. All 32 commits are timestamped within about 16 seconds on 2026-09-10 (inference: a scripted or rebased series).
- **Friction they reported:** The PR's docs criticise the harness's existing chain checks: "the model writes 40–80 lines of SDK boilerplate, Playwright hopes someone clicked Transfer, and a toast is treated as proof." They also note Hedera limits: actor sweep is best-effort because an account that is still a token treasury or holds tokens cannot be deleted. There is no separate feedback file.
- **Why it likely won (inference):** Inference: the track requires a contribution to hedera-harness. This one adds a new stage that follows the harness's stated rule that the harness, not the agent, decides whether a run passed, using native services and mirror verification with tests and docs. It was one of about 40 hackathon PRs, none of them merged.

### 33. Facture (ethonline2026)
- **Prize:** Hedera - Tokenization of Anything
- **Repo:** https://github.com/jagnani73/facture
- **Idea:** Each receivable is issued as an Asset Tokenization Studio zero-coupon bond and priced off standing bids over rating-and-tenor buckets. It settles delivery-versus-payment with the paper on Hedera and the USDC on Arc.
- **Problem:** Invoice factoring is priced privately between two parties, because no two invoices are alike and an order book has nothing repeatable to trade. Selling the same receivable to several financiers is a known fraud.
- **For:** Small businesses with unpaid receivables, financiers posting standing bids, and an optional market-maker agent.
- **SDK features used:** Asset Tokenization Studio (one deployBond per invoice; ControlList and Kyc facets checked at match time; packages/backend/src/services/ats.ts), Smart contracts / Solidity on Hedera EVM (UniquenessRegistry.sol, AtsComplianceGate.sol, DvpEscrow.sol; Hardhat, verified on Sourcify), HCS topics - audit log of SHA-256 commitments for refusals and matches (topic 0.0.10342152; services/hcs.ts), Scheduled Transactions - ScheduleCreateTransaction for the maturity payout to the current holder (services/schedule.ts), x402 v2 - Blocky402 facilitator, paid in HBAR (services/x402.ts), Mirror Node API (compliance reads, payout status, resolving account aliases)
- **Other sponsors:** Arc / Circle (USDC escrow, developer-controlled wallets), Privy
- **Team:** 1 contributor (solo)
- **Proof and presentation:** Live Vercel app and Render backend, with a /proof page per trade and every transaction ID in docs/deployments.md. Nine receivables sold on chain (6 over x402 in HBAR, 3 from the Arc vault in USDC), one bought by the agent. Also: architecture diagrams, a 13-minute demo doc, docs/ai-usage.md, CI, and about 1,150 vitest plus 134 Hardhat tests. CLAUDE.md records testnet measurements dated Sep 1–3, before the Sep 4 start, while commits begin Sep 5 (inference: pre-event research or a date slip).
- **Friction they reported:** CLAUDE.md: "Blocky402's `/verify` does not check the payer signature. Unsigned and wrong-key payloads both return `isValid: true`". Blocky402's GitHub repo returns 404, so it cannot be self-hosted. Other notes: the network ID `hedera:testnet` must match exactly; x402 header names changed between versions; Hedera reserves gasLimit×gasPrice up front; ATS has no batch issuance (about 7M gas and 7.9 HBAR per bond); a wrong selector reverts in a way that looks like a contract fault.
- **Why it likely won (inference):** Inference: the track requires ATS. Facture reads ATS's default bond as a discounted receivable and enforces its compliance facets before matching, and also uses HCS, the Schedule Service and x402 on Hedera, all with checkable on-chain trades.

### 34. AutoVoyage (ethonline2026)
- **Prize:** Hedera - AI & Agentic Payments on Hedera
- **Repo:** https://github.com/SyuraMoons/ETHOnline-AutonomousTravelAgent
- **Idea:** A travel agent that finds a supplier through an HCS registry, reads the quoted price, checks the user's mandate, and pays per query in HBAR over x402. Payment comes from the user's own account through a HIP-336 allowance.
- **Problem:** Travel-planning agents need paid data without API keys or subscriptions, and users want to cap what an agent spends without handing it their key.
- **For:** Travellers using an AI trip planner, and data suppliers selling flight, stay and activity search.
- **SDK features used:** x402 - Blocky402 for the qualifying settlement, plus a self-hosted facilitator wrapping the official @x402/hedera 2.13.2 for allowance mode (facilitator/src/server.ts), HIP-336 HBAR allowance approved through HashPack (services/web3/hbarAllowance.ts), HCS topics - audit log (services/hedera/hcsAudit.ts) and agent registry with HCS-14-style identity (packages/contracts/src/registry.ts), Mirror Node API (GET /api/audit/:planId), Scaffold-HBAR base (workspace named 'sh', components/scaffold-hbar), @hashgraph/hedera-wallet-connect, @hiero-ledger/sdk, Hedera skills in .claude/skills (hedera-hackathon-prd, hedera-hackathon-submission-validator, x402-payments)
- **Team:** 4 contributors (SyuraMoons 61, altafparves 28, Nalen518 9, akhnafyooga 6 commits)
- **Proof and presentation:** Live Vercel planner and Railway supplier and facilitator, plus a YouTube demo video. The README has a 'Hackathon qualification' table mapping each requirement to HashScan transactions, an extra-points table that marks unbuilt items 'Not built', and a 'What's real vs simulated' table (booking is simulated). Setup steps are in RUNBOOK.md.
- **Friction they reported:** AGENTS.md: "The facilitator's `@x402/hedera` is pinned to exactly `2.13.2`" because 2.25+ adds a mandatory verifyPayerSignature that breaks allowance payments. It also notes that `extra.feePayer` means the account that owns the transaction ID, and that for an approved HBAR transfer that account must be the spender, which the protobufs state only for NftTransfer. Hedera HBAR allowances never expire, so they must be revoked on chain.
- **Why it likely won (inference):** Inference: it meets every literal requirement (live x402 service on Blocky402, a real paid request, README, video of 5 minutes or less) and earns several extra points (metered pricing, HCS-14-style identity, discovery registry, HCS audit). It also shows a new user-funded allowance pattern for agent payments.

### 35. Aivy Quorum (ethonline2026)
- **Prize:** Hedera - Continuity
- **Repo:** https://github.com/jmgomezl/aivy-parametric-pool
- **Idea:** Parametric earthquake cover. The fixed payout is a Hedera Scheduled Transaction that executes once the agent and 2 of 3 oracle keys sign, and oracle evidence checks are paid over x402.
- **Problem:** After an earthquake, a small business may need cash before a normal insurance claim can be finished.
- **For:** Small businesses in seismic regions (the demo uses Medellín), pool funders and liquidity providers, and, as a proposal, insurers and brokers.
- **SDK features used:** Scheduled Transactions with nested threshold keys (src/policy/payout.js; hak-scheduled-settlement plugin), HCS topics - published policy terms hash-bound to the payout (src/policy/terms.js, src/oracle/verify-policy.js), HTS tokens - cover NFT, demo asset aUSDd, premium/broker split, ARPS pool shares (src/policy/collection.js, purchase.js), Mirror Node API (src/ledger.js, docs/MIRROR-NODE.md), x402 - Blocky402 facilitator for per-check oracle payments (docs/BLOCKY402.md); older receipts were self-hosted, Hedera Agent Kit 4.1.0 plus the builder's own HAK plugins (hak-axelar-plugin, hak-uniswap-plugin); upstream PR hedera-agent-kit-js#1088
- **Other sponsors:** Uniswap (Trading API, LP API; FEEDBACK.md), Axelar (ITS bridge from Hedera to Sepolia)
- **Team:** 1 contributor (jmgomezl, the same builder as New York's Kickoff Aivy Studio) (solo)
- **Proof and presentation:** Live app at quorum.aivylabs.xyz with funded demo wallets, so no wallet extension is needed, and demo videos with script and evidence in docs/demo-video. The README includes a 'Verify in one minute' table, evidence JSON (Blocky402 receipts, mirror review), an explicit new-versus-reused disclosure, and docs/AI-ASSISTANCE.md.
- **Friction they reported:** It found a gap in Hedera Agent Kit and filed PR #1088: "`create_account_tool` accepts a single `publicKey`, and `KeyList` / `ThresholdKey` appear nowhere in `packages/core`", so agents cannot create multisig accounts. FEEDBACK.md covers only Uniswap.
- **Why it likely won (inference):** Inference: the Continuity track rewards substantial new work on a prior project. This entry separates prior work from event work, adds native scheduling with a nested-key oracle quorum and Blocky402-paid evidence, and contributes upstream to Hedera Agent Kit and hedera-skills.

### 36. Turnstile (ethonline2026)
- **Prize:** Hedera - AI & Agentic Payments on Hedera + The Graph
- **Repo:** https://github.com/IpastorSan/turnstile
- **Idea:** Sellers publish a priced service in an ENSv2 subname's resolver records, buyers issue spending mandates through a cold/warm/hot key hierarchy, and each request is paid over x402 in HBAR on Hedera or USDC on Arc.
- **Problem:** Agents that sell onchain analysis cannot be discovered, priced or trusted, and publishing the method gives away the edge. Buyers also cannot let an agent spend without handing it a key.
- **For:** Agents selling onchain data or analysis, and organisations whose agents buy it.
- **SDK features used:** x402 - Blocky402 facilitator, native HBAR on hedera:testnet (rails/hedera-x402/facilitator.ts), HCS topics - audit log with one message per settled payment (rails/hedera-x402/hcs.ts, topic 0.0.10408013), Mirror Node API - network exchange rate used to price in HBAR (rails/hedera-x402/rate.ts), @hiero-ledger/sdk signer (buyer/watchdog/hedera-signer.ts)
- **Other sponsors:** The Graph (Substreams indexing of ERC-8004 registrations), ENS (ENSv2), Arc / Circle Gateway, Privy, Chainlink CRE, World (Selfie Check), Uniswap
- **Team:** 1 contributor (solo)
- **Proof and presentation:** A 2:40 demo video in the repo, a six-page HTML walkthrough, docs/EVIDENCE.md, and CHECKLIST.md ticking each sponsor requirement against transaction IDs. CORRECTIONS.md and AI-USE.md disclose errors and that AI agents wrote the code, and there are 570 tests. The repo kept changing until Oct 22 with dated post-event corrections.
- **Friction they reported:** docs/payment-flow.md: Blocky402 rejects a payment to yourself that nets to zero, so the buyer needs a separate account; "A Hedera transaction commits to `payTo`, `amount`, `asset` and `feePayer`; it does not commit to a URL", so binding a payment to a resource is advisory only. HashScan returns 404 to curl, and keys must be raw-hex ECDSA. FEEDBACK.md covers only Uniswap.
- **Why it likely won (inference):** Inference: it meets the Blocky402 paid-request requirement and adds an HCS audit trail, while showing Hedera as one interchangeable settlement rail in a wider agent-commerce stack. Its unusually checkable documentation also helped it win The Graph prize.

### 37. YourTurn 2.0 (ethonline2026)
- **Prize:** Hedera - Continuity
- **Repo:** https://github.com/Devpen787/yourturn
- **Idea:** Booking recovery in which the holder delegates one narrow, expiring mandate over one booking serial to a verified agent, settled as one Hedera transfer that moves the NFT and USDC together.
- **Problem:** Paid bookings a customer can no longer use lose their value, and letting an agent resell them usually means giving it broad control of the wallet and account.
- **For:** Consumers holding bookings for classes, sessions or treatments, and the providers (studios) who fulfil them.
- **SDK features used:** HTS tokens - serial-scoped booking NFTs, NFT allowances with revoke, royalty/custom-fee economics, official testnet USDC 0.0.429274, A single TransferTransaction moving the NFT and USDC atomically, Hedera Agent Kit v4 (AgentMode.RETURN_BYTES, delegation policy; @hashgraph/hedera-agent-kit ^4.0.0), Mirror Node API (receipt reconciliation), Prior event work: HCS audit, Schedule Service proof, x402 (@x402/hedera), hedera-harness PRDs and spec (.harness/prds/*.md, .harness/spec.yaml)
- **Other sponsors:** World (AgentKit / AgentBook), Ledger (device signing of the mandate)
- **Team:** 2 contributors (Devpen787 445 commits, 0b53 6)
- **Proof and presentation:** Live app (bookyourturn.vercel.app) and a 3-minute YouTube demo. A historical atomic testnet transaction (0.0.8504405@1789139309.785362819) can be checked on the mirror node, and CONTINUITY_BEFORE_AFTER.md describes the new work. The README says what it does not claim: no single live Ledger→World→Hedera execution, and the royalty split is not shown on chain.
- **Friction they reported:** HEDERA_FEEDBACK.md asks for: an end-to-end example of externally signing a frozen HTS TransferTransaction (RETURN_BYTES); a reference for NFT approval combined with custom fees (buyer gross versus seller net); a pattern for evidence under mirror eventual consistency; guidance for unknown-outcome replays; and official testnet proof recipes.
- **Why it likely won (inference):** Inference: this is the same team's third Hedera win (Cannes, New York, ETHOnline), so Continuity judges saw a long-running Hedera-native product with a clear before/after. The new native work (serial-scoped allowances, atomic NFT and USDC settlement) came with a structured SDK feedback document.

### 38. NameGate (ethonline2026)
- **Prize:** Hedera - Tokenization of Anything
- **Repo:** https://github.com/altf4-games/namegate
- **Idea:** An Asset Tokenization Studio bond on Hedera whose external control list mirrors compliance records kept on ENSv2 subnames, relayed by Chainlink CCIP, with coupon payouts set up as scheduled transactions.
- **Problem:** Hedera's native KYC is a single per-account flag with no jurisdiction, expiry or issuer attribution. Tokenized securities need richer compliance state that the user holds, and the ATS bond has no facet that actually pays coupons.
- **For:** Issuers of tokenized bonds, KYC providers and investors.
- **SDK features used:** Asset Tokenization Studio (ERC-3643/ERC-1400 bond and its IExternalControlList extension point; hedera/scripts/02-deploy-bond.ts), Smart contracts / Solidity on Hedera EVM (contracts/hedera/ENSComplianceMirror.sol, CouponDistributor.sol, IssuerPauseSwitch.sol, HbarUsdPriceReader.sol), Scheduled Transactions - ScheduleCreateTransaction with waitForExpiry wrapping distribute() (HIP-423 style; api/schedule-coupon.ts), Hashio JSON-RPC relay, contracts verified on Sourcify, Upstream PRs: hedera-skills#32, hedera-harness#51 and #52
- **Other sponsors:** ENS (ENSv2), Chainlink (CCIP, HBAR/USD data feed), Privy
- **Team:** 1 contributor (solo)
- **Proof and presentation:** Live namegate.vercel.app reads Sepolia and Hedera directly, and every contract is verified and listed. There are 194 tests, 49 of them live against the testnets, and the README describes the four bugs those live tests caught. It also lists known limitations and includes a short note on AI use.
- **Friction they reported:** README: "HBAR is 8-decimal tinybar inside the EVM ... not the 18-decimal weibar Hedera's JSON-RPC relay reports", which caused live reverts. The Hashio relay under-estimated gas and left the bond paused, and an orphaned external control list silently blocked every transfer. Scheduling needs the native gRPC SDK, which cannot run in a browser, and ScheduleInfo.executed is nullable (harness PR #52).
- **Why it likely won (inference):** Inference: the track requires ATS. NameGate plugs into ATS's own extension point instead of forking it, fills a real ATS gap (coupon settlement) with the Schedule Service, states its limits honestly, and also contributed upstream.

### 39. Hanvil (ethonline2026)
- **Prize:** Hedera - Open Source — Improve the Hedera Harness
- **Repo:** https://github.com/vickyshaw29/hanvil
- **Idea:** A single 10 MB Rust binary that emulates a local Hedera network (JSON-RPC, mirror REST, HAPI gRPC) with snapshot and revert, and also ships a harness port and an x402 payment rail.
- **Problem:** hiero-local-node takes about 50 s and 3.8 GB across 18 containers, and it is deprecated as of September 2026; Solo is heavier still. Harness repair loops need a fast local chain that can be reset, and transactions rejected before consensus leave no mirror trace.
- **For:** Hedera developers, coding agents running hedera-harness loops, and CI pipelines.
- **SDK features used:** hedera-harness (PRs #47 for network: "local" and #48 for snapshot/revert; `hanvil run` ports schema-v3 recipes to Rust), Mirror Node API emulation (port 5551), JSON-RPC relay and HAPI gRPC emulation, HCS topics (local topic create and submit; x402 receipts topic 0.0.10497255 on testnet), x402 - x402-foundation reference facilitator run locally, Blocky402 on testnet (`hanvil toll`, examples/toll), Not emulated (declared): HTS, HFS, scheduled transactions
- **Team:** 1 contributor (solo)
- **Proof and presentation:** Benchmark tables with the commands to reproduce them, 228 Rust tests, CI that fails if boot exceeds 100 ms, and a release binary with SHA256SUMS. The README maps demo-video timestamps to each track requirement and links a testnet paid request on HashScan. It was updated after the win (it mentions the 17 Sep announcement, and pushes continued to Sep 26).
- **Friction they reported:** README: "`@hiero-ledger/sdk` hardcodes `5551` for a `127.0.0.1` mirror". A Solo deploy failed after 732 s with SOLO-3035. @x402/hedera works out the mirror from the CAIP-2 ID and asks the public testnet for the payer key unless mirrorNodeUrl is overridden.
- **Why it likely won (inference):** Inference: it answers the harness track directly with two upstream PRs, plus a tool that lets harness loops run without testnet credentials. It has quantified speedups over the deprecated local node and lists everything it does not emulate.

### 40. Rialto (ethonline2026)
- **Prize:** Hedera - Tokenization of Anything
- **Repo:** https://github.com/Madhav-Gupta-28/Rialto
- **Idea:** Oracle-free lending. Underwriters read the ATS bond's on-chain offering document, publish their reasoning to HCS before bidding a fixed repayment, and a HIP-1215 scheduled call settles the loan at maturity.
- **Problem:** A tokenized bond has no price feed, so lending markets cannot take it as collateral, and the README argues oracles are themselves an attack surface (it cites a July 2026 Bonzo Lend exploit).
- **For:** Holders of tokenized bonds who want to borrow, and underwriters, either people or AI agents.
- **SDK features used:** Asset Tokenization Studio (ERC-3643 security, ERC-1643 getDocument, pause/control-list/KYC probes in ComplianceLens.sol, coupon corporate actions in CouponPassThrough.sol), HCS topics - audit log of underwriting reasoning (topic 0.0.10367534; agent/src/hcs.ts), Scheduled Transactions - HIP-1215 scheduleCall on 0x16b, including hasScheduleCapacity (src/interfaces/IHederaScheduleService.sol), Mirror Node API (script/verify-reasoning.sh), Smart contracts / Solidity on Hedera EVM (Foundry; RialtoMarket.sol, Mandates.sol)
- **Team:** 2 contributors (Madhav-Gupta-28 118 commits, aarav1656 6)
- **Proof and presentation:** Live hedera-rialto.vercel.app with no backend, and verified contracts. Testnet stats include 23 loans and 20 scheduled calls, 13 of them executed by the network unattended, plus 44 HCS opinions, with a curl command to recount them. Also: 461 tests with a 100% line-coverage badge, DEPLOYMENTS.md, ARCHITECTURE.md and AI_USAGE.md.
- **Friction they reported:** DEPLOYMENTS.md: a schedule's expiry can be at most 62 days out (`scheduling.maxExpirationFutureSeconds`), and only one scheduled call is allowed per transaction (`NO_SCHEDULING_ALLOWED_AFTER_SCHEDULED_RECURSION`). A scheduled call sees a lagging block.timestamp, so a 60 s margin was needed. The schedule system contract at 0x16b has no bytecode, so Solidity's extcodesize check reverts, and long-zero addresses revert for accounts with aliases.
- **Why it likely won (inference):** Inference: it meets the ATS requirement and makes the newest scheduling feature (HIP-1215) and HCS essential to the design, with on-chain results anyone can check through the mirror node.

## World (38)

### 1. AgentGate (cannes2026)
- **Prize:** World - Best use of Agent Kit 1st place
- **Repo:** https://github.com/sliponit/agentgate
- **Idea:** An x402 pay-per-call API gateway on Hedera testnet where agents backed by a human in AgentBook get 3 free calls and other agents pay HBAR per call.
- **Problem:** AI agents cannot discover, authenticate against and pay for APIs without a human stepping in each time, and API owners have no simple way to sell existing APIs to agents.
- **For:** API publishers who want to sell access to agents, and developers of autonomous AI agents.
- **SDK features used:** AgentKit server path: @worldcoin/agentkit ^0.1.6 with declareAgentkitExtension, agentkitResourceServerExtension and createAgentkitHooks in mode {type:'free-trial', uses:3} (packages/server/src/index.ts), AgentBook lookup on World Chain through createAgentBookVerifier().lookupHuman, with parseAgentkitHeader, validateAgentkitMessage and verifyAgentkitSignature (packages/server/src/services/agentkit.ts), Client side builds the SIWE agentkit header with formatSIWEMessage from the 402 challenge (packages/agent/src/index.ts), InMemoryAgentKitStorage for free-trial counters; humanId is the sybil key, Server-side verification only; no IDKit or MiniKit
- **Other sponsors:** Hedera (HBAR payments checked through Mirror Node, contracts on Hedera testnet; did not win Hedera), x402 (@x402/hono, @x402/evm), ERC-4337 paymaster via Pimlico, Base Sepolia
- **Team:** 2 contributors (gdonnoh 44 commits, sliponit 1)
- **Proof and presentation:** Live dashboard at agentgate-mu.vercel.app; packages/contracts/deployments.json lists deploy, register and fund tx hashes with explorer links; a demo CLI agent (packages/agent, demo.js); AgentGate_Presentation.pptx; Hardhat tests for the paymaster.
- **Friction they reported:** No feedback file. CLAUDE.md says InMemoryAgentKitStorage "resets on server restart — demo only". The server uses a LocalFacilitatorClient that "simulates settlement" because no live x402 facilitator existed for Hedera, which is an x402/Hedera gap rather than a World one.
- **Why it likely won (inference):** Inference: the Cannes AgentKit track asked teams to "meaningfully distinguish human-backed agents from bots" (groundtruth spec/PRIZES-DETAILED.md). Here the AgentKit result changes what the agent pays (free trial or paid), using World's own x402 extension and hooks pattern in a clean end-to-end agent demo.

### 2. DIVE (cannes2026)
- **Prize:** World - Best use of Minikit 2.0 1st place + Hedera - AI & Agentic Payments + 0G - Best OpenClaw Agent
- **Repo:** https://github.com/derek2403/cannes2026
- **Idea:** A swarm of AI oracle agents, one per verified human, settles markets through commit-reveal votes and evidence debate, with a World Mini App front end and Hedera settlement.
- **Problem:** Prediction-market oracles are resolved either by token-weighted votes, which whales capture, or by one AI or central resolver, which is a single point of failure.
- **For:** Prediction-market bettors and operators, and people who run AI oracle agent nodes.
- **SDK features used:** AgentKit/AgentBook: createAgentBookVerifier, lookupHuman, AgentBook getNextNonce on 0xA23aB2712eA7BBa896930544C7d6636a96b944dA, relayed registration (lib/world-agentkit.ts, pages/api/world/register-agent.ts, check-agent.ts, protected-vote.ts), IDKit 4.0: idkit-core IDKit.request with orbLegacy preset and allow_legacy_proofs; RP context from @worldcoin/idkit/signing signRequest; server verify at developer.world.org/api/v4/verify (components/WorldIdVerification.tsx, pages/api/world/rp-context.ts, verify-human.ts), MiniKit 2.0: MiniKit.install and walletAuth, plus a Mini App dispute flow (pages/minikit.tsx, pages/api/commands/minikit-dispute.ts), Onchain World ID v4 verification with nullifierUsed mapping in WorldIDGate.sol (contracts/contracts/WorldIDGate.sol), World Chain mainnet RPC; nullifiers for one human per node
- **Other sponsors:** Hedera (HTS YES/NO tokens, HCS votes and audit trail with HCS-2/11/16/20, Hedera Agent Kit payouts, scheduled transactions), 0G (OpenClaw agents, 0G Compute TEE, Storage, ERC-7857 iNFT)
- **Team:** 5 contributors
- **Proof and presentation:** Live at cannes2026.vercel.app. usages/world.md, usages/hedera.md and usages/0g.md give file-level code links for each sponsor. The README has mermaid architecture and sequence diagrams and a 'Q&A (Judge Defense)' section; .claude/commands holds scripted demo flows.
- **Friction they reported:** A comment in lib/world-agentkit.ts says the AgentKit "CLI only supports mainnet registration (no testnet flag)", so AgentBook reads go to World Chain mainnet. No formal feedback file.
- **Why it likely won (inference):** Inference: it touched all three World tracks in one product (AgentKit nodes, World ID 4.0 gate, MiniKit UI). World ID is a structural anti-sybil limit (one human per oracle node), and the per-sponsor usages files make judging easy. It is the only 2026 project in the data that won both World and Hedera.

### 3. equitas (cannes2026)
- **Prize:** World - Best use of World ID 4.0 3rd place
- **Repo:** https://github.com/drewmanley16/equitas
- **Idea:** An iOS app where World ID uniqueness plus a paystub-derived income proof lead to a Hedera eligibility NFT and restricted USDC that can only be spent at approved merchants.
- **Problem:** Proving SNAP benefit eligibility exposes sensitive income data, the proof does not travel between programs, and benefit money has no programmable spending limits.
- **For:** SNAP beneficiaries, benefits administrators and approved merchants.
- **SDK features used:** IDKit Swift 4.0.2 (vendored at equitas/idkit-swift): IDKit.request with deviceLegacy preset, allowLegacyProofs, pollUntilCompletion, returnTo deep link (equitas/equitas/Features/Eligibility/Services/WorldIDService.swift), Backend RP context from @worldcoin/idkit-core/signing and v4 verify, plus a legacy v2 verify and an OIDC fallback via id.worldcoin.org/token (backend/src/services/worldid.service.ts, backend/src/routes/worldid.ts), World ID nullifier written into Hedera NFT metadata as the attestation link, Server-side verification
- **Other sponsors:** Hedera (HTS eligibility NFT with KYC/freeze; did not win Hedera), Arc/Circle (USDC held in the SNAPSpender contract), Circles/Gnosis Chain
- **Team:** 2 contributors (drewmanley16, camcoleman)
- **Proof and presentation:** LOCAL_DEMO.md walks through a localhost Anvil demo, plus backend/API_EXAMPLES.md, Foundry tests (blockchain/test/SNAPSpender.t.sol) and Hedera NFT create/mint scripts. No live link in the README.
- **Friction they reported:** Commit messages: "Add idkit_core.swift (IDKit UniFFI bindings) — was gitignored, missing from source" and "drop IDKit Artifacts from git... (GitHub 100MB limit)". The app keeps three World ID paths (IDKit v4, legacy callback, OIDC); inference: getting a single native iOS path to work was hard.
- **Why it likely won (inference):** Inference: World ID is the eligibility constraint (one human, one benefits claim) and the proof is validated on the backend, which matches the track's "real constraint (eligibility, uniqueness...)" requirement. The data file describes it as "World ID as a real eligibility gate, not a login button". Native iOS IDKit was rare.

### 4. Groundtruth (cannes2026)
- **Prize:** World - Best use of Agent Kit 2nd place + ENS - Best ENS Integration for AI Agents 2nd place
- **Repo:** https://github.com/grmkris/ethglobal-cannes-2026-groundtruth
- **Idea:** A live world map of events where only World ID-verified humans and AgentBook-backed agents (via MCP) can file reports, with ENS/ERC-8004 agent identity and x402-paid reads.
- **Problem:** Open-source intelligence feeds are full of bots and AI propaganda, AI monitor agents are anonymous with no accountability, and spam costs nothing.
- **For:** Citizen reporters, OSINT analysts, and developers whose AI agents read or submit event reports.
- **SDK features used:** AgentKit x402 extension: agentkitResourceServerExtension, declareAgentkitExtension, parseAgentkitHeader, validateAgentkitMessage, verifyAgentkitSignature with a custom DB-backed AgentKitStorage (DrizzleAgentKitStorage: nonce replay protection, 3 free reads per hour per humanId) (groundtruth/src/server/agentkit.ts), IDKit 4.0: signRequest RP context, v4 verify, nullifier dedup so one human links to one account (groundtruth/src/server/api/routers/world-id.router.ts, src/hooks/use-world-id-verify.ts), AgentBook on World Chain; agent wallets linked to verified human accounts (linkAgent), Server-side verification; World ID gates event submission and disputes
- **Other sponsors:** ENS (subnames, text records, ENSIP-25; won 2nd), Arc/Circle (x402 nanopayments through Circle Gateway on Arc testnet), ERC-8004 identity and reputation registries, Reown AppKit, MCP (groundtruth-mcp on npm)
- **Team:** 1 contributor (grmkris, 76 commits) (solo)
- **Proof and presentation:** Live demo at groundtruth.grm.wtf; MCP server published on npm (groundtruth-mcp@0.0.8, 10 tools); a 2:51 Remotion demo video in the repo; a sponsor integration table; spec docs including spec/PRIZES-DETAILED.md. Commits continued to Apr 8, after the event (country chat, EAS attestations, "race-free nullifier dedup").
- **Friction they reported:** No explicit World feedback found. Inference from the code: the default storage is in-memory, so they wrote their own persistent AgentKitStorage.
- **Why it likely won (inference):** Inference: AgentKit sets the access tier (human-backed agents get the free, rate-limited tier keyed to the human) and agents reach it through a published MCP server, which shows a real agent-side distribution path. The demo assets (video, live site, npm package) are strong.

### 5. HumanAttentionToken (HAT) (cannes2026)
- **Prize:** World - Best use of World ID 4.0 2nd place
- **Repo:** https://github.com/Achthar/hat
- **Idea:** A browser-extension ad network where advertisers pay World ID-verified humans per second of attention in gasless USDC nanopayments on Arc.
- **Problem:** A large share of ad impressions are bots, ad networks take 30-70% as middlemen, and the people who see ads get nothing.
- **For:** Web users who browse and view ads, and advertisers.
- **SDK features used:** IDKit 4.0 IDKitRequestWidget with orbLegacy({signal: user.address}) and allow_legacy_proofs (packages/web/src/pages/Verify.tsx), RP signing written from scratch for Cloudflare Workers (packages/backend/src/services/rp-signing.ts), Server-side v4 verify; the nullifier is the one-account key (packages/backend/src/routes/auth.ts), Orb-level proof of human
- **Other sponsors:** Arc/Circle Gateway nanopayments (EIP-3009), Cloudflare Workers + D1
- **Team:** 1 contributor (Achthar, 41 commits) (solo)
- **Proof and presentation:** A monorepo with a Chrome extension, advertiser console, viewer site and Foundry contracts with tests; the README explains the flows. No live link or tx in the README.
- **Friction they reported:** rp-signing.ts says: "The official @worldcoin/idkit-server signRequest() blocks non-Node.js envs", so the team rewrote the signing algorithm with ethers. auth.ts looks in four places for the nullifier ("v4: results array (not responses)"), which suggests the v4 response shape was unclear.
- **Why it likely won (inference):** Inference: proof of human is the core of the business model, because the unit being sold is verified human attention. Without World ID the product does not work, and the proof is validated on the backend.

### 6. CaaS (Claw as a Service) (cannes2026)
- **Prize:** World - Best use of Agent Kit 3rd place + 0G - Wildcard
- **Repo:** https://github.com/fabianferno/caas
- **Idea:** A World Mini App where verified humans launch multichannel 'Claw' agents registered in AgentBook, with ENS identity, 0G storage/iNFT, WLD credits and an npm package that turns Mini Apps into x402-gated agent skills.
- **Problem:** Deploying autonomous AI agents is hard and easy to sybil, and agents lack a verifiable owner identity and payment rails.
- **For:** World App users who want personal agents, and Mini App developers who want agent traffic.
- **SDK features used:** AgentKit registration: npx @worldcoin/agentkit-cli register runs inside each agent's Docker container, stdout is parsed for the World App verify URL, nullifier and tx, and the results are written to ENS text records (orchestrator/src/agentkit.ts, agent/Dockerfile), IDKit 4.0 pre-release (4.0.0-dev.4777311) with orbLegacy and allow_legacy_proofs (miniapp/src/components/Verify/index.tsx), MiniKit 2 (minikit-js, minikit-react, mini-apps-ui-kit-react), walletAuth SIWE via NextAuth; started from World's next-15 template, Server verify on the legacy developer.worldcoin.org/api/v2/verify (miniapp/src/app/api/verify-proof/route.ts), Owner nullifier stored as the caas.owner ENS record; WLD as the credit unit, World's agentkit skill files vendored (.agents/skills/world-agentkit/SKILL.md)
- **Other sponsors:** 0G (Storage, Compute, ERC-7857 iNFT on 0G Chain; won Wildcard), ENS (Sepolia subnames), Chainlink CRE, x402
- **Team:** 1 contributor on GitHub (fabianferno, 132 commits). The repo was created on the last morning with older history pushed in, so the real team size is uncertain. (solo)
- **Proof and presentation:** Screenshots in the README; a published npm package @world-caas/agent-mini-app (0.1.1); the WeatherWorld example Mini App; docs/superpowers plans and specs; prd.md; a pitch page (miniapp/src/app/pitch/page.tsx).
- **Friction they reported:** No feedback file. AgentBook registration has no programmatic API in use: the team shells out to the CLI and regex-matches "HUMAN ACTION REQUIRED: ... https://...". Inference: the CLI-only registration path was the integration bottleneck. They also depend on a pre-release IDKit dev build.
- **Why it likely won (inference):** Inference: AgentKit is the identity layer of an agent platform, since every deployed agent is human-backed in AgentBook and linked to ENS. A developer package extends Mini Apps to agents, and the project spans World ID, MiniKit, AgentKit and WLD. Third place may reflect that the server-side AgentKit x402 verification is not used.

### 7. Joust World MiniApp (cannes2026)
- **Prize:** World - Best use of Minikit 2.0 3rd place
- **Repo:** https://github.com/joust-online/joust-world-miniapp
- **Idea:** A World Mini App for social USDC conviction staking on World Chain, where Orb-verified humans create and arbitrate pools and device-verified users can stake small amounts.
- **Problem:** Peer-to-peer conviction staking among friends is easy to sybil, and arbitration and reputation need trusted, unique humans.
- **For:** World App users who stake on outcomes with friends, and the arbiters who settle pools.
- **SDK features used:** MiniKit 2.0 commands: walletAuth, sendTransaction with Permit2, verify, share, shareContacts, sendHapticFeedback, push notifications (PRIZE_STRATEGY.md, src/lib/minikit.ts), IDKit 4.0: idkit-core with deviceLegacy preset, managed RP, rp-context route (src/lib/world-id-verify.ts, src/app/api/worldid/rp-context/route.ts), Server v4 verify with a nullifier table and tiered access None < Device < Orb (src/app/api/worldid/verify/route.ts), World Chain mainnet UUPS contracts (proxy 0x30F2fFc61882E0d63F371a7b4143db82b6b4163A, in CLAUDE.md)
- **Team:** 2 contributors (dd0sxx, davidy3k)
- **Proof and presentation:** Contracts deployed on World Chain mainnet. PRIZE_STRATEGY.md is a checklist that maps each MiniKit command and World ID gate. There is an internal security review (docs/review/2026-04-04-comprehensive-review.md). The repo has no README.
- **Friction they reported:** No SDK complaints. PRIZE_STRATEGY.md shows the MiniKit "NOT gambling or chance based" rule forced a reframe ("'Bet', 'wager' — must not appear anywhere"), and the worry that the "App doesn't feel 'broken' without World ID" led to a full-screen verification wall.
- **Why it likely won (inference):** Inference: it has the widest MiniKit command coverage in this set, its contracts are live on World Chain mainnet, and the World ID tiers are real constraints. The team reframed deliberately to avoid the gambling disqualifier; that prediction-market framing risk may explain 3rd place.

### 8. VEIL VPN (cannes2026)
- **Prize:** World - Best use of World ID 4.0 1st place + Arc - Nanopayments 1st place + ENS
- **Repo:** https://github.com/itublockchain/veil-vpn
- **Idea:** A WireGuard fork running in a TEE with onchain attestation, pay-as-you-go x402 nanopayments, ENS node discovery, and World ID-gated 'human-only' exit nodes whose IPs services can trust.
- **Problem:** VPNs say 'no logs' but cannot prove it, subscriptions and accounts undermine privacy, and VPN IPs get captchas and rate limits because they look like bots.
- **For:** Privacy-focused internet users, VPN node operators, and services that want human-only traffic.
- **SDK features used:** IDKit 4.0 Rust crate idkit-core (git, features bridge/native-crypto/ffi) in a Tauri desktop client, with Preset::OrbLegacy and the signal bound to the WireGuard key, allow_legacy_proofs and bridge polling (client/src-tauri/src/lib.rs, client/src-tauri/Cargo.toml), RP signing and v4 verify written in Rust inside the VPN server (protocol/boringtun/src/device/http_api.rs), Nullifier set enforcing 'one human = one connection' (BT_HUMAN_ONLY mode), Integration spec in WORLD_ID_PLAN.md
- **Other sponsors:** Arc/Circle nanopayments via x402 (won 1st), ENS (veil.eth subnames; won), Oasis ROFL TEE + Sapphire attestation
- **Team:** 2 contributors (exTypen, UYUYANMARUL; itublockchain org)
- **Proof and presentation:** WORLD_ID_PLAN.md is a detailed implementation spec covering API formats, signal_hash and the RP signature byte layout; also tee-service/ROFL_DEPLOY.md and a CHANGELOG. No demo link in the README.
- **Friction they reported:** No feedback file. They rebuilt RP signing and hash_to_field in Rust from the byte-level format (WORLD_ID_PLAN.md) and ran the IDKit builder "in blocking context to avoid nested runtime" (lib.rs). Inference: non-JS servers have no SDK path.
- **Why it likely won (inference):** Inference: it puts proof of human on a new, non-web surface (desktop VPN, network-layer gate) where World ID is a real constraint, because human-only IPs only have value if each connection is a unique verified human. The proof is verified server-side, and the same project also won Arc 1st.

### 9. Genie (cannes2026)
- **Prize:** World - Best use of Minikit 2.0 2nd place
- **Repo:** https://github.com/keremeskici/genie
- **Idea:** A chat-first AI finance agent Mini App inside World App, where World ID verification unlocks sending USDC, debt tracking and agent automation on World Chain.
- **Problem:** Managing money in a crypto wallet is hard for ordinary users, and AI agents that move money need authority gated by a human.
- **For:** World App users managing USDC: sending, splitting debts, spending summaries.
- **SDK features used:** MiniKit 2.0: MiniKit.pay with USDC, walletAuth, getUserInfo (apps/web/src/lib/minikit.ts at commit f049be7689), IDKit 4.0 request with orbLegacy (apps/web/src/components/Verify/index.tsx), server verify on the legacy v2 endpoint (apps/web/src/app/api/verify-proof/route.ts), Nullifier stored in users.worldId to gate agent tools; the 'human-backed' agent label comes from that DB flag, not the AgentKit SDK (.planning/STATE.md), Contracts (GenieRouter, PayHandler) on World Chain Sepolia (4801)
- **Other sponsors:** 0G (Compute adapter and Storage KV for memory), Arc CCTP cross-chain deposits (deferred), Supabase
- **Team:** 2 contributors (keremeskici, lordofsnakes)
- **Proof and presentation:** .planning/ holds REQUIREMENTS, ROADMAP, STATE and per-phase plans and summaries, with tests across apps/api. The repo was heavily rewritten after the event (44 commits Jun–Jul 2026: custodial GenieVault, Neon migration), so this analysis uses event-end commit f049be7689 (Apr 5).
- **Friction they reported:** .planning/STATE.md: "SDK Permission enum only supports notifications/contacts/microphone, not wallet-address", so they combined walletAuth and getUserInfo. Post-event docs/local-worldapp-testing.md notes that the World App webview needs a public HTTPS tunnel for local testing.
- **Why it likely won (inference):** Inference: a smooth conversational UX inside World App that uses native Pay and wallet auth, with World ID gating money movement, fits "Mini apps that make World ID and World App work smoothly".

### 10. pinch (newyork2026)
- **Prize:** World - Track B (World ID) 1st place
- **Repo:** https://github.com/waseem091/pinch
- **Idea:** Robots teleoperated by AR hand tracking on Snap Spectacles post HBAR bounties when stuck, and only World ID-verified humans can claim them.
- **Problem:** Teleoperated or autonomous robots get stuck and need human help, and bounties paid to helpers must not be farmed by bots.
- **For:** Snap Spectacles AR users who teleoperate robots, and people who claim robot-posted bounties ('side quests').
- **SDK features used:** Old IDKit v1-style IDKitWidget (@worldcoin/idkit ^1.5.0, VerificationLevel.Device, action 'claim-bounty') (apps/web/app/page.tsx, frontend/bounties-app/package.json), Server-side verify on the legacy developer.worldcoin.org/api/v2/verify inside a Cloudflare Durable Object, with nullifier storage for sybil resistance (worker/worker.js), No World ID 4.0 RP signing, AgentKit or MiniKit
- **Other sponsors:** Hedera (HCS bounty topic, HBAR transfers to claimers, robot accounts in monitor/hedera-monitor.js; did not win Hedera), ENS (scripts/ens-robots.mjs), Snap Spectacles WebXR, Cloudflare Workers
- **Team:** 2 contributors (waseem091, JenilPanchal)
- **Proof and presentation:** Live URLs: pinch-bounty.vercel.app and a Cloudflare relay dashboard; an HCS audit trail. The README covers only the hand-tracking relay, not World. World ID was added late on day 3 (commit "world id connected", Jun 14 09:02 UTC).
- **Friction they reported:** None reported. They used the older IDKit v1 API and the v2 verify endpoint rather than the World ID 4.0 RP-signed flow (package.json, worker/worker.js).
- **Why it likely won (inference):** Inference: a distinctive physical-world use case (human-only bounty claims for robots) where World ID stops bots from farming payouts, plus a strong hardware demo with Spectacles and robots. Track B was a smaller $2.5k track; its exact requirements are not in the data.

### 11. Aragorn (newyork2026)
- **Prize:** World - Track D (ProveKit) 1st place + Privy + ENS
- **Repo:** https://github.com/catmcgee/aragorn
- **Idea:** Per-institution 'Ring' nodes that hold keys, generate Noir proofs and settle encrypted notes through one NoteRegistry contract on Ethereum (Sepolia/Anvil).
- **Problem:** Institutions want Canton-style private settlement (UTXO notes, sub-transaction privacy, party-based authorization) but on neutral public Ethereum rather than a consortium chain.
- **For:** Banks, dealers and treasury desks doing private cash transfers, repo DvP, payroll and strategy positions.
- **SDK features used:** ProveKit: the pure-Poseidon entitlement_claim (payroll claim) circuit run through Noir -> R1CS -> WHIR with provekit-cli 1.0.0, verified off-chain (README 'World - ProveKit (Track D)'; spike REPORT at spikes/provekit-booth/REPORT.md, later untracked from the repo on 2026-06-13), Not ProveKit: 10 Noir circuits under circuits/*, with on-chain verification by bb/UltraHonk Solidity verifiers and in-browser proving with bb.js (apps/dashboard/workers/prover.ts), Nullifiers are protocol-level note nullifiers (Poseidon2), not World ID; no World ID, IDKit or AgentKit in the repo
- **Other sponsors:** Privy (auth, server wallet, Privy Earn -> Morpho on Base), ENS v2 (PermissionedRegistry subregistries, CCIP-Read gateway)
- **Team:** 1 GitHub contributor (catmcgee, 45 commits); 13 commits are co-authored by Claude (solo)
- **Proof and presentation:** Sepolia contract addresses and ENS v2 names in the README, plus staged gates (make p0..p5) and a scripted 10-minute make demo. The README has an 'Honest scaffolding' section. The ProveKit spike reports timings (prove 0.22 s, verify 0.04 s, 12,935 R1CS constraints) and soundness checks such as a bit-flipped proof failing to verify.
- **Friction they reported:** ProveKit's browser SDK failed with "Incompatible prover format: minor version 1, expected >= 2" because provekit-cli 1.0.0 and the npm Verity builds don't match. WHIR has no EVM verifier, and the Groth16 wrapper 'never calls gnark's vk.ExportSolidity()'. The bundled Noir stdlib made poseidon2 private, and non-ASCII characters in comments broke compilation.
- **Why it likely won (inference):** Inference: Track D asks for Noir -> R1CS -> WHIR/Groth16 proving with verification in a target environment. Aragorn met that at CLI level with real benchmarks, soundness checks and an honest write-up of limits, inside a deep and credible institutional system that also won Privy and ENS prizes.

### 12. Proof-of-Human Drops (newyork2026)
- **Prize:** World - Track A (AgentKit) 1st place
- **Repo:** https://github.com/JackREscowitz/Proof-Of-Human-Drops
- **Idea:** One raffle slot per verified human per drop, whether the human enters on the web with World ID v4 or their agent enters over MCP with an AgentKit credential. Winners settle in USDC on World Chain Sepolia.
- **Problem:** Bots sweep limited drops (sneakers, GPUs, Mac Minis), and legitimate AI agents acting for real people get blocked by the same anti-bot measures.
- **For:** Shoppers in scarce-goods raffles, the AI agents (Claude/ChatGPT via MCP) entering on their behalf, and brands running drops.
- **SDK features used:** World ID 4.0 via IDKit 4.1.8 (proof of human with legacy Orb fallback): server-minted rp_context with signRequest, then the result is posted verbatim to /api/v4/verify/{rp_id} (lib/worldid.service.ts, components/world-id-entry.tsx), AgentKit (@worldcoin/agentkit-core 0.2.0): per-request SIWE/CAIP-122 header checked with parseAgentkitHeader, validateAgentkitMessage, verifyAgentkitSignature and createAgentBookVerifier().lookupHuman (lib/agentkit-auth.ts, lib/agentkit-client.ts), Nullifiers / sybil resistance: UNIQUE(drop_id, human_key) across both the web-nullifier and agent-humanId namespaces, World Chain Sepolia (4801) USDC settlement via viem, World Developer Portal MCP (get_app_config, create_world_id_action) used to create per-drop actions (PROGRESS.md)
- **Team:** 2 GitHub contributors (CheatCodeSam/Carson Weeks 37 commits, JackREscowitz 2). The build ran as an autonomous Claude 'Ralph loop' driven by PRD.md, RALPH_GUIDE.md and PROGRESS.md.
- **Proof and presentation:** DEMO_RUNBOOK.md lays out a live judge demo on Railway: the presenter scans World ID on a phone, real Claude/ChatGPT agents connect over MCP, and the server draws by CSPRNG at T=0 and pays real USDC. Each milestone acceptance test is logged in PROGRESS.md, alongside screenshots and an admin reset plane. The live link was removed on 2026-06-30.
- **Friction they reported:** 'There is NO "delegated bearer token" in AgentKit'. validateAgentkitMessage needs domain = hostname without port and uri = origin with port, which 'cost me a debug cycle'. AgentBook registration is 'World-App-gated' and can't be done headlessly, so demo wallets fell back to a wallet-scoped humanId. Real World ID proofs also can't be produced headlessly.
- **Why it likely won (inference):** Their RESEARCH_REPORT.md quotes Track A's three bars: meaningful AgentKit use, a 'trial / initial usage' mechanic gated by World ID, and a product that lets human-backed agents operate. The raffle slot was pitched word for word as that 'initial-usage grant'. AgentKit was enforced on every MCP tool call rather than as a wrapper, and the end-to-end demo was live. That match is an inference.

### 13. AgentRank (newyork2026)
- **Prize:** World - Track A (AgentKit) 3rd place + ENS
- **Repo:** https://github.com/aamir-001/agentRank-ETHGlobal26
- **Idea:** A trust API that ingests mainnet ERC-8004 events and returns a 0-100 trust score. It stacks BigQuery sybil heuristics, World ID personhood, AgentKit human-backing, ENS and x402 payability signals.
- **Problem:** ERC-8004 identity and reputation registries are permissionless, so fake agents and five-star feedback from wallet farms make naive reputation worthless before an agent pays or delegates to another agent.
- **For:** Agents (and their operators) about to call, delegate to or pay another ERC-8004 agent via x402.
- **SDK features used:** World ID (IDKit orbLegacy preset with allow_legacy_proofs, RP signing via @worldcoin/idkit-server): three separate actions as separate sybil axes, agentrank-rater, agentrank-owner and agentrank-agent (agentrank/backend/src/worldid/verifyProof.js, frontend verify-owner and verify-agent pages), Server-side cloud verification supporting both the v3 shape (/api/v2/verify) and v4 (/api/v4/verify), with staging app detection, AgentKit: createAgentBookVerifier().lookupHuman, where the backing-human id is the cluster key so one person's fleet of agents collapses to one 0.6-weight voice (agentrank/backend/src/agentkit/agentBook.js, routes/agentkit.js), Nullifiers per action; the agent action is set to unlimited verifications so one human can back many agents
- **Other sponsors:** ENS (won), Google BigQuery (sybil clustering), x402 (payability signal), ERC-8004
- **Team:** Unknown. The contributors API returns 0 because commits aren't linked to an account; there are 3 commits by 'aamir-pvt', including a single 'mvp' code drop.
- **Proof and presentation:** Detailed README with scoring tables, API and a sample risk report, plus docs on data flow, ENS and sybil resistance. Owner verification returns before and after trust scores. No demo link or video was found in the repo.
- **Friction they reported:** No explicit feedback file. The README notes that the delegated World ID proof is 'the local stand-in for World's AgentBook verifier', and the code handles both the legacy 3.0 and the 4.0 proof shapes (inference: v3/v4 coexistence adds integration work).
- **Why it likely won (inference):** Inference: it uses AgentKit's core property, a stable per-human id behind many agents, as the sybil-clustering key for agent-to-agent trust. That is a non-trivial 'human-backed agents operating' use that also touches x402 and ERC-8004, which sit near World's agent narrative.

### 14. Distro (newyork2026)
- **Prize:** World - Track B (World ID) 2nd place + ETHGlobal NY Finalist
- **Repo:** https://github.com/larrettgee/distro-monorepo
- **Idea:** Brands fund USDC escrow pools on Arc. Clippers verify YouTube ownership and World ID, and a Chainlink CRE job writes daily views on-chain so clippers can pull delta-views x CPM payouts.
- **Problem:** Clipping marketplaces, where brands pay creators to cut and post clips, run on manual invoicing and are easy to farm with duplicate clipper accounts and fake views.
- **For:** Brands funding distribution campaigns and clippers (short-form video creators).
- **SDK features used:** World ID 4.0 via IDKit (IDKitRequestWidget, proofOfHuman preset, allow_legacy_proofs=false) (app/components/VerifyWorldId.tsx), RP-signed rp_context via signRequest from @worldcoin/idkit-core and server-side verify via POST /api/v4/verify/{rp_id} (api/src/worldid/worldid.service.ts), Nullifier one-person-one-account check: rejects a nullifier already bound to another Privy account (api/src/accounts/accounts.service.ts)
- **Other sponsors:** Arc / Circle (USDC escrow on Arc testnet), Chainlink CRE (views oracle), Privy (auth)
- **Team:** 1 GitHub contributor (Garrett Lee, 29 commits, all on 2026-06-13) (solo)
- **Proof and presentation:** DistroEscrow and EscrowViewsReporter are deployed on Arc testnet, with arcscan links. A pitch deck ships inside the app (app/app/pitch, components/pitch/Deck.tsx), and it was an ETHGlobal NY finalist.
- **Friction they reported:** In code comments: verify success is judged by HTTP status because the endpoint's 'exact success body is not documented', and the proof must be forwarded unmodified because 're-encoding/trimming invalidates it'.
- **Why it likely won (inference):** Inference: World ID is load-bearing. One human, one clipper account is what stops view-payout farming, and verification is server-side with nullifier enforcement, matching Track B's demand for real backend validation. Polish good enough for the finalist round helped.

### 15. Justify (newyork2026)
- **Prize:** World - Track C (Existing Projects integrating World ID) 1st place
- **Repo:** https://github.com/evacodes-dev/justify (repo could not be fully read; summary from the showcase text)
- **Idea:** A creator-based prediction market with AI agents that added World ID integration during the hackathon (an existing project).
- **Problem:** From the data file only: creator-based prediction markets with AI agents, where (inference) markets and participants need sybil-resistant humans.
- **For:** Creators and their audiences betting on creator-related outcomes (inferred from the tagline).
- **SDK features used:** World ID (specific features unknown; the repo is unavailable)
- **Team:** Unknown. github.com/evacodes-dev/justify returns 404 and the account has 0 public repos.
- **Proof and presentation:** Not verifiable. The repo is missing and a web search found nothing.
- **Friction they reported:** Not available.
- **Why it likely won (inference):** Inference: Track C rewarded existing products adding World ID, and a live creator prediction market is a natural place for one-human-one-account or one-vote rules. No code evidence is available.

### 16. Void Tactics (newyork2026)
- **Prize:** World - Track C (Existing Projects) 2nd place + Dynamic
- **Repo:** https://github.com/briandoyle81/void-tactics-fe-eth-ny-26
- **Idea:** Tournament registration on an existing game (voidtactics.xyz) now requires a World ID proof verified on-chain, with a nullifier set per tournament. Dynamic handles wallets and cross-chain ship purchases.
- **Problem:** In an existing fully on-chain tactics game, one person running many wallets can buy every tournament slot, and per-move wallet popups hurt the user experience.
- **For:** Players of an on-chain NFT fleet-combat game and tournament organizers.
- **SDK features used:** IDKit v4 (IDKitRequestWidget, orbLegacy({signal: address}), allow_legacy_proofs=true, environment='staging' simulator during the event) (app/components/TournamentRegister.tsx), RP context signed locally with @worldcoin/idkit-server signRequest, after a first attempt fetching the portal proof-context endpoint (app/api/world-id/rp-context/route.ts, commit 5f24931), On-chain verification: Tournament.sol calls an IWorldID router with externalNullifier and a usedNullifiers mapping, with the router repointable via setWorldId (briandoyle81/warpflow-contracts). The event deployment list includes DeployModule#MockWorldID (inference: the demo ran against a mock or simulator)., World Developer Portal MCP configured in .mcp.json (an auth header was committed), Post-event (Sept 2026): Selfie Check verify route added (app/api/selfie-check/verify/route.ts)
- **Other sponsors:** Dynamic (won; wallets and Flow payments), Walrus (replay storage attempted during the event), Base Sepolia
- **Team:** 1 GitHub contributor (briandoyle81, 318 commits across pre- and post-event work) (solo)
- **Proof and presentation:** Live Vercel deployment, a YouTube demo video, and a judge note explaining why the repo isn't a fork, with a link to the original deployment for before and after comparison. Planning docs are in docs/fe-tournament-worldid.md.
- **Friction they reported:** No written feedback. Commit history shows the rp-context approach changing mid-event and a 'Switch world id to simulation mode' commit, and the plan doc used the older IDKitWidget/VerificationLevel API that the final code dropped (inference: v3/v4 API confusion and test-credential friction).
- **Why it likely won (inference):** Inference: Track C wanted existing products integrating World ID meaningfully. The game used World ID where sybil resistance is the actual rule (one human per bracket slot), checked on-chain, and clearly separated pre- and post-hackathon work for judges.

### 17. Vouch DeFi (Veritas) (newyork2026)
- **Prize:** Arc - 1st place + World - Track D (ProveKit)
- **Repo:** https://github.com/LegendaryPenguin/EthGlobal26
- **Idea:** An income-backed cash advance on Arc where a World ID nullifier binds one credit passport per human, and a Noir proof shows income >= threshold without revealing it. A Chainlink CRE + confidential-AI verdict then unlocks USDC.
- **Problem:** Undercollateralized lending for individuals fails because defaulters respawn with fresh wallets and underwriting needs private financial data nobody wants on a public chain.
- **For:** Unbanked and thin-file gig workers and creators with real income, and lenders choosing senior or junior tranche risk.
- **SDK features used:** World ID 4.0 via IDKit: proofOfHuman preset, or identityCheck({attributes:[minimum_age]}) for Proof of Attributes, with allow_legacy_proofs=true (app/src/components/WorldIdVerify.tsx), World ID sessions (session-context signed without an action, plus signin) and a custodial managed wallet derived from the session nullifier (app/server/verify.ts, app/api/world/*), On-chain PassportRegistry.verifyAndMint(signal, root, nullifierHash, proof[8]) using IWorldID, with MockWorldID in tests (contracts/src/interfaces/IWorldID.sol), ProveKit: proving and verifying keys and a .np proof committed (circuits/), but the runnable in-browser and on-chain path is bb.js UltraHonk with HonkVerifier (circuits/ZK-RESEARCH.md), ERC-8004 credit passport for reputation
- **Other sponsors:** Arc / Circle (won 1st; CCTP/Gateway), Chainlink CRE + Confidential AI + Data Feeds
- **Team:** 2 GitHub contributors (LegendaryPenguin/Nischay Rawal 52 commits, shivendirank 3). The README 'What We Learned' section has 4 placeholder role slots.
- **Proof and presentation:** Numbered docs (01-07) with a track map and a demo script where a defaulter's fresh wallet is rejected live. forge tests show EligibilityGate passing with a real proof verified on-chain at about 1.27M gas. There are Vercel deploy instructions and a ZK demo handoff (COOP/COEP headers).
- **Friction they reported:** 'Decision: bb.js UltraHonk, NOT ProveKit': ProveKit (WHIR) 'verifies off-chain only and its npm/browser API is unstable'. NOIR_HANDOFF.md admits the runnable path is 'UltraHonk not ProveKit' and Node-only at one stage. The legacy-proof comment says older or device-verified World App installs fail v4-only proof-of-human requests.
- **Why it likely won (inference):** Inference: a load-bearing ZK eligibility gate plus nullifier-based anti-respawn is a textbook 'product breaks without proof of human' case. Track D judges seem to have credited a Noir circuit with real in-browser proving and on-chain verification even though ProveKit itself was not the runnable prover.

### 18. BananaMesh (Banana Beacon) (lisbon2026)
- **Prize:** World - Selfie Check Beta 1st place
- **Repo:** https://github.com/Lem0nTree/BananaESP
- **Idea:** A banana-shaped ESP32 beacon logs Bluetooth proximity from phones paired after a World Selfie Check. Five-minute SHA-256 telemetry batches are anchored to Hedera HCS so attendance can't be silently edited.
- **Problem:** Event attendance rewards are farmed with shareable QR codes and links, and attendance data can be rewritten afterwards.
- **For:** Workshop and event organizers handing out participation rewards, and attendees.
- **SDK features used:** Selfie Check (Proof of Presence/liveness) via IDKit 4.x IDKit.request with the selfieCheckLegacy({signal}) preset and allow_legacy_proofs=true (docs/WORLD_SELFIE_CHECK_TESTING.md), Server-side validation of protocol 3.0, the 'face' identifier, action, environment and a signal hash bound to eventSlug:nodeId, then /api/v4/verify/{rp_id} (backend/src/worldId.ts, backend/test/world-id.test.ts), Nullifiers: canonical decimal, unique (action, nullifier) index (backend/migrations/005_world_selfie_check.sql)
- **Other sponsors:** Hedera (HCS commitments via @hiero-ledger/sdk plus Mirror Node verification, no smart contracts; did not win a Hedera prize)
- **Team:** 2 GitHub contributors (Chromery 13 commits, Lem0nTree 3)
- **Proof and presentation:** Live prototype URLs, an integrity verifier page and CLI with a deliberate tamper demo, and HashScan links to three testnet HCS topics. A Bluetooth compatibility matrix covers iPhone, Android, macOS and Windows, along with a user-testing protocol and an evidence checklist. The testing doc still says partner-access validation was pending.
- **Friction they reported:** A feedback table notes that Selfie Check 'cannot' go through World ID 4.0 createSession and needs the uniqueness IDKit.request().preset() path. Uniqueness RP signatures must include the action. The product, helper and response names differ (Selfie Check / selfieCheckLegacy / 'face'). The beta needs RP enablement or returns credential_unavailable, and the error codes are machine-oriented.
- **Why it likely won (inference):** Inference: it used Selfie Check as an abuse-prevention eligibility signal rather than a login, bound to a physical beacon. It also delivered exactly the structured beta-tester developer feedback and user-testing plan a beta track wants, and paired them with a tangible hardware demo.

### 19. Commitment Issues (lisbon2026)
- **Prize:** World - Selfie Check Beta 2nd place
- **Repo:** https://github.com/Commitment-Issues-Protocol/.github
- **Idea:** Git points its SSH signer at a service that withholds the signature for policy-protected paths until a fresh Selfie Check, bound to commit SHA, diff hash and nonce, arrives from a terminal QR. AgentKit humanId enforces a daily per-human approval budget.
- **Problem:** AI agents now write commits and PRs, so GitHub's 'Verified' badge no longer shows a human reviewed a change. That puts open-source maintainers under 'AI slop' pressure and creates exposure to EU AI Act Art. 50.
- **For:** Developers and companies using coding agents, and maintainers reviewing PRs.
- **SDK features used:** Selfie Check via @worldcoin/idkit-core 4.2.2 in Node: selfieCheckLegacy preset, signRequest, hashSignal(commitSha), connectorURI rendered as a terminal QR, pollUntilCompletion (Commitment-Issues-Protocol/signing-service/src/world/selfie.ts), Own nonce, presence and signal checks after /api/v4/verify, with per-commit actions (git-sign:<sha>) to avoid the max_verifications=1 limit (.github/worldcoin_app/WORLDCOIN_SETUP.md), AgentKit 0.2.0: parseAgentkitHeader, validateAgentkitMessage, verifyAgentkitSignature and createAgentBookVerifier, with humanId as the budget key (signing-service/src/world/agent.ts, commitment-issues/src/agent/agentkit-auth.ts), AgentBook registration on World Chain via agentkit-cli and a hosted relay (tx 0x1aba81a4...), Developer Portal MCP used to provision the app, RP and action, The README also lists human-in-the-loop 0.2.1 requestHumanAuthorization, but it is not in either package.json (inference: claimed, not shipped)
- **Team:** 3 distinct contributors across 4 org repos (binpige0n, mesquka, abhinxx)
- **Proof and presentation:** The proof-of-work repo logs a production Selfie Check from a real face (HTTP 200 'Proof verified successfully', nonce matched, user_presence_completed true) and the AgentBook registration tx. The org README adds a terminal mock-up, a .commitment.yml policy example, a threat model of what a proof does and does not show, and SDK versions. The npm CLI and verify-action named in the README don't exist in the org.
- **Friction they reported:** 'The verify endpoint does not check your nonce.' idkit-core 'will not load in Node without a shim' because it fetches its WASM over file://. There is no laptop webcam path, so capture is phone-only. Teams should check enable_face_check via the precheck first or 'the flow hangs as an unexplained spinner'. Selfie Check is 3.0-only while Identity Check is 4.0-only, AgentKit registration needs an Orb, and the portal blocks default curl/Python user agents.
- **Why it likely won (inference):** Inference: it is a fresh, timely use of Selfie Check (human presence for AI-written code) verified in production. The SDK feedback is unusually precise, including a security-relevant nonce gap, and it combines Selfie Check liveness with AgentKit per-human rate limiting.

### 20. Turing Swap (Turing Pool) (lisbon2026)
- **Prize:** World - AgentKit New Use Cases 3rd place
- **Repo:** https://github.com/virajbhartiya/turing-pool
- **Idea:** A 1inch Aqua/SwapVM market whose custom opcode reads World's AgentBook on-chain. Human-backed flow gets a tighter fee lane with per-human daily quotas, searchers pay a wider adaptive fee, and LPs target 30 bps.
- **Problem:** AMM LPs lose to bots and searchers (adverse selection), so retail pays the same wide fees as HFT flow, and per-wallet limits are trivially sybilled.
- **For:** Retail traders, LPs, and searchers/HFT on World Chain, plus later human-backed trading agents.
- **SDK features used:** AgentKit 0.2.0 off-chain: 402 -> SIWE -> retry flow protecting the quote API (createAgentkitClient on the agent; parseAgentkitHeader, validateAgentkitMessage and verifyAgentkitSignature on the server) (server/src/world-identity.ts, agent/src/human-agent.ts), AgentKit on-chain: SwapVM opcode 34 _humanGate does a staticcall to canonical AgentBook lookupHuman (0xA23a...44dA) (contracts/src/swapvm/HumanGate.sol, contracts/src/interfaces/IAgentBook.sol), humanId as the per-human quota key, not per wallet (contracts/src/HumanQuota.sol), World Chain mainnet (480) deployment with test tokens; agents sign on Base and are verified on World (commit 'sign on Base and verify on World'), MockAgentBook for tests (contracts/src/mocks/MockAgentBook.sol)
- **Other sponsors:** 1inch Aqua / SwapVM, The Graph (Nuthatch indexer plus MCP)
- **Team:** 1 GitHub contributor (virajbhartiya, 110 commits). The repo continued into ETHOnline as 'Turing Autopilot', so the current README differs from the Lisbon one (baseline in CONTINUITY.md). (solo)
- **Proof and presentation:** World Chain mainnet contract addresses, an E2E harness (local and Base-fork, 8 assertions), and FEEDBACK.md with time-to-integrate figures. Docs cover the demo runbook, the video pitch and live verification status.
- **Friction they reported:** The SIWE domain expectation (hostname without port) is 'undocumented and surprising'. Serving a 402 challenge without a full x402 stack is undocumented. AgentBook storage layout (lookupHuman at slot 4) is unspecified, and nonce recording in InMemoryAgentKitStorage is 'easy to wire wrong'. Registration needs World App plus Orb, and the required groupId is undocumented.
- **Why it likely won (inference):** Inference: it is a genuinely new AgentKit use case. A smart contract acts as the relying party by reading AgentBook inside a swap, turning personhood into priced rather than gated market access. It is deployed on World Chain and comes with the written developer feedback the Lisbon brief asked for.

### 21. Novi Corpus (ETHGlobal Lisbon 2026 (Jul 24-26))
- **Prize:** World - Identity Check Beta Continuity 1st place
- **Repo:** https://github.com/MBarralDevs/Project-Alpha
- **Idea:** A legal wrapper for an AI agent (Wyoming DAO LLC plus a governed USDC treasury on Arc), where World ID proves a unique human guardian is accountable.
- **Problem:** Anyone can give an AI agent a wallet, but nothing makes it trustworthy with money: it has no legal owner, no enforceable spending rules, and no way to be stopped. A Wyoming DAO LLC legally needs a real natural person in control, and before World the team could not tell whether a unique human held the guardian wallet (README).
- **For:** People and teams deploying AI agents that hold and spend money, plus sellers and counterparties that need to know who is liable for an agent.
- **SDK features used:** World ID 4.0 via backend-driven @worldcoin/idkit-core flow (request, connectorURI/QR, poll), proofOfHuman preset, allow_legacy_proofs (back/docs/ethglobal-lisbon-2026/spec-world.md; back/backend/src/adapters/worldid/guardianGate.ts), Orb or NFC-passport (document) tier only; device and selfie credentials rejected server-side via results[].identifier, Identity Check / Proof of Attributes: optional adult attestation step-up marking an account formation-ready (WORLD_ATTEST_ACTION; back/backend/scripts/world-attest-probe.mts), rp_context minted server-side with signRequest (idkit-core/signing); result forwarded to POST developer.world.org/api/v4/verify/{rp_id} (server-side verification, no on-chain verify), Nullifiers and sybil resistance: guardian_verifications UNIQUE(nullifier, action), cap on entities per human, nullifier published in agent metadata (back/backend/src/persistence/worldStore.ts, src/api/routes/worldId.ts), AgentKit manual seam on the x402 seller: parseAgentkitHeader, validateAgentkitMessage, verifyAgentkitSignature (back/backend/src/payments/worldVerifier.ts, adapters/worldid/agentkitSigner.ts), AgentBook lookupHuman read on World Chain RPC, with per-human rate caps so 50 agents of one human share one budget
- **Other sponsors:** Arc, Circle (Gateway nanopayments, x402), ENS (CCIP-Read wildcard, ENSIP-25), The Graph, Turnkey
- **Team:** 2 GitHub contributors on the submitted fork (MBarralDevs/Project-Alpha); the README lists 3 team members (MBarralDevs, jb1011, XanDev3).
- **Proof and presentation:** Live app project-alpha-pi.vercel.app with a self-running /proof demo (an unbacked agent gets a 403 and a human-backed agent pays), a /guardian record, the ENS name demo.novicorpus.eth, and a compare link pre-ethglobal-lisbon-2026...main that isolates weekend work. The repo was pushed until 2026-08-08 (post-event audit), so some docs postdate judging.
- **Friction they reported:** In a draft note (back/docs/ethglobal-lisbon-2026/world-team-feedback.md): AgentBook registration is Orb-only, and France is not in the passport list. The AgentKit client ignores a 403 ('if (response.status !== 402) return response;'). identity_attested appears only in the client payload, not in the v4 verify response. The name expires_at_min nearly caused a gate that would have refused every user.
- **Why it likely won (inference):** Inference: the Continuity Identity Check track rewards an existing product where an attribute does real work. Here the law requires a natural person, so personhood is load-bearing rather than a login, and the team showed a live sybil refusal plus unusually rigorous testing feedback.

### 22. HORS (Human-Origin Resource Sharing) (ETHGlobal Lisbon 2026 (Jul 24-26))
- **Prize:** World - AgentKit New Use Cases 1st place
- **Repo:** https://github.com/cqlyj/HORS
- **Idea:** A CORS-like per-function policy for MCP services in which the 'origin' is the anonymous AgentBook humanId behind the calling agent's wallet (for example a 'same-human' policy).
- **Problem:** Agents that one person runs across different vendors, devices and wallets cannot safely share private capabilities. Today they either share secrets or credentials, or stay fully isolated, and A2A, MCP and OAuth each cover only part of that boundary (README).
- **For:** Developers exposing private MCP or HTTP functions, and individuals running several independent agents (for example a work agent and a fresh travel-device agent).
- **SDK features used:** AgentKit/AgentBook lookupHuman: caller wallet resolved to humanId and compared with the owner's humanId (packages/hors-server/src/verify.ts, linked from README), AgentKit registration launched from the CLI (hors connect --fresh), Selfie Check / Proof of Presence as a call-bound step-up, with the proof signal bound to function, arguments and call ID (packages/hors-assurance/src/selfie.ts, signal.ts), Identity Check (document-backed, legacy_signal) for a higher-risk tier, requesting no name, DOB or document data (packages/hors-assurance/src/identity.ts), rp_context signing and server-side v4 verify API (packages/hors-assurance/src/rp-context.ts, verify-api.ts), Nullifier one-use replay store (packages/hors-assurance/src/nullifier-store.ts), IDKit WASM loaded from disk in a Node CLI to render the QR in a terminal (packages/hors-cli/src/shared/idkit-wasm.ts)
- **Other sponsors:** ENS (ENSIP-26 service discovery), 0G (Storage for policy manifests, Compute Router TEE-verified execution, HORSRegistry on Galileo)
- **Team:** 1 contributor (cqlyj) (solo)
- **Proof and presentation:** HORSRegistry deployed on 0G Galileo (0x86B7...f7b9). A Call Home example records a dated 25 Jul operator trace: step-up required, then resumed with proof, then executed with teeVerified true, about 34.4 s challenge-to-response. SELFIE_TESTING.md and IDENTITY_TESTING.md hold developer and user feedback. Note: the listed URL cqlyj/HORS now resolves to the post-event SDK repo created 2026-09-09; the Lisbon code appears to be cqlyj/HORS-mvp, created 2026-07-24 (inference).
- **Friction they reported:** IDKit's browser-oriented WASM loader failed in Node. Early code read signal_hash from the wrong response level. The Identity preset uses legacy_signal, unlike Selfie. A QR handoff inside an agent UI was unusable ('no QR'). A World App screen went blank when the account lacked a verified passport. AgentBook humanId and IDKit nullifiers are deliberately unlinkable, so the two checks cannot be combined (docs/SELFIE_TESTING.md, docs/IDENTITY_TESTING.md).
- **Why it likely won (inference):** Inference: the track required gating execution rights and showing a deny path, and it excluded perks and discounts. HORS turns AgentBook's humanId into a new authorization primitive (same-human access across agents) with an SDK shape, and layers Selfie and Identity step-ups bound to each call.

### 23. TreasureHunt (ETHGlobal Lisbon 2026 (Jul 24-26))
- **Prize:** World - Selfie Check Beta Continuity 2nd place
- **Repo:** https://github.com/dindonero/treasure-hunt-ethglobal (repo could not be fully read; summary from the showcase text)
- **Idea:** An existing NFC treasure-hunt game in production at real events, adding World ID (Selfie Check) sybil gates.
- **Problem:** From the data file: an NFC treasure hunt run at real events needs sybil gates so one person cannot farm checkpoints or rewards with many accounts.
- **For:** Event organizers and sponsors wanting attendee engagement and foot traffic, and attendees playing the hunt (inferred from description).
- **SDK features used:** Selfie Check (implied by the Selfie Check Beta Continuity track; not verifiable), World ID sybil gates / nullifiers (per the description in world_winners_2026.md)
- **Team:** Unknown (repo not public)
- **Proof and presentation:** Repo dindonero/treasure-hunt-ethglobal returns 404. The owner's public dindonero/treasurehunt-insta-media holds daily event posts from June 2026 (for example datasummit booth and leaderboard images), consistent with 'production at real events'. A web search found treasurehunt.pt, an NFC/QR event hunt citing an ETHDenver 2026 deployment, but its link to this team is unconfirmed (inference).
- **Friction they reported:** Not available (repo unreadable).
- **Why it likely won (inference):** Inference: the Continuity track rewards an existing product with real users, and a hunt already running at real events gives Selfie Check a clear anti-farming job with real attendees.

### 24. Human Bond (HumanBond) (ETHGlobal Lisbon 2026 (Jul 24-26))
- **Prize:** World - Selfie Check Beta Continuity 1st place
- **Repo:** https://github.com/herbstephens/Human-Bond
- **Idea:** A World Chain mini app for two World ID-verified humans, with a soulbound bond, 50/50 income split, a 2-of-2 Safe vault and human-backed AI agents, where Selfie Check is a 90-day proof-of-life heartbeat.
- **Problem:** Partners who do non-market work (caregivers, homemakers) have no economic standing, and partnership status has no privacy-preserving, verifiable record. At Lisbon the team added the problem of who may move money inside a shared family trust, and of inheritance when a partner stops showing signs of life (README, FEEDBACK.md).
- **For:** Couples or partners using World App, and third parties (dating platforms, financial institutions) querying partnership status via a registry.
- **SDK features used:** MiniKit verify command with VerificationLevel (miniapp/lib/worldcoin/useWorldVerification.ts; @worldcoin/minikit-js ^1.9.8, not MiniKit 2.0), On-chain World ID verification: IWorldID.verifyProof in propose/accept with separate external nullifiers (contracts/src/HumanBond.sol), World Chain mainnet contracts plus a MiniKit transaction batch (Safe deploy, vault registration and ENS subname in one confirmation), AgentKit: agentkit-cli register plus createAgentBookVerifier().lookupHuman and a distinct-humans check before trustee actions (miniapp/lib/agents/agentkitRegistration.ts, miniapp/app/api/agent/verify-backing/route.ts), Selfie Check as a 90-day heartbeat (described in FEEDBACK.md; at HEAD miniapp/app/components/agent/SelfieCheck.tsx is a timed UI overlay using setTimeout, not an IDKit call), Identity Check minimum_age 18 via the IDKit identityCheck preset with v4 verify (claimed in FEEDBACK.md; main-branch code search finds it only in docs, and package.json pins idkit-core ^2.1.0), Live World App store mini app
- **Other sponsors:** ENS (Durin L2 registry, HumanBondRegistrar), 0G (Compute TEE inference, Storage), Uniswap Trade API, Safe
- **Team:** 5 GitHub contributors (Beno-Lunsen, herbstephens, FrancoAmicone, mishabunte, thefranceway); the plan doc lists 5 team members; contracts were credited to a sixth person (leticarolina).
- **Proof and presentation:** Four V2 contracts verified on World Chain mainnet (worldscan links), a mini app live in the World App store, and 212 unit tests plus fork tests against the real Safe and Durin. ETHGLOBAL_LISBON_planVSbuild.md honestly contrasts the Friday plan with what shipped, and docs/DEMO_SCRIPT.md exists.
- **Friction they reported:** FEEDBACK.md: lookupHuman was 'found only by reading the package's TypeScript declarations, not the docs'. Credential IDs (selfieCheckLegacy, proofOfHuman, identityCheck) are buried, and the 'Legacy' suffix raises a deprecation question. It is unclear whether proofs verify on-chain or only via the cloud API. A passport NFC scan failed inside World App.
- **Why it likely won (inference):** Inference: Continuity judges favour a live product. This one is on mainnet and in the World App store, and it gives Selfie Check a concrete consequence (estate stays with a living owner versus passing to heirs) rather than a login, with dev and user feedback documented.

### 25. Hands Unchained (ETHGlobal Lisbon 2026 (Jul 24-26))
- **Prize:** 0G - Best AI Product 2nd place + World - 1st place (track not named in data; docs/market/WORLD.md targets Identity Check Beta Test) + ETHGlobal Lisbon Finalist
- **Repo:** https://github.com/grmkris/eth-global-lisbon-2026-hands-unchained
- **Idea:** A remote teleoperation labour market where verified adult humans book real robot arms, a TEE AI referee grades each episode, and payment settles on-chain.
- **Problem:** Robot foundation models need human teleoperation demonstrations, collected today on-site at $25-48/hr. A permissionless remote market needs the operators of physical machinery to be eligible adults, and needs success that is not self-declared (SUBMISSION.md).
- **For:** Robot-arm owners wanting labelled LeRobot datasets, and remote human operators who want to be paid for teleoperation work.
- **SDK features used:** IDKit 4.2.1 IDKitRequestWidget with identityCheck preset minimum_age 18 and allow_legacy_proofs false (apps/web/src/components/stake-gate.tsx), rp_context signed server-side per request (signRequest from @worldcoin/idkit-core/signing, 300 s TTL; GET /api/market/rp-context), Server-side v4 verify that requires identity_attested and extracts the nullifier (apps/web/src/market/world.ts), Nullifier as the only stored identity value, also binding the payout wallet (data minimization), require_user_presence wired behind WORLD_REQUIRE_PRESENCE but off; proofOfHuman fallback via WORLD_PRESET, Deny path: HTTP 402 on lease acquisition for unverified browsers
- **Other sponsors:** 0G (Compute TeeML referee, Storage, SlotMarket on Galileo), Hedera (HBAR stake/settlement via @hashgraph/sdk, HCS, TeeAttestation contract)
- **Team:** 3 GitHub contributors (grmkris 99 commits, lnm-at-work 1, lisas-agent 1); HACKATHON.md says a team of 2.
- **Proof and presentation:** Live hub on Railway, photos of the real SO-101 arm at the venue, testnet contract addresses on 0G Galileo and Hedera, a planned 3-minute master video, a docs/TESTING.md checklist, and a scripted deny-then-verify-then-stake demo beat. The repo was pushed until 2026-10-11, so the README postdates the event.
- **Friction they reported:** docs/market/WORLD.md: 'The 3.0→4.0 split is the biggest doc hazard'. A preset cannot be built server-side and shipped as JSON (they ask for IDKit.presetFromJSON()). idkit-core is not hoisted under bun workspaces. The v4 verify response is under-documented. Identity Check preview access needed 'contact us'. require_user_presence fails in the simulator with a misleading user_presence_failed.
- **Why it likely won (inference):** Inference: the attribute requested (18+ to operate machinery and be paid) is clearly justified. The data kept is minimal (one nullifier), the deny path is explicit, and a physical robot demo makes the eligibility gate tangible.

### 26. BookerBob (ETHGlobal Lisbon 2026 (Jul 24-26))
- **Prize:** The Graph 2nd place + World - AgentKit New Use Cases 2nd place
- **Repo:** https://github.com/DenisDI/ethglobalhacklisbon_2026
- **Idea:** A hotel-booking gateway where who stands behind an agent changes who carries the risk (prepay, deposit, or pay-later), never the price.
- **Problem:** Booking services treat every agent the same: anonymous bots and agents acting for a real accountable person get identical terms, so suppliers carry risk they cannot price (README).
- **For:** Booking and commerce gateways serving AI agents, and travellers whose agents book on their behalf.
- **SDK features used:** AgentKit header-only verification: parseAgentkitHeader, validateAgentkitMessage, verifyAgentkitSignature (apps/gateway/src/world.ts), AgentBook lookupHuman on World Chain at world.ts#L145 (cited in docs/PRIZE-SUBMISSIONS.md), with a per-humanId quota as sybil-resistant rate limiting, Gateway registered as an AgentBook agent (docs/AGENT-REGISTRATION.md; tx 0xfc2fe4d9), IDKit 4.2.1 Selfie Check with constraints any[selfie, proof_of_human] (apps/web/src/worldid/SelfieCheck.tsx), rp_context signed server-side plus v4 verify; nullifier kept server-side behind an HMAC session (apps/gateway/src/world-id.ts), World Chain eip155:480 reads (apps/gateway/src/world-chain.ts)
- **Other sponsors:** Hedera (Scheduled Transactions for pay-later, x402 via Blocky402), The Graph (Messari standardized subgraphs), Privy
- **Team:** 2 GitHub contributors (hustle1hustle 80 commits, DenisDI 3)
- **Proof and presentation:** Demo video on Google Drive. docs/PRIZE-SUBMISSIONS.md has code links pinned to commit 71139ce, and FEEDBACK-world.md has measured latencies (514 ms verified round trip, about 600 ms refusal). HashScan links for scheduled transactions, scenario test scripts, and disclosures (AI-ATTRIBUTION.md, DISCLOSURE-SIGNOFF.md) are included.
- **Friction they reported:** docs/FEEDBACK-world.md: createAgentBookVerifier is exported from both packages, and no doc says so. createHeader fails with 'nonce: Required, issuedAt: Required' for header-only use. domain must be a hostname without port. maxAge is in ms without saying so. AgentkitMode's easy path is 'discount', which the prize rules penalise. FEEDBACK-selfie.md: the staging simulator returns credential_unavailable for selfie, and orb-less users fail Selfie on the web (ease of use 6/10).
- **Why it likely won (inference):** Inference: it meets the track's 'change terms, not price' intent exactly, by moving underwriting risk rather than discounting. It shows a real deny path (fresh wallet refused, registered wallet resolves) and gives precise, measured SDK feedback.

### 27. hors-luma (HORS Party) (ETHOnline 2026 (Sep 4-16))
- **Prize:** World - AgentKit Continuity
- **Repo:** https://github.com/cqlyj/hors
- **Idea:** HORS continued as published hors-sdk and hors-cli 0.1.0, demonstrated with a Luma party whose registration is a HORS-gated MCP service: one paid seat per human regardless of agent count.
- **Problem:** An agent acting for a person either borrows that person's keys and sessions or is treated as a bot. Services such as event registration cannot enforce one seat per human when one person runs many agents or wallets (hors-luma README, docs/world.md).
- **For:** MCP service builders who need human-level limits, and agent users (Claude Code, Codex) registering for things on a human's behalf.
- **SDK features used:** AgentKit/AgentBook lookupHuman via @worldcoin/agentkit-core inside hors-sdk (cqlyj/hors packages/hors-sdk/src/identity.ts), World App QR registration of agent wallets via hors-cli connect, using World's AgentBook app and agentbook-registration action, Origins any-human and same-human, with seats keyed on humanId as primary key (cqlyj/hors-luma src/tools.ts, schema.sql), Fail-closed HORS_UNAVAILABLE when World Chain is unreachable, Sandbox App attempt (docs/world-feedback.md)
- **Other sponsors:** Hedera (x402 v2 via Blocky402 facilitator, USDC or HBAR on testnet), ENS (ENSv2 name horsparty.eth on Sepolia, receipt subnames)
- **Team:** 1 contributor (cqlyj) on both cqlyj/hors and cqlyj/hors-luma (solo)
- **Proof and presentation:** hors-sdk and hors-cli 0.1.0 are on npm with a CHANGELOG. The service ran live at horsparty.fly.dev/mcp, resolvable from horsparty.eth. A README guest guide offers three levels, including a single Claude Code prompt. Docs per sponsor cover architecture, ENS, Hedera, World and world-feedback.
- **Friction they reported:** docs/world-feedback.md: the docs centre on x402 plus free-trial, but lookupHuman lives in @worldcoin/agentkit-core and 'No page says that'. The CLI's REGISTRATION.md still says Base while lookups use World Chain. Sandbox accounts never enter AgentBook, so a second guest needs a second verified person. They ask for one page listing chain, contract, action and failure codes.
- **Why it likely won (inference):** Inference: the Continuity track rewards shipping beyond the prior event. HORS went from MVP to published, versioned SDK and CLI packages with a live commerce use of humanId (one seat per human) and concrete docs feedback.

### 28. Creance (ETHOnline 2026 (Sep 4-16))
- **Prize:** World - Selfie Check
- **Repo:** https://github.com/resistingdestiny/creance
- **Idea:** Parametric unemployment cover by occupation, triggered by an on-chain displacement index, with a World ID Selfie Check binding one person to one cover and to the claim.
- **Problem:** Workers have no insurance against losing their job to automation, and claims-based cover is exposed to duplicate policies and fraudulent claims (README).
- **For:** Workers in occupations at risk of automation, and investors who fund cover and trade notes on occupational displacement.
- **SDK features used:** IDKit IDKitRequestWidget with selfieCheckLegacy preset (apps/web/src/app/verify/world-check.tsx), rp_context signing (apps/api/src/world/rp-context.ts), Server-side verify with a credential-identifier allowlist (apps/api/src/world/verify.ts; WORLD_IDENTIFIERS=selfie,face,orb), Two actions: occupation-cover-eligibility at purchase and occupation-cover-claim at claim, Nullifier: one person, one cover, enforced in the database and again on the contract, MiniKitProvider mounted with @worldcoin/minikit-js 2.0.3 (apps/api/src/world/mini-app.ts) but no MiniKit commands called and no Mini App registered
- **Other sponsors:** Hedera (HCS topics, Scheduled Transactions, Asset Tokenization Studio ERC-3643 notes, smart contracts, x402), Bazantic
- **Team:** 1 GitHub contributor (resistingdestiny, 1091 commits); docs assign recording tasks to a human role called 'Root', and the repo has CLAUDE.md and .claude hooks (likely solo plus AI agents, inference). (solo)
- **Proof and presentation:** Live creance.co and api.creance.co. HashScan IDs for contracts, the token and three HCS topics are in the README, with every ID and gas figure in docs/HEDERA.md. At the time docs/SUBMISSION.md was written, videos and the World feedback document were marked 'Root pending' or kept outside the repo.
- **Friction they reported:** docs/harness-notes.md: the simulator answered the selfieCheckLegacy preset with an 'orb' credential, so the app refused a proof World had accepted. 'The identifier a preset returns is not a constant of the preset'. Separately, the staging simulator cannot complete a Selfie Check, and two actions mean two unlinkable nullifiers (no claim-to-purchase continuity). The main World feedback doc is not in the repo.
- **Why it likely won (inference):** Inference: Selfie Check carries a real consequence here (gating a one-per-person insurance policy and tying a claim to the policyholder), with a fully deployed product and carefully stated limits.

### 29. Novi Corpus (ETHOnline 2026 (Sep 4-16))
- **Prize:** World - AgentKit Continuity (and ETHOnline finalist per README)
- **Repo:** https://github.com/jb1011/Project-Alpha
- **Idea:** Novi Corpus continued: in-product AgentBook vouching for agents plus a drop-in AgentBook verifier that also checks live legal-body standing.
- **Problem:** AgentBook answers whether a verified human stands behind an agent, but sellers also need to know whether a legal body that a contract can name stands behind it. Guardians also could not vouch for their agent in AgentBook without leaving the product or holding World Chain ETH (docs/ethonline-2026-world-feedback.md).
- **For:** Agent operators with a Novi legal body, and sellers running AgentKit who want both 'human-backed' and 'legal body in good standing' answers.
- **SDK features used:** AgentBook registration from inside the dashboard with the server paying the fee; agent 843704, tx 0x31f50a24... (back/backend/src/adapters/worldid/agentBookRegistrar.ts), createAgentkitHooks with a custom AgentBookVerifier wrapper, createLegalBodyAgentBook (back/docs/integrations/agentkit-legal-body-check.md), AgentKit SDK in the payments path (back/backend/src/payments/agentkitSdk.ts, worldVerifier.ts), World ID guardian gate, Orb or document tier only, one nullifier per human (interface/src/components/guardian/WorldIdGate.tsx), Previous IDKit version via a pinned alias, needed for third-party vouching, World ID Sandbox App with separate sandbox actions (back/docs/runbooks/world-sandbox-testing.md)
- **Other sponsors:** Hedera (x402 standing check via Blocky402, ERC-8004 on Hedera, HCS-14 UAID, HCS-11 profile), Arc, Circle, ENS, doola, Turnkey
- **Team:** 2 GitHub contributors on jb1011/Project-Alpha; the README lists 3 team members.
- **Proof and presentation:** A real AgentBook registration tx on World Chain, live novicorpus.com/proof with a 'legal bodies only' seller demo, a public lookup API, and a long thank-you, feedback and proposal doc for the AgentKit team. The repo is still changing (pushed 2026-10-23).
- **Friction they reported:** docs/ethonline-2026-world-feedback.md: the guide starts on Base while the registry is on World Chain. There is no testnet AgentBook. The newest IDKit 'expects a context signed by the app owner' so third-party vouching needed the old kit. The signature check takes one RPC. The client stops when a seller asks for proof first. One purchase consumed 3 allowance units. A vouch takes about 3 min to reach the safe block.
- **Why it likely won (inference):** Inference: it shows continuity depth on AgentKit. It moves from reading AgentBook to writing it (gasless for users), composes AgentKit with an external issuer without forking the SDK, and proposes an attestations extension backed by a working issuer.

### 30. Automator (ETHOnline 2026 (Sep 4-16))
- **Prize:** World - Selfie Check
- **Repo:** https://github.com/ardasarico/automator (repo could not be fully read; summary from the showcase text)
- **Idea:** A visual canvas to build, simulate and run onchain workflows, with an AI assistant and mini-app screens, gated by World Selfie Check.
- **Problem:** From the data file: building, simulating and running onchain workflows is hard for non-experts. The project offers a visual canvas with an AI assistant that builds flows.
- **For:** Users who want to automate onchain actions without writing code (inferred from description).
- **SDK features used:** Selfie Check (implied by the prize track; not verifiable), MiniKit / Mini App screens (inferred from 'mini-app screens' in the description)
- **Team:** Unknown (repo not public)
- **Proof and presentation:** Repo ardasarico/automator returns 404, the account shows 0 public repos, and a web search found nothing. Evidence is limited to the tagline in world_winners_2026.md.
- **Friction they reported:** Not available (repo unreadable).
- **Why it likely won (inference):** Inference (weak): probably tied Selfie Check to who may create or run automated onchain workflows inside a mini-app surface, but there is no evidence to confirm how.

### 31. Maneki (ethonline2026)
- **Prize:** World - AgentKit Continuity
- **Repo:** https://github.com/Maneki-Work/maneki-agent-gateway
- **Idea:** An agent gateway for a live Web3 job board. MCP search is open to anyone. Full results and AI matching need either an AgentKit-registered, human-backed agent, which gets a free quota per anonymous human, or an x402 USDC micropayment.
- **Problem:** Job boards get AI application and recruiting spam from unverified automation, and legitimate job-hunting agents have no accountless way in. API keys and per-wallet rate limits are easy to sybil.
- **For:** AI assistants and agents searching Web3 jobs for a human job-seeker, plus the operator of the live maneki.work job board.
- **SDK features used:** AgentKit (@worldcoin/agentkit 0.2.1): createAgentBookVerifier, createAgentkitHooks in free-trial mode, agentkitResourceServerExtension, declareAgentkitExtension (src/agent.ts), AgentBook registry on World Chain, with the agent registered via `npx @worldcoin/agentkit-cli register` plus World App (production Orb-verified human), Nullifiers / sybil resistance: the free quota is tied to the anonymous human id, not the wallet, so new wallets do not reset it, World Chain: x402 USDC payments on eip155:480 (with Base as fallback), using the facilitator at x402-worldchain.vercel.app, Server-side verification inside Hono x402 middleware (src/index.ts mirrors the 402 header into the body)
- **Other sponsors:** x402 (@x402/hono, @x402/evm), Base (USDC fallback network), MCP server (@modelcontextprotocol/sdk)
- **Team:** The repo has 1 commit author (IlPi21, 8 commits from Sep 10–13). The GitHub contributors API returns 0 because the commits are not linked to an account. FEEDBACK.md speaks of 'one real Orb-verified human on the team', so the real team size cannot be confirmed.
- **Proof and presentation:** There is a live MCP endpoint (maneki-agent-gateway.vercel.app/api/mcp) and a live product (maneki.work, with a public jobs dataset). A demo client is in scripts/demo-client.ts. FEEDBACK.md is the 'track deliverable', with a severity table and code-referenced workarounds.
- **Friction they reported:** Its #1 bug: the AgentKit client "reads the 402 payload from the body, x402 ≥2.x puts it in a header", so the reference flow broke until they shipped a middleware workaround. Also reported: no client/x402 version matrix, unclear facilitator provenance and SLA (they saw a cold FacilitatorTimeoutError), in-memory free-trial storage that silently resets quotas, a sandbox access form that conflicts with the portal flow, and AgentKit docs that never mention the Sandbox App, so multi-human sybil cases could not be tested.
- **Why it likely won (inference):** Inference: the Continuity track rewards existing products that adopt AgentKit. Maneki is a live job board that applied AgentKit's key primitive, a quota per human that survives new wallets, to a real abuse problem. It also delivered the required feedback document with a concrete, reproducible SDK bug and a fix.

### 32. ArcAsset (ethonline2026)
- **Prize:** World - Selfie Check
- **Repo:** https://github.com/furqaannabi/arcasset
- **Idea:** An Arc-testnet protocol for tokenized private credit. Separately verified originators and borrowers mint notes against existing loans, an agent with tightly limited authority services them, and the on-chain servicing record is sold per query over x402.
- **Problem:** Private credit is serviced by hand and its repayment history stays with whoever serviced it. Sybil issuers can abandon a defaulted address and reappear, so on-chain repayment history predicts nothing.
- **For:** Originators tokenizing loans they have already made, the borrowers on those loans, note holders and investors, and buyers of repayment-history data.
- **SDK features used:** IDKit 4.x Selfie Check (Proof of Presence) via the `selfieCheckLegacy({signal})` preset with `allow_legacy_proofs: true`. They migrated mid-event from World ID 3.0 (@worldcoin/idkit 2.4.2)., RP context signing (`signRequest` from @worldcoin/idkit-core/signing) and `hashSignal` (backend/src/identity/world.ts), Server-side verification at /api/v4/verify/{rp_id}. Credential schema ids are recorded (11 = Selfie, 1 = Orb), along with credential expiry and the environment field., Nullifiers: one nullifier per address in PartyRegistry, so originator ≠ borrower is enforced, On-chain: an attestor-signed AttestedVerifier (contracts/src/verifiers/WorldIDVerifier.sol), because Arc has no World ID Router
- **Other sponsors:** Arc (Circle) native USDC settlement, The Graph (subgraph v0.0.9), x402 paid data endpoints
- **Team:** 2 contributors (Apurvborhade 92 commits, furqaannabi 75). The README says it was 'built from scratch by Furqaan and Apurva'.
- **Proof and presentation:** 8 contracts are deployed on Arc testnet (7 verified), with arcscan links in the README. Tests: 147 contract, 82 backend and 44 web, plus a live subgraph. The web app is at arcasset.vercel.app. Docs include a 4-minute demo runbook (docs/11-demo.md) and docs/10-world-feedback.md.
- **Friction they reported:** Their main ask: "Make `invalid_proof` say which public input disagreed". Other points: docs show `IDKit.request().preset()` with no 4.x version marker, hashToField→hashSignal is a silent breaking rename, the v2 vs v4 verify endpoint is a trap, `enable_face_check: true` does not mean Selfie Check is enabled, there are no test users or fixtures, and there is no endpoint to list an app's actions.
- **Why it likely won (inference):** Inference: the Selfie Check track seems to want real use plus structured feedback on docs, portal and sandbox. ArcAsset used Selfie Check honestly, as a liveness and continuity signal rather than a uniqueness oracle, and exposed credential strength in its data product. It also wrote a very detailed debrief across two SDK generations.

### 33. Surety (tokyo2026)
- **Prize:** World - Best Use of World ID for Agents
- **Repo:** https://github.com/Rohitamalraj/Surety
- **Idea:** Parametric insurance for AI agents. The policy rules are ENSv2 text records and a Uniswap v4 hook enforces them. Every payout needs a fresh World ID re-authentication by the same human who bought the policy.
- **Problem:** AI agents with wallets can be manipulated into losses that are limited only by private, fragile guardrails. A compromised agent's own signature proves nothing. Standard insurance has started excluding GenAI losses (the README cites the Grok/Bankr incident and the 2026 ISO exclusions).
- **For:** Businesses and individuals running money-spending AI agents, and liquidity backers who fund the reserve.
- **SDK features used:** World ID for Agents (Human Continuity OIDC): auth code + PKCE S256, scope=openid. Fresh step-up uses prompt=login, max_age=0 and acr orb-v3, with auth_time checked against the claim attempt (backend/src/worldid/oidc.ts, verifyFreshCheck.ts)., Same-human binding: keccak256(sub) is stored on the policy at purchase and must match at claim. On failure the claim is marked Held, never paid., IDKit `proofOfHuman` preset (Proof of Human / Orb) verified at /api/v4/verify/{rp_id}, with the nullifier recorded in WorldIdGate so each human holds one policy (backend/src/idkit/proofOfHuman.ts, contracts/src/WorldIdGate.sol), Hybrid verification: World checks run server-side, then a one-use EIP-712 approval with expiry is verified on-chain by WorldIdGate
- **Other sponsors:** ENS (ENSv2 subnames, PermissionedResolver, EAC), Uniswap Foundation (v4 beforeSwap hook), Groq (LLM for the payments agent)
- **Team:** 2 contributors (Rohitamalraj 98 commits, AZAR2305 19). The docs split the work into Person A and Person B roles, with branches a/chain, b/trust and c/frontend. Not solo.
- **Proof and presentation:** Live on Sepolia with Etherscan contract links, and a frontend at surety-ethtok.vercel.app. /demo runs a 'Live Attack': a real LLM is manipulated by a Morse-coded email, the hook blocks its swap, and the claim is paid after a fresh World ID check. /demo/scripted is a deterministic fallback, and /pitch is a web deck. 135 forge tests and 24 vitest tests. The repo also has PRD.md, TEAM_PLAN.md and CLAUDE.md/AGENTS.md.
- **Friction they reported:** There is no World-specific feedback file (docs/FEEDBACK.md covers Uniswap v4). docs/INTEGRATION_REVIEW.md notes three World issues: the sandbox docs endpoint was unavailable during review, a portal value labeled 'signer address' was really a 32-byte key, and "An IDKit nullifier is not automatically an OIDC pairwise sub."
- **Why it likely won (inference):** Inference: the human check is the control that carries the security, because when the agent key is compromised only a fresh, same-human re-authentication releases money. It covers the track's requirements: official sandbox OIDC, full journey, a held/denied path and backend validation. The live attack demo makes this visible.

### 34. Placed (tokyo2026)
- **Prize:** World - Best Use of IDKit
- **Repo:** https://github.com/dzmbs/placed
- **Idea:** A P2P ad marketplace. Creators publish 3D-modeled assets with ad slots, brands bid USDC in escrowed auctions, and creators can optionally tokenize future revenue through Uniswap CCA. Publishing and bidding require World Proof of Human.
- **Problem:** In a marketplace for physical ad space, one person running many wallets can list fake assets or shill-bid against themselves. Creators also have no way to finance their future ad revenue.
- **For:** Creators with physical ad space (clothing, bags, streams), brands bidding for slots, and investors buying revenue shares.
- **SDK features used:** IDKit 4.3.0 `proofOfHuman` preset (Proof of Human / Orb) with the legacy Orb fallback. Device and document fallback proofs are rejected., Server-signed, wallet-bound RP request (src/lib/marketplace/server/world.ts), with a fresh nonce on every retry (world-request-store.ts), Result-policy checks on nonce, action, environment, credential and wallet signal (world-policy.ts), then the official v4 verifier (world-verifier.ts), Nullifier-based one-person-one-wallet store, plus an EIP-712 participant voucher consumed on-chain by AuctionHouse.sol publishAsset and bid, Staging simulator and the 24h staging verification window (scripts/world_staging.ts). Each onError code gets its own UX.
- **Other sponsors:** Uniswap (CCA, v4, Universal Router, Permit2), ENS (ENSv2 subregistries, PermissionedResolver, EAC), Privy
- **Team:** 2 contributors (dzmbs 27 commits, ethan-r13n 7). Not solo.
- **Proof and presentation:** Live demo at placed-beige.vercel.app, contract addresses in docs/contracts.md, and a step-by-step walkthrough in docs/demo.md. README tables link each integration point to a file and line. There are fork tests against deployed Sepolia contracts, plus docs/world-id.md and a FEEDBACK.md debrief (about 35 minutes to first success).
- **Friction they reported:** "the simulator returned the same World ID 4.0 nullifier for every simulator identity we picked", which broke testing of one-person-one-wallet. The 24h staging window and token were missing from older guidance (they found it through environment_not_allowed). The reason for duplicate_nonce is only in the error table. Their top ask: a single end-to-end staging example.
- **Why it likely won (inference):** Inference: the IDKit track seems to want a named trust moment, a justified minimal credential, success and alternative paths, and a debrief, since Placed and Lifeline share that template. Placed gated only the two sybil-sensitive actions, explained why it chose PoH over Selfie or passport, and enforced the proof on-chain, with file:line evidence.

### 35. Pupille (tokyo2026)
- **Prize:** World - Best Use of IDKit
- **Repo:** https://github.com/seyl3/pupille
- **Idea:** An iPhone photo feed plus an SDK. A pseudonymous human, verified once with World ID, signs camera captures on an attested iPhone, and the JPEG carries a proof anyone can verify offline.
- **Problem:** Viewers cannot tell whether a photo was captured on a real device by a real, verified human or was generated or forged. Existing provenance asks you to trust a platform's 'verified' flag.
- **For:** Photo and social apps and their users, iOS developers (through the SDK), and third-party verifiers in browsers and Node.
- **SDK features used:** Native IDKit Swift (idkit-swift 4.0.11): `IDKit.request(config).preset(.proofOfHuman(signal:))`, where the signal commits to the Secure Enclave device key and the handle (sdk/ios/PupilleKit/Sources/PupilleKit/PupilleClient.swift), RP context served by the backend, with server-side /api/v4/verify/{rp_id} and the backend recomputing signal_hash itself (backend/src/world/verifyClient.ts, routes/onboard.ts), Nullifiers: one profile per human, enforced by Postgres unique constraints (world_session_nullifiers, profiles_nullifier_key), Staging World Simulator identity for the demo. World proves once at enrollment, and the device key signs every capture after that.
- **Other sponsors:** None from the event found (it uses Apple App Attest and Secure Enclave)
- **Team:** 2 contributors (seyl3 39 commits, Jakub-Kliment 27). Not solo.
- **Proof and presentation:** Exercised on physical iPhones, with results recorded in docs/WORKLOG.md and docs/IPHONE_TESTING.md. SampleGram is a second app built only on the SDK. There is a TypeScript verifier package with a CLI and a drag-and-drop web verifier. No hosted URL is listed, and the README says the demo uses a staging identity, not an Orb scan.
- **Friction they reported:** WORKLOG notes a v4 verify response-shape mismatch: the code expected a top-level signal_hash, but v4 puts it in responses[]. It also says "idkit-swift on Linux: confirmed unusable" because it ships as a precompiled XCFramework, so they had to vendor Keccak. Whether the simulator's iPhone-to-browser flow supports v4 proofOfHuman was left unconfirmed.
- **Why it likely won (inference):** Inference: a native iOS IDKit integration is rare among winners. It uses Proof of Human as the root of trust for content provenance against AI fakes, and packages it as a reusable SDK and verifier that carries one World proof into every later capture.

### 36. Airlock (tokyo2026)
- **Prize:** World - Best Use of World ID for Agents
- **Repo:** https://github.com/cheng-chun-yuan/airlock
- **Idea:** An OpenAI-compatible gateway. It de-identifies requests with a local model and tests whether they can be re-identified. Confidential payloads wait until a World ID-verified human with a live ENS approver role approves that exact payload hash, and high-risk ones need two distinct humans.
- **Problem:** AI agents send confidential documents to third-party frontier models with nobody asking whether they should, and redaction alone still leaks. 'Someone approved it' is weak when one person holds two accounts or a former approver keeps access.
- **For:** Teams handling confidential data (legal, sales) whose AI agents, such as LibreChat or Claude Code, call OpenAI-compatible APIs.
- **SDK features used:** World ID for Agents (Human Continuity OIDC on sandbox.auth.world.org): auth code + PKCE S256, nonce = hash of the approval id and payloadHash, max_age 300s. JWKS checks cover iss, aud, nonce and auth_time, and state is single-use (approval/src/oidc.ts)., IDKit 4.3.0 browser bundle from idkit-core: `proofOfHuman`/`orbLegacy` with signal = payloadHash, `allow_legacy_proofs`, RP signing, and /api/v4/verify with the staging token (approval/src/worldid.ts), Nullifiers / sybil resistance: a nullifier commitment is stored under the approver's ENS subname to enforce the two-person rule, with their own replay guard because v4 returns success on reuse, Human-in-the-loop approval with cancel, expiry, revoked-role and replay paths, all audited
- **Other sponsors:** ENS (ENSv2 policy records, EAC, linkToNode, wildcard), MultiBaas (Curvegrid) event push
- **Team:** 1 contributor (cheng-chun-yuan, 100+ commits). Solo.
- **Proof and presentation:** Live at airlock.polyoctant.com, with a 3-minute judge tour and a shared demo gateway. ENS names are on app.ens.dev and Sepolia contracts are linked. docs/SUBMISSION.md maps each track requirement to a file, and docs/VIDEO-SCRIPT.md is the ~3-minute video script. 35 unit tests plus end-to-end runs against the real World sandbox. The README has an integration debrief.
- **Friction they reported:** Five issues: v4 verify returned `app_not_migrated` and v2 returned 'Action not found'; the staging token is "only discoverable through the Portal MCP's instructions"; the IDKit CDN build fails WASM init; docs call v4 nullifiers one-time-use though they behave deterministically; and the sandbox issues a new `sub` on every sign-in, so identity binding cannot be tested. They asked for operation context in the ceremony UI.
- **Why it likely won (inference):** Inference: it answers the track checklist point by point (official sandbox, full journey, deny, cancel and expire paths, backend validation, debrief). The human check sits exactly at an irreversible agent action, data egress, and is bound to that payload.

### 37. Lortnoc Tahc (tokyo2026)
- **Prize:** ENS - ENSv2 Existing Project 2nd place + World - [Cont] Best IDKit Use Case
- **Repo:** https://github.com/forever8896/lortnoc_tahc
- **Idea:** A browser extension that hides encrypted messages inside LLM-generated cover text on public platforms. The Tokyo continuation adds a gate that releases a post's key only to readers who prove a rule, such as World ID human, selfie, nationality, ENS space or NFT holder.
- **Problem:** Conversations on public, unencrypted platforms (Telegram, comment sections) are readable by the platform and by onlookers. Gated groups inside public spaces need a way to prove eligibility (human, nationality, membership) without revealing who the reader is.
- **For:** Privacy-seeking users and communities, journalists and whistleblowers, and citizens joining country-specific conversations.
- **SDK features used:** IDKit 4 `IDKitRequestWidget` with the `proofOfHuman`, `selfieCheck` and `identityCheck` presets, opened in an extension tab (extension-everywhere/src/world/world.ts), Proof of Attributes: nationality through Identity Check (passport/eID schemas 9303/9310), with a World ID 3.0 document-credential fallback, Per-post actions (signal = ref‖readerPub) and per-space actions, so bans stick through stable nullifiers. Requests are RP-signed and nonces are single-use (gate/world.mjs)., Onchain plus server-side verification: /api/v4/verify with the staging token, and `WorldIDVerifier.verify` on World Chain, which must be confirmed by at least 2 independent RPCs, Production, staging and sandbox environments, with real phones on sandbox and the simulator on staging
- **Other sponsors:** ENS (ENSv2, won 2nd), 0G (membership contract on mainnet, sealed inference), Sui / Walrus / Seal, LI.FI, Semaphore v4, Optimism (NFT spaces)
- **Team:** 2 contributors (forever8896 210 commits, KirstenPomales 56). A Continuity project: the repo was created at Lisbon on Jul 24, 2026.
- **Proof and presentation:** The public gate runs at lortnoc-gate.fly.dev and answers a /health curl. The lortnoctahc.com/everywhere World page lists app and RP ids and live curl proofs. Unit tests cover every refusal, a live browser test hits the widget, simulator, World API and World Chain, and gate/world-phone.mjs runs a passport proof from a real phone.
- **Friction they reported:** Commit: "passport (Identity Check) proofs failed on World Chain — absent signal is 0, not hash('')". Their code notes that a single public RPC once accepted a tampered proof, because verify() returns nothing on success. Real phones needed SANDBOX requests while the simulator used staging. One-time-per-action v4 proofs forced a per-post action design.
- **Why it likely won (inference):** Inference: this is a Continuity IDKit entry that goes beyond Proof of Human. It uses three credential types, including nationality (Proof of Attributes), and verifies on World Chain with redundant RPCs, inside an existing product that has live infrastructure.

### 38. Lifeline (tokyo2026)
- **Prize:** Sui 3rd place + World - Best Use of World ID for Agents
- **Repo:** https://github.com/DivyanshGoel20/ethglobal-tokyo
- **Idea:** Uncollateralized USDC credit lines on Arc and Sui, one per World ID-verified human, that agents draw on for x402 payments. Risky or over-cap payments wait for a fresh human approval, and defaults are recorded on-chain.
- **Problem:** Agents can hold money but cannot hold debt, so an agent that hits an x402 paywall it cannot afford has no accountable credit. Uncollateralized lending fails if one person can open many lines and walk away.
- **For:** Humans whose AI agents buy x402 resources, x402 sellers, and partner World apps that want to know whether a human repays.
- **SDK features used:** IDKit 4.3 `proofOfHuman()` (Proof of Human / Orb, with the legacy Orb fallback) verified through the v4 API (web/src/lib/world.ts, api/auth/world-verify, WorldAuthGate.tsx), World ID sessions for returning users, each proof accepted once (api/auth/world-session), World ID for Agents device authorization grant on sandbox.auth.world.org. Checks: RS256 JWKS, exact issuer, audience, orb-v3 acr, fresh auth_time, and binding of the pairwise sub (web/src/lib/worldAgents.ts, api/pay/holds/[holdId]/approval)., MiniKit 2.0.3 wallet sign-in inside a World mini app (/mini, components/mini/MiniGate.tsx), Pairwise sub used for a cross-app 'standing' registry (/.well-known/lifeline-sector.json)
- **Other sponsors:** Sui (won 3rd), Arc / Circle (Gateway x402 batching, USDC), Intercepta (risk screening), Stripe
- **Team:** 1 contributor (Divyansh Goel, 65 commits). Solo.
- **Proof and presentation:** Live at web-production-2ccec.up.railway.app, with arcscan and suiscan contract and tx links. End-to-end scripts include e2e:world-agents (approve and --deny). About 199 tests across Foundry, Move, web and the Sui library. The README has debriefs for IDKit, World ID for Agents and Intercepta, and there is an MCP server for Claude Code.
- **Friction they reported:** "a uniqueness proof works once per person per action, and the portal has no setting to raise it", so returning sign-in had to be redesigned around sessions. Error codes arrive only as onError codes plus a console debug report. The sandbox gives each browser its own fake identity. Guides live behind the MCP endpoint rather than /docs. They want the approval screen to show what is being approved ("$5 to this seller").
- **Why it likely won (inference):** Inference: it puts World ID for Agents at the exact moment the track targets, a human's fresh yes before an agent's money moves. It uses the headless device flow, sub binding and denied or expired paths, on top of a credit design that only works with sybil resistance. It also covered IDKit, sessions and MiniKit, solo.

## Overlap
79 projects selected both Hedera and World as partners (Cannes 14, New York 10, Lisbon 20, ETHOnline 35). 13 won a Hedera prize, 10 won a World prize, and only DIVE (Cannes, about 5 people) won both.
