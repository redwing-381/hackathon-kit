# Hedera and World, explained simply

Written Oct 24, 2026, from the official docs (docs.hedera.com, auth.world.org/docs, docs.world.org) and the Mumbai prize page. It explains what each one is and what problem it solves. It does not suggest projects.

---

# Hedera

## In one line
A public network, like Ethereum, built so that transactions are **fast, cheap and predictable**.

## What makes it different
- **Fast, final confirmation.** The nodes reach agreement using a method called *hashgraph*. A transaction is final in a few seconds and can't be reversed afterwards.
- **Fees fixed in US dollars.** Fees are set in USD (usually fractions of a cent) and paid in **HBAR**, the native coin, so costs don't swing with the coin's price.
- **Run by a council** of large organisations rather than anonymous miners.
- **Accounts look like `0.0.12345`.** They can also have EVM-style `0x` addresses.

## The building blocks you'll touch
| Piece | Plain meaning | Gotcha |
|---|---|---|
| **HBAR** | The native coin; pays network fees | Get testnet HBAR from the faucet |
| **HTS** (Token Service) | Create and move tokens (e.g. USDC) **natively, without writing a smart contract** | An account must **associate** with a token before it can receive it |
| **HCS** (Consensus Service) | A public **topic** you post messages to. The network stamps each message with an order and a timestamp, giving an append-only log anyone can verify | Messages are public |
| **Smart contracts** | Solidity/EVM, like Ethereum | Not needed for your tracks |
| **Scheduled transactions** | A transaction that executes later, or once enough signatures arrive | |
| **Mirror nodes / HashScan** | Mirror nodes are a read-only REST API for history; HashScan is the block explorer | How you prove what happened |
| **SDKs** | JS/TS, Python, Java, Go, Rust, Swift | You can build everything without Solidity |

## x402 on Hedera (the core of your main track)
- **The problem:** software can't easily pay for things one request at a time. Cards need a checkout page, a signup, API keys and minimum amounts. An AI agent can reason and call tools, but it can't pay for what it uses.
- **The idea:** bring back the old web status code **HTTP 402 "Payment Required"**. The server says "pay X to Y"; the client pays inside the request and gets the answer.

**The flow, from Hedera's docs:**
1. The client requests a protected resource (e.g. `GET /data`).
2. The server replies **402** with *PaymentRequirements*: amount, asset, `payTo` account, and the `feePayer` (the facilitator).
3. The client builds a Hedera transfer, signs it, and sends it as a *PaymentPayload*.
4. The server forwards it to a **facilitator**'s `/verify`, which checks the asset, amount and destination.
5. The facilitator's `/settle` adds its own signature, **pays the network fee**, and submits the transaction to Hedera.
6. Once settlement is confirmed, the server returns the response.

**Why the facilitator matters:**
- The merchant runs no blockchain infrastructure.
- The paying client doesn't need HBAR for fees, but it **must hold the asset it pays with**.
- Examples: Blocky402, which all three recent winners used, Official x402 and Ax402. You can also run your own.

**Limits to know:**
- One payment per request: no streaming payments and no routing across chains.
- Amounts are public.
- You depend on a facilitator.
- HTS tokens need association before they can be received.

**Words you'll see:** PaymentRequirements, PaymentPayload, `payTo`, `feePayer`, `/verify`, `/settle`, "exact" scheme.

## Your Hedera tracks
- **x402 "AI Agents That Pay" ($6.5k):**
  - an x402-protected endpoint that settles on Hedera
  - an agent that finds the endpoint and completes a paid request **with no human approving**
  - a README with a transaction ID
  - a video of 5 minutes or less with a HashScan link
- **"No Solidity Allowed" ($2k):** JS or Python SDK only, using at least two native services (e.g. HTS + HCS).

---

# World

## In one line
**World ID** lets a person prove *"I'm a real, unique human"* online **without revealing who they are**.

## The problem it solves
Online you can't tell humans from bots or AI, and one person can create a thousand accounts (a "Sybil attack"). The usual fixes are either weak (CAPTCHAs, phone numbers) or invasive (full ID checks that store your data). World ID gives apps the "real and unique" answer without giving them your identity.

## How it works
- The person holds credentials in the World ID app. Each one has a different strength:
  - **Proof of Human:** from an Orb iris scan. The strongest uniqueness signal.
  - **Proof of Attributes:** from the NFC chip in a passport or ID, e.g. proving age.
  - **Proof of Presence:** a Selfie Check, the fastest and lowest-friction option.
- **Zero-knowledge proofs:** your app learns *"valid: yes"*, not the person's data.
- **A private ID per app:** the same person always gets the same identifier **in your app**, but different apps can't link them (unless they register in the same "sector"). This is how you recognise a returning human, or stop one person claiming twice.

## The two products in your tracks

### 1. IDKit: "check a person at a trust moment" (Best Use of IDKit, $2.5k)
- **What it is:** an SDK (JS, React, Swift) that asks the user for a World ID proof at a moment that matters, such as sign-up or a claim. You then verify the result on your server or onchain.
- **What World is judging:** choosing the **minimum credential the moment actually needs**, not the most credentials.
- **What the user sees:**
  - If they have the app: approve in under 10 seconds.
  - On desktop: scan a QR code.
  - If they don't have the app: install it first. On iOS there's an "invite code" mode, because installing the app loses the original request.

### 2. World ID Agent Pass: "the same human, fresh, right now" (Agent Pass, $5k)
- **Built on OpenID Connect (OIDC)**, the same standard behind "Sign in with Google". You get an **ID token** whose `sub` field is that human's private, stable ID in your app.
- **Human continuity:** link an agent, an account or a device to the human who authorised it.
- **Fresh authentication / step-up:** at an important moment, force a brand-new verification (`prompt=login` or `max_age=0`), then check the token's `auth_time` to confirm it belongs to *this* attempt.
- **Human in the loop:** pause an agent's workflow and resume it only after your backend validates a fresh World ID login. **World only confirms who the human is. It never sees or approves the action itself**; your app records the approval.
- **Headless agents:** a device-code flow for agents with no browser.
- **At the hackathon, proofs are mocked** with fake identities, so you don't need the sandbox app.

**Words you'll see:** OIDC, issuer, ID token, `sub` (pairwise), PKCE, `nonce`, `auth_time`, `max_age`, JWKS (the keys used to check token signatures), credential, sector, nullifier (IDKit's one-use-per-person marker).

## What World requires (both tracks)
- The **complete journey**: request, the user completes it, a validated result, then the protected action.
- A **denied, expired or cancelled path** where the protected action does *not* happen.
- **Validation on a secure backend.** Never trust a result the browser reports.
- An **integration debrief**: time to first success, friction, missing docs, and the one improvement with the biggest impact.

---

# How the two fit together (roles, not a project)
- **Hedera** answers *"how does software pay, one request at a time?"*
- **World** answers *"is there a real human behind this, right now?"*
- **The rule to respect:**
  - Hedera wants at least one paid request with **no human approving**.
  - World wants a protected action that **needs** a fresh human check.
  - Those must be **different actions**. Hedera's own extra-points list includes "human approval above a set amount".
- **Compatibility:** World needs no blockchain (results are validated on your backend), so your project stays on **one network**, Hedera.
