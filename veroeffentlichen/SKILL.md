---
name: veroeffentlichen
description: Veröffentlicht eine neue Version eines Projekts auf GitHub – Versionsnummer und Änderungsliste prüfen, Änderungen auf private Daten durchsehen, Commit, Pull Request, Übernehmen in main, Versions-Tag und Kontrolle der Live-App. Benutze diesen Skill, wenn der Nutzer „veröffentlichen“, „Ja, veröffentlichen“, „stell das online“, „bring die Version raus“, „lad das hoch“, „neue Version machen“ oder „release“ sagt. Auch für „Version vorbereiten“: dann nur bis zur Prüfung, ohne Commit. Nicht benutzen, wenn der Nutzer nur etwas bauen, ändern oder testen lassen will, und nie von selbst veröffentlichen.
---

# Veröffentlichen: neue Version sicher online bringen

Ziel: Eine fertige Änderung kommt vollständig, ohne private Daten und mit Versions-Tag in den Hauptzweig – und die Live-App zeigt sie nachweislich an.

Die `CLAUDE.md` des Projekts geht vor, falls sie etwas anderes sagt als diese Anleitung.

## Wann ist es erlaubt?

Commit, Push, Pull Request, Übernehmen und Tag brauchen ein klares Ja des Nutzers für **diese** Version. „Ja, veröffentlichen“ gilt für den ganzen Ablauf unten, nicht für spätere Versionen. „Ja, beheben“, „Ja, bauen“ oder „vorbereiten“ ist keine Freigabe: dann nur Teil A machen und mit der Frage enden, ob veröffentlicht werden soll.

Kommen nach dem Ja noch Änderungen dazu, die der Nutzer nicht kennt, vorher kurz sagen, was dazugekommen ist, und neu fragen.

## Teil A: Vorbereiten

1. **Stand ansehen:** `git fetch`, `git status -sb`, `git diff`. Gehört jede geänderte Datei zu dieser Version? Fremde oder unerklärliche Änderungen nicht mitnehmen und nicht verwerfen, sondern nachfragen. Ist `origin/main` inzwischen weiter (zum Beispiel durch eine andere Sitzung), das vor dem Weitermachen berücksichtigen.
2. **Versionsnummer** `X.Y.Z`: Fehlerbehebung → Z hochzählen, neue Funktion → Y. An allen Stellen, die es im Projekt gibt: `APP_VERSION` in `js/app.js` und `CACHE` in `sw.js` (Service Worker = Zwischenspeicher für den Offline-Betrieb; bleibt sein Name gleich, bekommen die Geräte die neue Version nie). Projekte ohne diese Dateien haben die Nummer nur in der Änderungsliste und im Tag.
3. **Neue Dateien**, die die App braucht, in die Dateiliste des Service Workers eintragen. Entwicklungs-Werkzeuge und Doku gehören nicht hinein.
4. **`CHANGELOG.md`** oben ergänzen, Format genau `## X.Y.Z – TT.MM.JJJJ`. Auf Deutsch und aus Sicht der Nutzer: was ist jetzt anders, nicht welche Funktion im Code. Manche Apps zeigen diesen Text selbst an.
5. **`CLAUDE.md`** und `README.md` nachziehen, wenn sich etwas geändert hat, das dort steht.
6. **Getestet?** Es zählt nur, was nach der letzten Code-Änderung geprüft wurde. Fehlt das, jetzt nachholen. Fehlgeschlagene Tests offen nennen und nicht veröffentlichen.
7. **Prüfskript** im Projektordner laufen lassen (`<Skill-Ordner>` ist der Ordner dieser Datei; das Skript liest nur):

   ```bash
   bash "<Skill-Ordner>/scripts/pruefen.sh" X.Y.Z
   ```

   `FEHLER` muss behoben sein, `ANSEHEN` selbst beurteilen.
8. **Private Daten:** Das Skript findet Mail-Adressen, lokale Pfade und Zugangsschlüssel, aber keine Personennamen. Deshalb zusätzlich `CLAUDE.local.md` lesen und den Diff samt neuer Dateien darauf durchsehen. Dasselbe gilt für Commit-Nachricht und Pull-Request-Text: Was einmal in einem öffentlichen Repo stand, lässt sich nicht sicher zurückholen.

## Teil B: Veröffentlichen (nur mit Ja)

Der Hauptzweig `main` ist meist geschützt, deshalb immer über einen eigenen Branch (Zweig) und einen Pull Request (Antrag, die Änderungen zu übernehmen). Schritt für Schritt, und nach jedem Schritt das Ergebnis ansehen:

```bash
git switch -c version-X.Y.Z
git add <Dateien einzeln nennen>
git diff --cached --stat
git commit -m "Version X.Y.Z: Kurze Beschreibung"
git push -u origin version-X.Y.Z
gh pr create --fill
gh pr merge --rebase --delete-branch
git switch main
git pull
git tag vX.Y.Z
git push origin vX.Y.Z
```

- Den Branch nur anlegen, wenn es ihn noch nicht gibt.
- Dateien einzeln hinzufügen statt `git add .`, damit nichts Privates mitrutscht.
- In der Commit-Nachricht Umlaute umschreiben (ae, oe, ue); das vermeidet Zeichensalat in der Windows-Konsole.
- **Der Tag kommt zuletzt**, nach dem Übernehmen und auf den Commit in `main`: Beim Übernehmen mit `--rebase` ändert sich die Commit-Kennung, ein früher gesetzter Tag zeigt ins Leere. Vor dem Taggen prüfen, dass `git log -1` den Versions-Commit zeigt.
- Lehnt GitHub etwas ab, die Ursache klären. Den Schutz nicht umgehen oder abschalten, kein `--force`, kein `--admin`, keine Tags verschieben.
- Erledigte GitHub-Issues schließen, wenn sie zu dieser Version gehören und der Nutzer sie freigegeben hat.

## Teil C: Nachsehen, ob es live ist

GitHub Pages braucht etwa ein bis zwei Minuten. Die Adresse liefert `gh api "repos/{owner}/{repo}/pages" --jq .html_url`; antwortet das mit 404, gibt es keine Live-App, und dieser Teil entfällt. Sonst die Versionsnummer in der ausgelieferten `js/app.js` (und `sw.js`) prüfen:

```bash
for i in $(seq 10); do curl -s "<Adresse>js/app.js?$RANDOM" | grep -q "APP_VERSION = 'X.Y.Z'" && echo live && break; sleep 15; done
```

Ist sie nach etwa drei Minuten noch nicht da, mit `gh run list --limit 3` nachsehen und das ehrlich melden. „Veröffentlicht“ heißt es erst, wenn die Live-App die neue Nummer zeigt.

Stellt sich danach ein Fehler heraus: nichts zurückdrehen oder überschreiben, sondern dem Nutzer Bescheid geben und eine neue Version mit der Korrektur vorschlagen.

## Abschluss

Kurz auf Deutsch melden:
- Version, was sich für die Nutzer ändert, Link zur Live-App
- wie die neue Version auf das Gerät kommt (bei Web-Apps: App schließen und noch einmal öffnen)
- was noch von Hand zu prüfen ist
- eine Erinnerung an die Sicherung, wenn sich etwas an gespeicherten Daten geändert hat

Führt der Nutzer die Befehle lieber selbst aus, sie einzeln nennen, einen pro Zeile, jeweils mit einem Halbsatz Erklärung, und auf die Leerzeichen hinweisen.
