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
- [ ] Re-check https://ethglobal.com/events/mumbai/prizes. As of Oct 22, only Arkiv and Whitechain were still "coming soon".

## Sponsor check (decides the final pick; see `research/mumbai-sponsors.md`)
- [ ] **Hedera:** in a throwaway folder, run the Scaffold-HBAR x402 example against testnet through the Blocky402 facilitator and see one payment on HashScan. Then delete the folder.
- [ ] **World:**
  - Register an app in the World ID Agent Pass portal (auth.world.org/portal).
  - In a throwaway folder, complete one verification round trip, validated on a local backend, and see what a cancelled or denied attempt returns.
  - Also try the IDKit JS example.
  - Then delete the folder.
- [ ] Re-check World's tracks on the prizes page. They changed twice between Oct 22 and Oct 24. If World's open tracks disappear, switch the second partner to **0G** or **ENS** and test its quickstart the same way.
- [ ] Write what worked into a notes file. On day one it goes into `CLAUDE.md` → "Verified SDK patterns" and "Error → fix log".

## Team
- [ ] Roles decided: who is A / B / C
- [ ] Team chat channel ready
- [ ] Each person knows which workshops to attend (see the event schedule)
