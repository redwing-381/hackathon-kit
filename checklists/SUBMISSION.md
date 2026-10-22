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

## Demo
- [ ] Live demo link works in a private window
- [ ] Video within the shortest limit among your tracks (some say ≤3 min, some ≤5 min)
- [ ] The video shows each prize requirement, including the failure path if a track asks for one

## Every targeted track
- [ ] `/prize-check` shows every requirement in `docs/PRIZES.md` as met, with evidence
- [ ] Up to 3 partners chosen in the submission form, each with how you integrated them and feedback

## Sponsor-specific asks seen on the Mumbai prize page (re-check on the day)
- [ ] **Uniswap:** `FEEDBACK.md` in the repo, plus the Uniswap Developer Feedback Form with a link to it
- [ ] **Arc:** Arc Studio project URL; Studio shown in the demo; architecture diagram; say which bounty you're submitting for
- [ ] **Hedera:** Hedera transaction ID in the README; a video of 5 min or less linking to HashScan; contracts verified on HashScan where applicable
- [ ] **Ethereum Foundation:** a "CROPS" section in the README; a free/open-source license; video of 3 min or less; no trackers or analytics
- [ ] **0G:** live demo link, contract addresses, team names plus Telegram and X contacts; video under 3 min
- [ ] **Definitive:** short demo video posted on Discord and X, tagging @DefinitiveFi
- [ ] **Chainlink:** CRE simulation output or deployment shown
- [ ] **ENS:** ENSv2 on mainnet or Sepolia and central to the product; functional demo (no hard-coded values); live demo link; open-source code
