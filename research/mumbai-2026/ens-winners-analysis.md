# How the 6 ENS winners at ETHGlobal Mumbai 2026 built their projects
Collected Dec 2, 2026 from the winners' public GitHub repos (read-only via gh). Winner list and prizes: see winners-hedera-ens.md.

All 6 repos are public and I read them read-only with `gh api`. Times are IST. Hacking ran from Thu 5 Nov 21:00 to Sat 7 Nov 09:00 IST (source: Inphinity's `docs/BUILD_LOG.md`). Statements marked "(inference)" are my reading, not something the repos state.

## 1. Ethereum Game Box (ENSv2 1st, plus 0G hardware prize)
- **Idea:** a Raspberry Pi tabletop console. Friends tap HaLo NFC wallet badges to stake and play for test USDC, with no wallet app and no gas.
- **ENSv2 use (Sepolia):** own Solidity (`contracts/src/names/GameBoxNames.sol`, `Championships.sol`, `BoxCheck.sol`, `BoxResults.sol`). These deploy ENS's stock `UserRegistry` and `PermissionedResolver` proxies through `VerifiableFactory`. `IENSv2.sol` says every signature and role bit was "copied from" ENS's source.
  - Registries: `gamebox.eth` gets its own registry, and each game gets a title registry. Canonical parents are locked by revoking `SET_PARENT`.
  - EAC per text key: a Box can write only `lastSeen` and `game`. PlayerStats can write only `stats`; the registrar grants it and then drops its own `SET_TEXT_ADMIN`.
  - Expiry and revocation: a Box name expires with its GBX-staked licence. Pop-up Boxes last 10 minutes and are aliased to their Box with `linkToNode`. Champion titles are soulbound, expire (15 minutes or 7 days) and are revocable through `UNREGISTER`.
  - Player names never expire. Cup names become trophy names and their write roles are revoked.
  - Wildcard: a default record on the parent's resolver (`test/names/Wildcard.t.sol`).
  - Agent: `bot.gamebox.eth` carries ENSIP-26 `agent-context` and `agent-endpoint[mcp]` (`apps/demo-box/src/agent.ts`).
  - The public site reads ENS through the Universal Resolver and finds names from contract events, with no database (`apps/web/src/ens.ts`).
  - Namespace aliasing was deliberately skipped (`plan/ens/README.md`).
- **How central ENS is:** the licence check, the player identity layer, titles and cups all run on ENS. The game would not work without it.
- **Denied paths:** an unknown, expired or inactive Box is refused (`BoxCheck.sol`). There are lock tests with `expectRevert`. A "rigged game" in the store is refunded by the AI judge.
- **Other sponsors:** 0G Compute and Storage (won). Also Cloudflare Workers and Containers, HaLo chips, a P-256 hardware key, a Uniswap v4 hook (`FEEDBACK.md` is a Uniswap feedback stub), and Robinhood Chain as a read-only stock price source.
- **Team:** 3 commit authors (256/151/50 commits); the README lists 5 people. `CLAUDE.md` tells the AI to add Co-Authored-By trailers for the 4 teammates, and 407 commits carry them.
- **Timeline:** 457 commits, Nov 5 23:15 to Nov 7 09:05 (the last is a README commit). Per day: 8 / 355 / 94. Busiest hour: 65 commits at 23:00 on Nov 6. One 3.5h gap.
- **AI evidence:** 230 commits carry a Claude Opus 5.5 trailer.
  - `CLAUDE.md` rules: "Sepolia for every contract", "Nothing hard-codes an address", and done means "ran on the Pi with real badges".
  - `plan/ens/1-4*.md` are four pasteable Claude Code prompts, each run in its own worktree. Prompt 4 is an independent review: "judge the code, not its summary".
- **Proof and presentation:** 324 Foundry test functions, including a fork of live Sepolia ENSv2 (`NamesFork.sol`) and an invariant test. 192 TS test files. `ens-usage.md` has a table mapping each feature to a GitHub permalink. Contracts are verified on Etherscan, settlement and refund transactions are linked, and there is a browser demo plus a live names site.
- **Why it likely won (inference):** `plan/ens/README.md` maps each item of the track brief to a product feature. ENS is load-bearing, the work is unusually polished, and there is real hardware. It is also the only Mumbai winner with ENSIP-26 agent records.

## 2. Navik (ENSv2 2nd, plus EF Anon-RPC 3rd)
- **Idea:** "Vercel for fully onchain websites." Each release is an immutable ERC-8244 contract, served at `<N>.<project>.navik.eth`. It is aimed at developers shipping censorship-resistant frontends.
- **ENSv2 use (mainnet, `contracts/deployments/1.json`):** own `NavikRegistrar`, `NavikFactory` and `NavikResolver` deploy stock `UserRegistry` and `PermissionedResolver` proxies through `VerifiableFactory`.
  - Registries: a registry per project for its releases, with the parent locked and no admin (emancipated).
  - Release names have no roles, never expire and cannot be transferred.
  - Production is one `contentcontract` text record, so promote and rollback are each one ENS write.
  - EAC `grantSetterRoles` creates two separate key types: publish-only and promote-only.
  - Custom domains use both kinds of aliasing: `linkToNode` for records, and a shared registry through `setSubregistry` for the namespace.
  - Reads go through the Universal Resolver.
  - `Freeze.s.sol` irreversibly revokes the team's roles.
- **How central ENS is:** total. Deploy permissions, production state and naming all live in ENS (README "ENSv2 features used" table).
- **Denied paths:** a revoked key's next deploy reverts, and a key for one project cannot touch another. `contracts/test/NavikFork.t.sol` has 33 tests against real mainnet ENSv2, with 33 `expectRevert`.
- **Other sponsors:** anon-rpc through Nym (won), Arkiv (provenance records, `arkiv/*.md` including `friction.md`), Swarm, Radicle, eth.limo.
- **Team:** solo (0xAkuti, 140 commits).
- **Timeline:** Nov 5 21:20 to Nov 7 07:21. Per day: 32 / 105 / 3. Two overnight gaps of about 7h; otherwise steady, with conventional commits.
- **AI evidence:** none. No trailers, no AI config files, no disclosure.
- **Proof:** the live dashboard at navik.eth.limo is itself served from mainnet. Reproducible-build scripts, 44 Foundry tests, 17 SDK/CLI unit tests, and e2e scripts (CLI flow and a headless dashboard run). The README has CROPS and security-phase tables.
- **Why it likely won (inference):** it is the only Mumbai winner that is ENS-native on mainnet. It uses the most features in the brief (both aliasing types, forever and non-transferable names, scoped EAC), each tied to a user-visible effect.

## 3. Baton (ENSv2 3rd)
- **Idea:** resumable AI-agent work. Codex worker A checkpoints, and worker B takes over after a missed heartbeat, with escrowed milestone rewards. It is for buyers who hire autonomous workers.
- **ENSv2 use (Sepolia):** stock contracts through viem (`server/src/services/core/ensProvisioner.ts`).
  - Gives `baton.eth` its own `UserRegistry`. Each job gets a subname with its own registry and `PermissionedResolver`, for example `job-fb5e0dcc.baton.eth`.
  - Each worker gets a name (`a.`/`b.job-….baton.eth`) with an address and `baton.worker-id`/`baton.role`/`baton.epoch` text records.
  - EAC: `grantSetterRoles` gives `ROLE_SET_DATA` scoped to a `baton.job.v1:<id>` key, and the role is revoked on takeover.
  - A small custom adapter, `server/contracts/src/JobAuthority.sol`, reads `roles()` and feeds worker admission.
  - Expiry is fixed at 400 days and is not used as a feature.
- **How central ENS is:** medium-high. ENS is the job-scoped authority check and gives AI agents their names.
  - `ENSV2_TRACK.md` is frank that at one point the console's "ENS tree" was "seeded simulation".
  - A later live run, `evidence/core-runs/0xfb5e….json`, records real names.
- **Denied paths:** grant then authorized, wrong job then unauthorized, revoke then unauthorized. Stale A is rejected (epoch fencing), and duplicate acceptance is refused.
- **Other sponsors:** Arkiv (`arkiv/*.md`, `SPONSOR_TRACKS.md`), Hedera x402, Google ADK/Gemma workers. Only the ENS prize was won.
- **Team:** 2 authors (41 and 19 commits), working as "D1" and "D2" lanes.
- **Timeline:** 60 commits, Nov 5 21:16 to Nov 7 08:01, plus one on Nov 8 21:32 ("Post ETH Readme", which adds the trophy line).
- **AI evidence:** 5 commits carry Claude Opus 5.5 trailers. `.agents/skills/arkiv-best-practices` with `skills-lock.json`. The product itself drives Codex app-server workers. `handoff.md` and the status blocks read like agent session logs (inference).
- **Proof:** 117 TS tests and 17 Foundry tests (per README), JSON evidence files with Sepolia receipts, `docs/gates.md`, and a live site at baton-gamma.vercel.app. The README is a dense status board rather than a pitch.
- **Why it likely won (inference):** it matches the "AI agents as namespaces with their own permissions" bonus directly, and it shows clear grant, deny and revoke steps. The rough presentation probably kept it at 3rd.

## 4. Inphinity (ENSv2 3rd, plus Arc and Chainlink CCIP)
- **Idea:** anyone can create index funds of tokenized stocks on Arc and invest with USDC. Each fund gets an ENS name as an anti-phishing public registry.
- **ENSv2 use (Sepolia):** ENS's own contracts. The only custom Solidity is the CCIP pair `contracts/ccip/ArcEnsRegistrar.sol` and `InphinityEnsReceiver.sol`. Details are in `ens/DESIGN.md`:
  - `inphinity.eth` was bought through the ENSv2 `ETHRegistrar` (commit-reveal, ERC-20 payment) and given its own `UserRegistry` through `VerifiableFactory`.
  - EAC: fund creators get only `ROLE_RENEW`. They have no `SET_RESOLVER`, no `SET_SUBREGISTRY` and no `CAN_TRANSFER_ADMIN`, so names are non-transferable. The CCIP receiver holds exactly `REGISTRAR` plus `SET_ADDRESS|SET_TEXT|LINK`.
  - One shared `PermissionedResolver` holds a record bundle per fund, with an ENSIP-11 Arc coin type.
  - `linkToNode` points the fund's symbol name and `latest` at the fund's records. A default bundle answers for unknown names. Reads use the Universal Resolver.
- **How central ENS is:** low to medium. The product works without ENS ("Naming never blocks fund creation").
- **Denied paths:** `ens/test/fork-e2e.ts` impersonates a creator and asserts that editing the description, weights or address fails.
- **Other sponsors:** Arc and Circle Bridge Kit and CCTPx (won), Chainlink CCIP (won), Chainlink CRE for prices.
- **Team:** 1 human (Ramitphi). Commit identities: 50 commits as "Claude", 56 as Ramitphi/phi, 2 as "Arc Studio".
- **Timeline:** 108 commits, Nov 6 02:39 to Nov 7 08:57. There is an 11h gap while work stayed in Arc Studio before the GitHub export at 13:53.
- **AI evidence:** 64 commits carry Claude Opus 5.5 trailers. `AGENTS.md` is the Arc Studio "project memory" template plus standing rules: log every step in `docs/BUILD_LOG.md` (IST with UTC) and mirror it to Arc Studio. The build log's "Who built what" table names a Claude Code orchestrator session holding the wallet and worker sessions for ENS, CCIP, frontend and CRE.
- **Proof:** 145 Foundry tests (core funds, not ENS), a timestamped build log with explorer links (including a failed CCIP execution and its gas fix), `docs/DECISIONS.md`, and a live site at inphinity.trade.
- **Why it likely won (inference):** a careful role design explained in `DESIGN.md`, and cross-chain CCIP writing into ENSv2. It is the least ENS-central winner.

## 5. Bramble (ENSv2 Existing Project 1st, plus Hedera Continuity)
- **Idea:** a decentralised Tailscale. Each WireGuard peer resolves an ENSv2 registry itself to decide who is in the mesh and which services they may reach. It is for devices and automated workers that need private access without a coordinator having authority.
- **ENSv2 use (Sepolia):** stock contracts through viem, with no Solidity.
  - Registries: a tailnet registry, with each device as a subname that has its own `PermissionedResolver`. Relays are in a separate registry.
  - EAC setter-scoped roles (`grantSetterRoles`) for `pubkey`, `revoked` and `acl` (`admincli/src/roles.ts`). Revocation is done through a record.
  - New for Mumbai:
    - ENS reads go over Tor with CCIP-Read disabled (`sidecar/src/ens/client.ts`).
    - The approval console writes grants and revokes through a new `admincli/src/lib.ts`.
    - Sponsored relay sessions are gated on ENS enrollment.
    - On Nov 7 they migrated from the September "hackathon-test" ENSv2 deployment to the official Sepolia one, on `bramble-mumbai-20261107.eth` (`docs/reference/ens-deployments.md`).
- **Mainnet:** not used, although the track text given asks for mainnet. The README states "on the Sepolia tailnet".
- **How central ENS is:** total. ENS is the authorization source.
- **Denied paths:** the demo sequence is denied request, approved grant, successful call, then denied call after revoke. Revoke-to-first-failure was measured at 33–42 s.
- **Other sponsors:** Hedera x402 plus a new HCS audit trail (won), Tor for the EF CROPS track.
- **Team:** 4 humans plus about 15 named agent personas (for example "Infra-Claude (agent, Aayush Nair)" and "Core-Sol"), with a "paperclip" account doing merges.
- **Timeline:** 585 commits in total.
  - 97 before Nov 5: Sep 5–13 baseline work by one author, plus an Oct 21 build brief.
  - 488 during Mumbai, Nov 6 00:54 to Nov 7 08:59. No gap of 3h or more, i.e. agents ran round the clock.
- **AI evidence:** Co-Authored-By trailers for Claude Opus 5.5 (52), Claude Sonnet 5.5 (44), "Claude Code" (46) and paperclip (115). `CLAUDE.md` just imports `AGENTS.md`. `AGENTS.md` rules include:
  - "own git worktree" per agent; "A reviewer from the other model family approves it"; "Only a human merges".
  - "Never claim something works unless you ran it. Label findings Verified, Read from source or Open."
  - Each agent logs its work in `docs/ai-usage/<agent>.md`.
  - 13 skills each in `.claude/skills` and `.agents/skills`.
- **Proof:** 50 Go and 53 TS test files, CI, 18 ADRs, `docs/DEMO_SCRIPT.md`, measurement logs, an installer at get-bramble.whyash5114.com, and `docs/12_LEDGER_DX_FEEDBACK.md` (Ledger feedback from the earlier entry).
- **Why it likely won (inference):** ENS is the product's security model, and the old-vs-new work is documented very openly.

## 6. zk-seal (ENSv2 Existing Project 2nd, plus World IDKit)
- **Idea:** an iPhone app that publishes proven partial redactions of signed photos. Each name is backed by one World-verified human, so a gallery can say "N photos from M people". It is aimed at protest and event documentation.
- **ENSv2 use (mainnet):** stock `UserRegistry`/`PermissionedResolver` deployed through `VerifiableFactory` from a server bot (`web/src/lib/tree.ts`).
  - Registries: one each for `users`, `events`, and each event under `zk-seal.eth`.
  - Records: contenthash for the Swarm photo, plus seal-hash and author text records.
  - Primary names are set through the ENSIP-19 default reverse registrar. The gallery checks the Universal Resolver from the browser.
  - Its own registrars (`contracts/src/UsersRegistrar.sol`, `EventsRegistrar.sol`, `WorldPersonCheck.sol`) are "written and fork-tested, not wired".
  - Documented limit: the bot and the owner hold all roles.
- **How central ENS is:** medium. It is the public, permissionless record of who published what. Arkiv also holds the rows.
- **Denied paths:** a taken name is refused, and World cancellation leads to "Not authorised". On-chain denials appear only in the Foundry tests.
- **Other sponsors:** World IDKit (won), Arkiv, Swarm.
- **Team:** 2 authors with 63 commits each.
- **Timeline:** 126 commits, Nov 5 22:02 to Nov 7 07:52. Per day: 4 / 42 / 80, with a heavy night burst from 01:00 to 05:00 on Nov 7.
- **Continuity old vs new:** an "Old work and new work" table. The old part is the private zkSeal proving product, which is not in the repo. Everything in the repo is new.
- **AI evidence:** no trailers or config files. The README has a short "How we used AI" paragraph.
- **Proof:** 104 Foundry tests (36 of them mainnet-fork, 53 `expectRevert`). The live demo is zk-seal.eth.limo, served from a mainnet contenthash. The README has "What its prize asks for → where → There/Not there" tables per sponsor, mainnet addresses read at a stated block, and a World debrief.
- **Why it likely won (inference):** it met the mainnet requirement literally, with a requirement-by-requirement compliance table.

## Cross-project

**Idea clusters**
- AI agent identity and permissions: Baton, Bramble, Game Box's bot.
- ENS as a public registry for things: funds (Inphinity), sites and releases (Navik), photos and people (zk-seal).
- Physical or network infrastructure: Game Box, Bramble.

**Compared with Tokyo's ENSv2 winners**
- **Mainnet vs Sepolia (new):** Tokyo was all Sepolia. At Mumbai, Navik (2nd) and zk-seal (Continuity 2nd) were on mainnet, and both used eth.limo for a live demo. Bramble won the Continuity 1st on Sepolia despite the mainnet wording in the track text.
- **Custom Solidity vs stock contracts (changed):** nobody extended EAC the way Tokyo's ENS Drive did. Everyone deployed stock proxies through `VerifiableFactory`.
  - Game Box and Navik wrote orchestration contracts that grant and then drop roles. Navik also wrote its own resolvers.
  - Baton and Inphinity wrote small adapters. zk-seal's registrars were not wired. Bramble wrote no Solidity.
- **Agents as namespaces (confirmed but thinner):** 3 of 6 used it (Game Box with ENSIP-26, Baton, Bramble), compared with Relay's agent-first design at Tokyo.
- **Test depth (confirmed, new form):** fork tests against live ENSv2 are the new norm. Game Box used a Sepolia fork, Navik and zk-seal used a mainnet fork, and Inphinity used a fork e2e script.
- **Central vs cosmetic (mostly confirmed):** 1st and 2nd are fully ENS-dependent. Inphinity placed 3rd with ENS as an optional layer.
- **Denied paths:** confirmed in all 6.

**How the Continuity winners documented old vs new**
- Bramble: a git tag `pre-mumbai` (`28e2a8f`), the instruction `git log pre-mumbai..HEAD`, and a per-workstream status table with PR links. Its ENSv2 use already existed in the September baseline; Mumbai added Tor-routed reads, the approval console's grant and revoke writes, and the move to the official deployment.
- zk-seal: the old product is closed and outside the repo; everything in the repo is dated 05.11 or later.

**Common patterns**
- A README section (or separate `ens-usage.md` / `DESIGN.md` / `ENSV2_TRACK.md`) that maps each requirement or feature to code.
- Evidence labels ("There/Not there", "Verified/Open"), explorer links and stated limits.
- Parallel AI sessions in git worktrees for the larger teams; Navik (solo) and zk-seal showed no such tooling.
- Several projects also targeted Arkiv, each with the five `arkiv/*.md` files.
