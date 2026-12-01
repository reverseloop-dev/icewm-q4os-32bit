#!/usr/bin/env python3
"""Genera le icone XPM del tema Windows11 (21x38, due stati, leggere)."""
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "configs/icewm/themes/Windows11"
W, H = 21, 19
DARK = "#1A1A1A"
MUTED = "#7A7A7A"
RED = "#C42B1C"
HOVER = "#E5E5E5"
LIGHT = "#F3F3F3"
WHITE = "#FFFFFF"


def canvas(bg):
    return [[bg for _ in range(W)] for _ in range(H)]


def close(bg, fg):
    c = canvas(bg)
    for i in range(5, 15):
        for x, y in ((i, i - 1), (i, 20 - i)):
            if 0 <= y < H:
                c[y][x] = fg
                c[y][x + (1 if x + 1 < W else 0)] = fg
    return c


def minimize(bg, fg):
    c = canvas(bg)
    for x in range(6, 15):
        c[11][x] = fg
        c[12][x] = fg
    return c


def maximize(bg, fg):
    c = canvas(bg)
    for x in range(6, 15):
        c[5][x] = fg
        c[13][x] = fg
    for y in range(5, 14):
        c[y][6] = fg
        c[y][14] = fg
    return c


def restore(bg, fg):
    c = canvas(bg)
    for y in range(5, 12):
        c[y][8] = fg
        c[y][14] = fg
    for x in range(8, 15):
        c[5][x] = fg
        c[11][x] = fg
    for y in range(7, 14):
        c[y][5] = fg
        c[y][11] = fg
    for x in range(5, 12):
        c[7][x] = fg
        c[13][x] = fg
    return c


def dump(name, rows):
    colors = []
    for row in rows:
        for px in row:
            if px not in colors:
                colors.append(px)
    key = {color: chr(97 + i) + " " for i, color in enumerate(colors)}
    lines = [
        "/* XPM */",
        f"static char * {name.replace('.xpm', '').replace('-', '_')}_xpm[] = {{",
        f'"{W} {H * 2} {len(colors)} 2",',
    ]
    lines += [f'"{key[color]}c {color}",' for color in colors]
    for y, row in enumerate(rows):
        suffix = "," if y < len(rows) - 1 else ""
        lines.append(f'"{ "".join(key[px] for px in row) }"{suffix}')
    lines.append("};")
    (OUT / name).write_text("\n".join(lines) + "\n", encoding="utf-8")


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    specs = {
        "closeA.xpm": (close, LIGHT, LIGHT, DARK),
        "closeI.xpm": (close, LIGHT, LIGHT, MUTED),
        "closeO.xpm": (close, RED, RED, WHITE),
        "maximizeA.xpm": (maximize, LIGHT, LIGHT, DARK),
        "maximizeI.xpm": (maximize, LIGHT, LIGHT, MUTED),
        "maximizeO.xpm": (maximize, HOVER, HOVER, DARK),
        "minimizeA.xpm": (minimize, LIGHT, LIGHT, DARK),
        "minimizeI.xpm": (minimize, LIGHT, LIGHT, MUTED),
        "minimizeO.xpm": (minimize, HOVER, HOVER, DARK),
        "restoreA.xpm": (restore, LIGHT, LIGHT, DARK),
        "restoreI.xpm": (restore, LIGHT, LIGHT, MUTED),
        "restoreO.xpm": (restore, HOVER, HOVER, DARK),
    }
    for name, (fn, top_bg, bottom_bg, fg) in specs.items():
        rows = fn(top_bg, fg) + fn(bottom_bg, fg)
        dump(name, rows)
    print(f"generate-win11-theme: {len(specs)} XPM in {OUT}")


if __name__ == "__main__":
    main()
