# How Surety was built (ETHGlobal Tokyo 2026)

- **Repo:** https://github.com/Rohitamalraj/Surety
- **Showcase:** https://ethglobal.com/showcase/surety-ms4gx
- **Result:** Winner of World: Best Use of World ID for Agents. They targeted ENS, World, Uniswap and Curvegrid.
- **Team:** 2 committers (Rohit Amalraj and Azarudeen, both at LICET), though the plan was written for 3 people.
- **Commits:** 117, from Sat 12:36 to Sun 06:43 JST. Every commit is co-authored by Claude: Opus 5.5 for Rohit, Sonnet 5 for Azarudeen.

## 1. Decided everything before the event
A PRD and a "Claude Code Setup Guide" existed as PDFs dated Sep 24, the day before the event. In the repo they became `docs/PRD.md` (21 sections, including a threat model, a decision log and MVP/stretch/out-of-scope lists) and `docs/TEAM_PLAN.md` (who owns which files, sponsor track, subagent and workshops for each person).

## 2. Set Claude up like a team, in the first minutes
- **`CLAUDE.md`:**
  - the stack and who owns which folder
  - 6 non-negotiable security rules
  - World ID sandbox gotchas researched in advance
  - "one PR-sized change per commit (judges check history)"
- **4 subagents** (contracts, backend, frontend, docs). Each is limited to one folder, told which PRD sections to read, and given rules like "not done until `forge test` passes" and "never describe a function that doesn't exist".
- **Interfaces locked first:** Solidity interfaces and REST shapes. The frontend was built against mocks shaped like the real API.
- One branch per person, merged at sync points.

## 3. Risky work first, with fallbacks written in advance
- **Sync points:** S0 10:00 interfaces locked → S1 13:00 go/no-go → S2 17:00 on Sepolia → S3 22:00 end-to-end → S4 02:00 freeze → submit 08:00, an hour before the 09:00 deadline.
- **Riskiest first:** the World ID sandbox spike came first.
- **Fallbacks in writing**, such as "sandbox broken → labelled mock, still validate on the server".
- "Blocked for more than 30 minutes → take the fallback."

## 4. What actually happened (git)
- **12:36–14:16:** contracts, tests, the World ID backend, the Uniswap hook, the ENS registry, deploy scripts and the Uniswap feedback doc.
- **15:26:** the whole frontend in one batch, reusing a design system from an earlier project of theirs.
- **16:15:** a test suite run against a copy of real Sepolia found and fixed 5 defects, plus docs separating what was real from what was simulated.
- **21:51:** "Remove every mock and dev shortcut". Deployed at 22:21 and branches merged at 23:29, about 5 hours behind plan.
- **After the 02:00 freeze they kept building:** a real AI payments agent, a live attack demo where the agent is tricked by an email in its inbox (with a scripted fallback), the README and a pitch deck built as a web page.
- Commits often came in bursts of 5–9 within the same minute: they built a chunk with Claude, then split it into small commits.

## 5. The demo script was the acceptance test
A 3-minute script, with each step tied to a sponsor. The World step shows the **cancel → claim held** path, which matches Tokyo's World requirement to show a denied, expired or cancelled path.

## 6. Material for the judges
- The README covers each sponsor's usage, flow diagrams, addresses and real transaction links.
- A real Uniswap `FEEDBACK.md` lists actual docs friction.
- The showcase write-up names gotchas they found (for example, an ENS permission leak, fixed by deploying a resolver for each policy).

## Lessons
1. Finish the idea, PRD, sponsor mapping and demo script before the event.
2. `CLAUDE.md` with non-negotiable rules and pre-researched gotchas; one subagent per folder, each with a tests-before-done rule.
3. Lock interfaces, build against mocks, and remove the mocks at a set time.
4. Spike the riskiest sponsor integration first, with its fallback already decided.
5. Turn each prize requirement into a demo step.
6. Build in slack and stretch goals you can drop.
