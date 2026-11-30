#!/usr/bin/env python3
"""
i18n - traduzione minima delle app GTK di labwc-q4os.

Italiano di default; inglese se la lingua del sistema inizia con "en".
Il catalogo e' un JSON {"Testo italiano": "English text"} cercato in:
  * scripts/i18n-en.json (accanto a questo file);
  * $XDG_DATA_HOME/labwc-q4os/i18n/en.json.
LABWC_Q4OS_LANG=it|en forza la lingua.
"""

from __future__ import annotations

import json
import os
from pathlib import Path

_CATALOG: dict[str, str] | None = None


def language() -> str:
    forced = os.environ.get("LABWC_Q4OS_LANG", "").strip().lower()
    if forced in ("it", "en"):
        return forced
    for key in ("LANGUAGE", "LC_ALL", "LANG"):
        value = os.environ.get(key, "").strip()
        if not value or value.split(".", 1)[0] in ("C", "POSIX"):
            continue
        return "en" if value.lower().startswith("en") else "it"
    return "it"


def _catalog_paths() -> list[Path]:
    data = Path(
        os.environ.get("XDG_DATA_HOME", Path.home() / ".local/share")
    )
    paths = [Path(__file__).resolve().parent / "i18n-en.json"]
    share = os.environ.get("LABWC_Q4OS_SHARE")
    if share:
        paths.append(Path(share) / "i18n/en.json")
    paths.append(data / "labwc-q4os/i18n/en.json")
    return paths


def catalog() -> dict[str, str]:
    global _CATALOG
    if _CATALOG is not None:
        return _CATALOG
    _CATALOG = {}
    for path in _catalog_paths():
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            continue
        if isinstance(data, dict):
            _CATALOG = {
                str(k): str(v)
                for k, v in data.items()
                if isinstance(k, str) and isinstance(v, str)
            }
            break
    return _CATALOG


def tr(text: str) -> str:
    if not text or language() != "en":
        return text
    return catalog().get(text, text)


def _lookup(text) -> str | None:
    if not isinstance(text, str) or not text:
        return None
    value = catalog().get(text)
    return value if value and value != text else None


def _call(widget, name: str, *args):
    method = getattr(widget, name, None)
    if not callable(method):
        return None
    try:
        return method(*args)
    except Exception:
        return None


def _translate_combo(widget) -> None:
    # ComboBoxText: colonna 0 = testo visibile, colonna 1 = id. Si cambia solo
    # il testo nel modello: id e voce attiva restano invariati e non parte
    # alcun segnale "changed".
    model = _call(widget, "get_model")
    if model is None:
        return
    try:
        rows = list(model)
    except Exception:
        return
    for row in rows:
        try:
            value = _lookup(row[0])
            if value is not None:
                row[0] = value
        except Exception:
            continue


def _translate_one(widget, Gtk) -> None:
    if hasattr(widget, "get_title") and hasattr(widget, "set_title"):
        value = _lookup(_call(widget, "get_title"))
        if value is not None:
            _call(widget, "set_title", value)

    value = _lookup(_call(widget, "get_tooltip_text"))
    if value is not None:
        _call(widget, "set_tooltip_text", value)

    if Gtk is not None:
        if isinstance(widget, Gtk.ComboBoxText):
            _translate_combo(widget)
            return
        is_label = isinstance(widget, Gtk.Label)
        is_button = isinstance(widget, (Gtk.Button, Gtk.MenuItem))
    else:
        name = type(widget).__name__
        is_label = name == "Label"
        is_button = name in ("Button", "CheckButton", "RadioButton",
                             "ToggleButton", "MenuItem")
    if is_label or is_button:
        value = _lookup(_call(widget, "get_label"))
        if value is not None:
            _call(widget, "set_label", value)


def _children(widget) -> list:
    result = []
    seen = set()
    for name in ("get_children", "get_submenu"):
        found = _call(widget, name)
        if found is None:
            continue
        if not isinstance(found, (list, tuple)):
            found = [found]
        for child in found:
            if child is not None and id(child) not in seen:
                seen.add(id(child))
                result.append(child)
    return result


def translate_widget_tree(widget) -> None:
    """Traduce in place i testi di un albero di widget GTK3 (solo se en)."""
    if widget is None or language() != "en" or not catalog():
        return
    try:
        from gi.repository import Gtk
    except Exception:
        Gtk = None
    stack = [widget]
    while stack:
        current = stack.pop()
        try:
            _translate_one(current, Gtk)
        except Exception:
            pass
        try:
            stack.extend(reversed(_children(current)))
        except Exception:
            pass
