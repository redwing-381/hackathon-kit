# Before the event (no project code)

Learning the tools beforehand is allowed. Writing project code is not, on the From Scratch track.

## Application
- [ ] Check which track your application says: From Scratch, or a Continuity path (Extend Open Source / Ship a Feature). Continuity-only prizes (e.g. Hedera "Built on Hedera") need Continuity chosen at application time.
- [ ] ETH stake shows as paid on the Hacker Dashboard. Applying alone doesn't confirm your spot.

## Hackathon laptop
- [ ] Claude Code installed and signed in
- [ ] git installed; GitHub CLI signed in (`gh auth login`)
- [ ] Node 20+, Python 3.11+, and Foundry if you'll write contracts (`forge --version`)
- [ ] Kit copied over; `./new-project.sh /tmp/kit-test` works, then delete `/tmp/kit-test`
- [ ] In Claude Code, open the test project and check that `/sync`, `/commit-small`, `/prize-check`, `/research-plan`, `/spike`, `/eval-round`, `/log` and `/plain-english` appear, and that the agents are listed
- [ ] If the project will call AI models or record a demo video: Playwright and ffmpeg installed (`npx playwright --version`, `ffmpeg -version`)

## Wallets and testnet funds
- [ ] Separate **test-only** wallets for deployer, agent and signer. Never use a wallet that holds real funds.
- [ ] Testnet funds on the chains you're likely to use (from each sponsor's faucet)
- [ ] Keys go only in a `.env` on the laptop, never in the kit or a repo

## Sponsor accounts and docs
- [ ] Developer accounts and sandbox credentials for each sponsor you're likely to target
- [ ] Read each sponsor's docs, and run their quickstart in a throwaway folder that you delete afterwards
- [ ] Note any gotchas you find. They go into `CLAUDE.md` → "Sponsor facts" on day one.
- [ ] Re-check https://ethglobal.com/events/agenticmarkets/prizes. As of Dec 1, Uniswap's $5k tracks were still "coming soon".

## Sponsor check for Agentic Markets (see `research/agentic-markets-sponsors.md`)
Practise only in throwaway folders, and delete them afterwards. Anything project-specific you make before the start can't be used on From Scratch.
- [ ] **Hedera:** set up the workshop tools (Hedera Skills, Docs MCP, Scaffold HBAR, Harness) using the checked commands in `research/agentic-markets-hedera-workshop.md`. Run one x402 payment on testnet through the Blocky402 facilitator and see it on HashScan.
- [ ] **ENS:** read the ENSv2 docs and ENSIP-25/26. Practise registering and resolving a throwaway name on Sepolia. Register the project's real agent names only after hacking starts.
- [ ] **Tachi:** read https://docs.tachibtc.com/evm, get Bitcoin Signet test funds, and deploy their example contract.
- [ ] **Uniswap:** nothing to test until tracks are published. Re-check at the opening ceremony.
- [ ] Pick at most 3 partners; tracks from the same partner count as one.
- [ ] Write what worked into a notes file. On day one it goes into `CLAUDE.md` → "Verified SDK patterns" and "Error → fix log".

## Team
- [ ] Roles decided: who is A / B / C
- [ ] Team chat channel ready
- [ ] Each person knows which workshops to attend (see the event schedule)
