# Submission checklist

Aim to submit **1 hour before the deadline**.

## Repo
- [ ] Repo is public, and the link opens in a private browser window
- [ ] Commit history is incremental, with no giant commits on the final day. 1inch states this outright.
- [ ] No secrets committed (`git log -p | grep -i -E "private|secret|key"` and check what comes up)
- [ ] License file present, if a track requires open source

## README
- [ ] Problem, solution and architecture diagram
- [ ] One section per sponsor: exactly how its tech is used, with links to the lines of code
- [ ] Deployed contract addresses and real transaction links
- [ ] Setup steps that work from a fresh clone
- [ ] Clear statement of what is real and what is mocked or simulated
- [ ] A "Verify it yourself" section: 3–6 read-only steps a human or AI judge can follow, each with the value they should see
- [ ] `/verify-live` ran within the last hour with no mismatches (report in `docs/checks/`)

## Demo
- [ ] Live demo link works in a private window
- [ ] Video is **2–4 minutes and at least 720p** (ETHGlobal rejects uploads outside this), and also within the shortest limit among your tracks
- [ ] Video uses your own voice: no speed-up, no phone recording, no AI voiceover, no music-plus-captions instead of talking
- [ ] The video shows each prize requirement, including the failure path if a track asks for one

## Video, deck and finale
- [ ] Go through `checklists/DEMO_AND_FINALE.md`: one facts file for every number, the video script, the deck on the organiser's template, and the in-person finale if there is one.

## AI attribution (ETHGlobal rule)
- [ ] README "How AI was used" section filled in: tools, which files/code AI helped with, what humans decided
- [ ] Spec files, prompts and plans are committed (`CLAUDE.md`, `.claude/`, `docs/`). Don't delete them before submitting.

## Every targeted track
- [ ] `/prize-check` shows every requirement in `docs/PRIZES.md` as met, with evidence
- [ ] Every money item in `docs/PLAN.md` works live and appears in the video
- [ ] Every "Traps and disqualifiers" line in `docs/PRIZES.md` is checked off
- [ ] Up to 3 partners chosen in the submission form, each with how you integrated them and feedback

## Sponsor-specific asks: Agentic Markets (Dec 3–6, 2026; prize page read Dec 1, re-check on the day)
Details: `research/agentic-markets-sponsors.md`. Mumbai's list is in git history if you need it.
- [ ] **Hedera, Most Profitable Agent:** agent has its own Hedera account; at least 1 payment received for work and at least 1 input paid for; revenue from counterparties other than the builder; revenue/cost ledger with HashScan links; README covers setup, architecture and the economic model; video shows earning and spending
- [ ] **Hedera, Smartest DeFi Agent:** agent decides and executes at least 1 DeFi action on Hedera testnet or mainnet; README explains **how the agent decides**; video shows a decision and the action
- [ ] **Hedera (both):** public repo; video ≤5 min (2–4 min satisfies both)
- [ ] **ENS:** agent names registered on Sepolia or mainnet and resolving; ENS clearly improves identity or discoverability; no hard-coded values; **working live demo link** (a video alone fails)
- [ ] **Tachi:** contract deployed with Tachi on Bitcoin Signet; working end-to-end flow
- [ ] **Uniswap:** tracks were "coming soon" on Dec 1. Copy their asks here once published. At Mumbai they asked for `FEEDBACK.md` plus their feedback form.
