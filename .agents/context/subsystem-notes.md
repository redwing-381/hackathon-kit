# Subsystem Notes & Load-Bearing Gotchas

## new-project.sh
- Refuses a target folder that exists and is non-empty, so it never overwrites. Pick a fresh path.
- Copies with `cp -R template/. target/`. The trailing `/.` is what brings hidden files (`.claude/`, `.gitignore`) along. Don't "simplify" it to `template/*`, which skips dotfiles.
- After copying the kit by AirDrop/USB the executable bit can be lost → run `bash new-project.sh <folder>`.

## Two CLAUDE.md files
- `CLAUDE.md` (root) = rules for working ON the kit (research, scraping etiquette).
- `template/CLAUDE.md` = blank memory for a NEW project. Edits meant for future projects go in the template one; don't mix them.

## template/.claude/agents
- Builder agents use `model: sonnet` for speed. Change the `model:` line per agent file to switch.
- `prize-checker` is read-only by design: it only accepts evidence that exists in the repo. Don't give it write tools.
- `judge` is read-only too, and `/judge-panel` and `/plan-review` always start a fresh one, so the agent that wrote a plan never reviews it. It reads prize wording from `docs/PRIZES.md`, because ethglobal.com blocks automated fetches.

## research/
- Hackathon/sponsor decisions live in `research/decisions-and-methods.md`, NOT in `.agents/decisions/log.md`. See [[decisions/log]].
