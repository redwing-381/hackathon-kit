---
description: Re-check every live claim (addresses, transactions, names, links) read-only, and save a dated report
---

Read-only. Never sign, send or deploy anything. Never print a key, or an RPC URL that contains an API key.

1. **Collect the claims.** Take every live claim from `README.md` (the Proof and "Verify it yourself" sections and each sponsor section), the Evidence column of `docs/PRIZES.md`, and any deployment files the project writes. A claim is anything a judge could click or call: a contract address, a transaction hash, a name or record, a topic or account id, the live URL, the video link.
2. **Check each claim** with public read-only calls: `cast code`, `cast receipt` and `cast call`, a block explorer or mirror-node API through `curl`, or a plain HTTP request for URLs.
   - A contract has code at that address, on the network the README names.
   - A transaction exists on that network with the expected status. A failure-path transaction should show as failed.
   - A name or record resolves to the value the README states.
   - The live URL loads (HTTP 200), and the video link opens.
3. **Check spend.** Read the balance of every project account and compare total spend with the caps in `CLAUDE.md`, "On-chain limits".
4. **Save the report** as `docs/checks/live-<YYYY-MM-DD-HHMM>.md`:
   - one row per claim: the claim, where it's stated, the check run, the result;
   - balances against caps;
   - the README or PRIZES lines that need fixing.
5. **Report** only the failures and mismatches, briefly. If everything holds, say so in one line.

In the last hours before the deadline, run it every hour with `/loop 60m /verify-live`. When a claim fails, correct the README or redo the step on purpose. Never leave a claim that the chain contradicts.
