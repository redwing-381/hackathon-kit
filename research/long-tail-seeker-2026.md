# Long Tail hackathon (CoinGecko API x Superteam, Solana): Seeker Mobile track research

**Collected on:** 2026-12-08. **Sources:** the links in each section. Everything here is a dated snapshot. Re-check the live pages before relying on it. Inferences are marked as such.

## Event facts
- Page: https://superteam.fun/earn/hackathon/long-tail. Track page: https://superteam.fun/earn/listing/long-tail-seeker-mobile-apps-with-coingecko-data
- Build window: 1–15 Dec 2026. **Submissions close 15 Dec 23:59 UTC. Results 22 Dec.** The free Analyst API key form closes **12 Dec 23:59 UTC**.
- Seeker track prizes: 1st $3,000 USDC + 3 Seekers + 1-year Analyst plan; 2nd $2,000 + 2 Seekers; 3rd $1,250 + 1 Seeker; 4th and 5th get 1 Seeker + a 6-month plan each. Submissions shown on the track page: 44 on Dec 7, 62 on Dec 8.
- **Rules:**
  - Native Android only (Expo, React Native or Kotlin), started from an official Solana Mobile template. Wrapped web apps and PWAs are rejected.
  - Working Mobile Wallet Adapter or Seeker Connect flow. Judges install the APK themselves.
  - No CoinGecko API key inside the APK (use a proxy). A leaked key disqualifies the entry.
  - Works on devnet or mainnet. CoinGecko attribution wherever its data is shown.
- **Judging:**
  - Usefulness
  - CoinGecko data at work
  - Execution
  - Solana integration
  - Design and demo
  - The track's own lens: "only makes sense on a phone". Bonus for SKR, the Seeker Genesis Token and dApp Store readiness.
- **The sponsor's own suggested ideas** (expect many entries like these): price alerts with one-tap swap; scan before you buy (camera QR or address, then a risk report); tap to pay with any token; a home-screen portfolio widget; tokenized stocks in your pocket.

## Prior art (from a subagent's web research; links in its sources)
- **Solana Mobile MONOLITH winners (Apr 2026):** NOMI, Echo Protocol (GPS), Pumpville, Tramplin, PredictTok (swipe feed of prediction markets), Cue, Foresee, Backyard Fi, SeekerClaw (Android background agent), Cashflow, Seek (physical scavenger hunts). https://solanamobile.com/blog/solana-mobile-monolith-hackathon-winners-announced
- **Solana Mobile CLOCK IN winners (Nov 2026; judged on "stickiness" first, and winners had to publish on the dApp Store):**
  - Sprouts: swap round-ups shown as a garden
  - Vanna
  - Glyf: prices and payments inside the keyboard
  - Battle Cities
  - Paytience (SKR prize): target-price orders
  - https://solanacompass.com/news/solana-mobile-clock-in-hackathon-winners-sprouts-takes-30k-as-11-seeker-apps-split-135k
- **Colosseum:** mobile and consumer winners lean toward predictions, social trading and games (Breakout: Trepa, TypeX keyboard, LootGO walk-to-earn; Cypherpunk: Capitola, Fora, Toaster.trade).
- **CoinGecko MCP Hackathon 2025 winners** included no native mobile app. https://www.coingecko.com/learn/mcp-hackathon-winners-2025
- **dApp Store:** Seed Vault Wallet now tracks portfolios natively. DexScreener and Birdeye are already listed. Many perps, prediction and yield apps.
- **Crowded categories:** prediction markets, perps and social trading, yield aggregators, portfolio dashboards, screeners, paper trading, AI trading agents, and swipe feeds for memecoins (Swipe.fun, Chinder, Slide.fun, Ape In).
- **Pattern (inference):** winners wrap data in a habit or an action. Phone-native features (GPS, camera, keyboard, background service) are rare but stand out. No winner paired price data with a sensor or OS surface, except the keyboard apps.

## CoinGecko API on the hackathon key (Analyst), read from docs.coingecko.com
- **Solana onchain (network id `solana`):**
  - token price (up to 100 addresses) and token info, which includes `gt_score`, `holders.distribution_percentage`, `mint_authority`, `freeze_authority`, `is_honeypot`, `developer_address`, `developer_holding_percentage` and `launchpad_details`
  - `top_holders` (max 40 on Solana, beta) and `top_traders` (beta)
  - pools, pool `megafilter` (`no_honeypot` doesn't work on Solana), `trades/range` and `liquidity_events`
  - token OHLCV (from Sep 2021)
- **Wallets:** `balances`, `pnl`, `trades` and `transfers` all cover Solana since 2026-12-01. Native SOL transfers aren't supported yet.
- **Other:** `/rwas/*` (tokenized stocks, ETFs, commodities), public treasuries, `/news`, `/insights`, `/global` (Fear & Greed), `/coins/megafilter` (new Dec 1).
- **WebSocket** `wss://stream.coingecko.com/v1` (beta): `CGSimplePrice`, `OnchainSimpleTokenPrice`, `OnchainTrade` (now with `tx_from_address`), `OnchainOHLCV`, `OnchainPoolStats`, and `OnchainNewToken` (added 2026-12-06).
- **Not usable:** webhooks aren't part of hackathon access, according to the Builder Kit.
- **Rate limits:** 500 calls/min, 500k/month. There are no CORS headers, so a proxy is mandatory.
- **Attribution:** "Data provided by CoinGecko" (or "On-chain data provided by GeckoTerminal"), linked and placed next to the data.
- **Builder Kit recipes** (don't reskin these): consumer-wallet, market-agent, trading-screener, rwa-analytics. There's no recipe for the Seeker track. https://github.com/cg-growth/content/tree/main/hackathon-kits/long-tail-builder-kit

## Skeptic checks on shortlisted directions (2026-12-08)
- **Receipt or product scan into tokenized brand stock:** done before on Robinhood Chain (RECEIPT, Crumbs, Sep 2026) and as the Snap'nInvest hackathon project; off-chain by Grifin, Bumped and Tickar. No Solana or Seeker version found. xStocks trade on Jupiter for "allowed jurisdictions", with no published country list. Eligibility for India is unconfirmed.
- **Rug and exit alerts:** existing tools are Telegram bots or webhooks (ChainAlert, STA, G-BOT). No native mobile app with push alerts for dev-wallet sells or liquidity pulls was found.
- **Swipe feeds for new tokens:** crowded (see above).
