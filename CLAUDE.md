# CLAUDE.md – Skills-Sammlung

Eigene Skills für Claude Code. Jeder Skill liegt in einem eigenen Ordner mit einer `SKILL.md`.

## Aufbau

- `<skill-name>/SKILL.md` – Kopfteil (YAML) mit `name` und `description`, darunter die Anleitung.
- Ordnernamen: klein, mit Bindestrich, ohne Umlaute (z. B. `rueckfragen`).
- Zusätzliche Dateien nur bei Bedarf: `references/` (Nachschlagetexte), `scripts/` (Hilfsskripte), `evals/` (Testfälle).

## Regeln

- Skills auf **Deutsch** schreiben, kurz und verständlich; Gründe erklären statt Großbuchstaben-Befehle.
- Die `description` entscheidet, wann der Skill startet: Was er tut **und** typische Formulierungen des Nutzers nennen; höchstens 1024 Zeichen.
- `SKILL.md` möglichst unter 500 Zeilen halten.
- **Keine privaten Daten** in Skills, README oder Changelog (keine Namen, Mail-Adressen, lokalen Pfade). Das Repo kann öffentlich werden.
- Neue Version: Nummer hochzählen, `CHANGELOG.md` ergänzen (deutsch, für Nutzer verständlich), Git-Tag `vX.Y.Z`. Commit, Tag und Push nur auf Ansage.
- Nach einer Änderung daran erinnern, den Skill-Ordner erneut nach `~/.claude/skills/` zu kopieren.
