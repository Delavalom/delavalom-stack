# Numbers on the cards

Every number on a card, where it comes from, and how to count it again. Run the commands from the repo root.
If one changes, update `cards.html` and run `sh brand/render.sh`.

| Number | On the cards as | Source | Recount |
|---|---|---|---|
| 39 | skills (banner, portrait, "1 command" card) | folders in `.claude/skills/`; README: "The 39 skills" | `ls .claude/skills \| wc -l` |
| 16 | rules for good code | the `principle-*` skills (README: "Engineering principles") | `ls .claude/skills \| grep -c '^principle-'` |
| 9 | ways to check the work | rows of the README table "Verification & review" | `sed -n '/### Verification/,/### Writing/p' README.md \| grep -c '^\| \`'` |
| 3 | writing helps | rows of the README table "Writing" (`technical-writing`, `unslop`, `bro`) | `sed -n '/### Writing/,/### Frontend/p' README.md \| grep -c '^\| \`'` |
| 1 | command to install | README "Quick Start": `bash install.sh --full` copies the skills into `~/.claude/skills/` as real folders | read `install.sh` |

"Free to use" on the banner: the repo is MIT licensed (README, "License").

Example lines on the cards are plain-word versions of real skills: "fix the cause, not the sign" is
`principle-fix-root-causes`, "delete before you add" is `principle-subtract-before-you-add`, "show it works before it
says done" is `run-loop` and `principle-prove-it-works`, "plain words, no filler" is `unslop`.

Counted on 2026-12-06.
