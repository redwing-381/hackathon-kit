# Before the event (no project code)

Learning the tools beforehand is allowed. Writing project code is not, on the From Scratch track.

## Application
- [ ] Check which track your application says: From Scratch, or a Continuity path (Extend Open Source / Ship a Feature). Continuity-only prizes need Continuity chosen at application time. Applications close Oct 23. To change your track, contact ETHGlobal before then.

## Hackathon laptop
- [ ] Claude Code installed and signed in
- [ ] git installed; GitHub CLI signed in (`gh auth login`)
- [ ] Node 20+, Python 3.11+, and Foundry if you'll write contracts (`forge --version`)
- [ ] Kit copied over; `./new-project.sh /tmp/kit-test` works, then delete `/tmp/kit-test`
- [ ] In Claude Code, open the test project and check that `/sync`, `/commit-small` and `/prize-check` appear, and that the agents are listed

## Wallets and testnet funds
- [ ] Separate **test-only** wallets for deployer, agent and signer. Never use a wallet that holds real funds.
- [ ] Testnet funds on the chains you're likely to use (from each sponsor's faucet)
- [ ] Keys go only in a `.env` on the laptop, never in the kit or a repo

## Sponsor accounts and docs
- [ ] Developer accounts and sandbox credentials for each sponsor you're likely to target
- [ ] Read each sponsor's docs, and run their quickstart in a throwaway folder that you delete afterwards
- [ ] Note any gotchas you find. They go into `CLAUDE.md` → "Sponsor facts" on day one.
- [ ] Re-check https://ethglobal.com/events/mumbai/prizes. World, ENS, Arkiv and Whitechain were still "coming soon" as of Oct 22.

## Team
- [ ] Roles decided: who is A / B / C
- [ ] Team chat channel ready
- [ ] Each person knows which workshops to attend (see the event schedule)
