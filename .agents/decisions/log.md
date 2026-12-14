# Historical Decisions & Migrations

Scope: decisions about **the kit itself** (structure, tooling).
Hackathon and sponsor decisions (which sponsors, solo vs team, corrections) live in `research/decisions-and-methods.md`. Keep one home per fact, and don't copy them here.

## Migration Index
| date | change |
|---|---|
| 2026-12-02 | Added `.agents/` second brain, `scripts/second_brain_close.py`, `Makefile` target, `lefthook.yml`, `.claude/commands/second-brain-close.md` (merged to `main` 2026-12-02) |
| 2026-12-02 | Template made event-neutral ("Mumbai"/"36-hour" → fill-in blanks), README gains "How AI was used"; checklists retargeted to Agentic Markets |
| 2026-12-14 | Living Textbook practices: PLAN, EVAL, DESIGN, PARALLEL_AGENTS docs; `/research-plan`, `/spike`, `/eval-round`, `/log`, `/plain-english`; `ui-reviewer`; `checklists/DEMO_AND_FINALE.md` (see `research/living-textbook-process.md`) |
| 2026-12-14 | onchAIn practices: `judge` agent, `/judge-panel`, `/plan-review`, `/verify-live`; money items in PLAN; on-chain limits and "authors never approve their own work" in `template/CLAUDE.md`; "Verify it yourself" in the template README (see `research/onchain-process.md`) |

## Decisions
| date | decision | why | rejected |
|---|---|---|---|
| (from README, date not recorded) | Kit holds only blank templates + research, no project code | ETHGlobal From Scratch rule | Pre-building project code |
| 2026-12-02 | `.agents/decisions/log.md` covers kit tooling only; sponsor decisions stay in `research/decisions-and-methods.md` | Avoid a split brain (same fact in two files drifting apart) | Copying research decisions into `.agents/` |
| 2026-12-02 | Event specifics go in `checklists/` and `research/`; `template/` keeps only blanks | Kit rule: template stays generic, so the next event needs no rewrite | Hard-coding Agentic Markets into the template |
