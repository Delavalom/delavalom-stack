# Brand

Cards for the README and for social posts, in the Labs style (near-black, one pastel tint per card, Archivo,
liquid "lava" at the edges).

- `cards.html`: every card. Open it in Chrome to see them all.
- `render.sh`: `sh brand/render.sh` renders each card to a 2x PNG in `brand/out/` (not committed) and writes
  `brand/banner.png` at 1280×640, the size the README and GitHub's social preview use.
- `labs.css`, `lava.js`: the Labs style tokens and the lava renderer, vendored.
- `NUMBERS.md`: where every number on a card comes from.

| Card | Size | Tint | Lava |
|---|---|---|---|
| `banner` | 1280×640 | lavender | drops |
| `s-rules` (16 rules) | 900×260 | lavender | ribbon |
| `s-checks` (9 ways to check) | 900×260 | salmon | marble |
| `s-one` (1 command) | 900×260 | lime | peek |
| `portrait` | 1080×1350 | lavender | marble |
