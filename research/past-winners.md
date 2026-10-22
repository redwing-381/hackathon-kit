# How past winners built their projects

Researched Oct 22, 2026, from public repos (read only, nothing run). This covers the sponsors still in play for a From Scratch, solo entry. The Surety (World) breakdown is in `surety-process.md`.

## Hedera: "AI & Agentic Payments" winners, ETHOnline 2026
ETHOnline ran online for about 10 days, so the scope was larger than a 36-hour event allows. The patterns still transfer.

| Project | Team | Key facts |
|---|---|---|
| **Carpool** | Solo | TypeScript monorepo; x402 via the **Blocky402** facilitator; HTS USDC payouts; **HCS** anchors as an audit trail; a 61-check verifier anyone can re-run against the mirror node; candid "what's proven" README. **SDK only, no Solidity.** |
| **AutoVoyage** | 5 people | Started from Hedera's official **Scaffold-HBAR x402** template. Spending mandate (per-transaction, total and expiry limits), human confirmation before booking, HCS audit and registry topics. **README tables mirror the prize text line by line**, including "Not built" rows. Video and live links. |
| **Turnstile** | Solo | Almost all code written by Claude Code, one subagent per issue in its own git worktree. Mandate with spend cap and seller allowlist; raising the cap needs human approval (a Privy quorum). HCS receipts. A 2:40 video showing a live Hedera payment. |

**Patterns:**
- **Settlement:** all three used **Blocky402** and **HCS** as a receipt or audit log.
- **No Solidity:** none used Solidity, the Hedera Agent Kit or scheduled transactions.
- **Spending controls:** the two strongest had spending controls plus human approval above a limit.
- **Proof:** transaction IDs with HashScan links, live endpoints, and "real vs simulated" sections.

## 0G winners, ETHGlobal Cannes 2026 (in person, 36 hours)

| Project | Team | Key facts |
|---|---|---|
| **Alpha Dawg** | 2 | The deepest integration. 0G Compute through the broker SDK, with **TEE verification (`processResponse`) on every call**. 0G Storage as memory that grows each cycle. An ERC-7857 iNFT on 0G Chain. `CLAUDE.md` holds "verified SDK patterns", an "error → fix" table and a `bounty-auditor` subagent. |
| **DIVE** | About 5 | Every 0G piece: Compute with TEE checks, encrypted Storage, and iNFT agents. Its 0G helper files were identical to the author's earlier hackathon repo; that reuse is **not allowed on From Scratch**. README has a "Track Qualification Checklist" and a "Judge Defense" Q&A. Almost no tests. |
| **Orchestra** | About 4 | The shallowest 0G use: Storage as shared agent memory, and Compute through an OpenAI-compatible endpoint behind a UI switch. Strong safety story (AI gatekeeper plus Ledger hardware approval). |

**Patterns:**
- **Schedule:** started Friday evening, committed through the night, last commit 2–4 hours before the deadline.
- **0G as working memory:** all three treated 0G Storage as working memory, not an archive.
- **Integration depth:** the deeper winners used broker SDK + `processResponse` + Storage + an iNFT. They were **teams, not solo**.
- **Tests:** thin everywhere. Proof was mostly addresses and topic IDs.
- **Caution:** one repo ran Claude with permission prompts turned off (`bypassPermissions`). Don't copy that.

## ENS: "Best Use of ENSv2" winners, ETHGlobal Tokyo 2026 (same track text as Mumbai)

| Project | Place | Key facts |
|---|---|---|
| **Relay** | 1st (3 people, one did most commits) | The product only works through ENS. It uses nearly every ENSv2 feature (registry tree, EAC roles, Permissioned Resolvers, expiry as session end, aliasing, agents as subnames). About 700 TypeScript test cases and a "one-minute live check for judges" script. |
| **ENS Drive** | 2nd (**solo, ENS only**) | Extended ENSv2's access control in Solidity, with 71 Foundry tests including fuzz, invariant and symbolic proofs. `CLAUDE.md` has "Facts learned the hard way". **Pitched to the ENS team 3 times during the event and changed the project after each pitch.** README sections: "What's new vs stock ENSv2", "Honest limits". |
| **Tide** | 3rd (3 people) | ENS used as a parameter store plus a tightly scoped agent role, with disallowed writes shown reverting. ENS was one of five sponsors, which likely capped its place. |

**Patterns:**
- **Failure paths:** all three showed denied or reverted writes onchain.
- **Live, verifiable demos:** all three had live demos and judge-runnable checks.
- **ENS central:** the more central ENS was to the product, the higher the place.

## Process lessons across all winners
1. **Map prize text to a checklist in the README**, line by line, including what isn't built. The kit's `docs/PRIZES.md` and `/prize-check` do this.
2. **Make proof verifiable:** transaction IDs with explorer links, a script judges can run, and "real vs simulated" sections.
3. **Show the failure path working**, not just the happy path.
4. **Put verified facts in `CLAUDE.md`:** SDK patterns that work, an error → fix log, and decisions marked "do not revisit".
5. **Use official templates** (e.g. Scaffold-HBAR). Don't paste code from your own earlier repos on From Scratch.
6. **Talk to sponsor judges during the event** and change the project based on what they say.
7. **Depth beats breadth:** sponsors place you higher when their tech is the core of the product rather than one of five integrations.
