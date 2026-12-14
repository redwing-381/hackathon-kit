# <Project name>: Design language

Claude and every builder agent read this before touching UI. It is a prompt as much as a spec: it says what the product should feel like and which rules code must follow. Decide it in the first hours, because restyling a finished app costs more than styling it once.

All tokens live in one file (`<path to the tokens file>`). Components use only those tokens. No one-off colours, sizes or timings.

## 1. North star

<!-- One sentence on what the user should feel, and the one screen that must look best (usually the moment the demo video opens on). -->

## 2. Personality

<!-- Three to five adjectives, and what each means in practice. Also say what it is NOT (for example: not a generic dashboard, not glossy). -->

## 3. Tokens

| Token | Value | Use |
|---|---|---|
| `--bg` | | page background |
| `--ink` | | body text |
| `--accent` | | the one accent colour: primary actions only |
| `--ok` / `--warn` / `--err` | | status |
| Font, display | | headings |
| Font, body | | text (check it covers every language you show) |
| Spacing | 4 or 8 px base | |
| Radius | | |
| Shadow | | |
| Motion | fast ___ ms, normal ___ ms, easing ___ | |

## 4. Components

<!-- Buttons, cards, inputs, sheets or dialogs: default, hover, active, disabled and focus for each. Give components names that say what they are for (ScanButton, ResultCard), never Box2 or NewModal. -->

## 5. States every screen needs

| State | What the user sees | Copy |
|---|---|---|
| Loading (under 0.6 s) | nothing, so fast loads don't flash | |
| Loading (longer) | what the system is doing, in plain words | |
| Empty | what to do first | |
| Error | what happened and one action to recover | |
| Offline | one readable sentence | |
| AI result checked / not checked | | |

## 6. Copy rules

- Plain English: short sentences, active voice, everyday words. Explain a technical term the first time it appears.
- Buttons are short verbs. Error messages say what to do next.
- <Words to avoid; voice of the product.>

## 7. Accessibility

- Respect reduced motion (the OS setting and an in-app switch). Contrast meets WCAG AA. Every control works by keyboard and has a visible focus ring. Touch targets are at least 44 px.
- Captions on by default for any speech.

## 8. Rules for coding agents

1. Look at the existing components first and reuse them. No new component library without a strong reason.
2. Use tokens only. No hard-coded colours, spacing or timings.
3. Keep logic, AI-output parsing and rendering apart. Validate AI output against a typed schema before rendering it, and never run code a model wrote.
4. Design the loading, empty and error states with the main state, not after.
5. Mobile first. Check every visual change with screenshots at 390 × 844 and 1280 × 800.
6. Don't redesign a working flow for novelty. Polish beats more UI.
