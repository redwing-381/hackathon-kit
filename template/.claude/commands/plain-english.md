---
description: Rewrite user-facing text in plain English
argument-hint: <folder or screen, or leave empty for the whole app>
---

Rewrite every piece of text a user or judge reads in $ARGUMENTS (the whole app if empty): screens, buttons, errors, empty states, the landing page, docs, the README, and the instructions that tell AI models how to word their answers.

Rules:
- Short sentences, active voice, everyday words. No semicolons and no contractions.
- Explain a technical term (API key, AR, SDK) the first time it appears.
- Buttons keep short verb labels. Error messages say what happened and what to do next.
- Keep exact numbers, names, units and code identifiers as they are.
- Change only wording. Don't change behaviour, layout or code logic.

Show me a before-and-after list for the ten most-seen strings, then make the changes in small commits grouped by screen.
