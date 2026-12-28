# Skills für Claude Code

Eigene Skills für [Claude Code](https://claude.com/claude-code). Ein Skill ist ein Ordner mit einer Datei `SKILL.md`: eine Anleitung, die Claude lädt, sobald eine passende Aufgabe kommt.

## Enthaltene Skills

| Skill | Was er macht |
|---|---|
| [`rueckfragen`](rueckfragen/SKILL.md) | Bevor eine Web-App oder Funktion gebaut wird, stellt Claude Rückfragen – eine nach der anderen – und fasst am Ende einen abgestimmten Plan zusammen. |
| [`veroeffentlichen`](veroeffentlichen/SKILL.md) | Bringt eine fertige Version sicher auf GitHub: Versionsnummer, Änderungsliste, Suche nach privaten Daten, Pull Request, Tag und Kontrolle der Live-App. Nur nach ausdrücklichem Ja. |

## Installieren

Claude Code findet persönliche Skills im Ordner `~/.claude/skills/`. Dort gelten sie in allen Projekten.

In Git Bash, im Ordner dieses Projekts:

```bash
mkdir -p ~/.claude/skills
```

```bash
cp -r rueckfragen ~/.claude/skills/
```

```bash
cp -r veroeffentlichen ~/.claude/skills/
```

Danach Claude Code neu starten (oder eine neue Sitzung öffnen).

## Benutzen

`rueckfragen` startet von selbst, wenn du etwas Neues planst, zum Beispiel:

- „Ich will eine App für meine Setlisten bauen, frag mich aus.“
- „Lass uns die neue Export-Funktion erst durchdenken.“

`veroeffentlichen` startet, wenn du „Ja, veröffentlichen“ sagst. Mit „Version vorbereiten“ wird nur geprüft, nichts hochgeladen.

Du kannst beide auch direkt aufrufen: `/rueckfragen` und `/veroeffentlichen`

## Ändern

Nach einer Änderung an einer `SKILL.md` den Ordner erneut nach `~/.claude/skills/` kopieren, sonst arbeitet Claude weiter mit der alten Fassung.
