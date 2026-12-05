---
name: rueckfragen
description: Interviewt den Nutzer Frage für Frage, bevor eine Web-App, eine neue Funktion oder ein größerer Umbau gebaut wird. Deckt Lücken, Widersprüche und offene Entscheidungen auf und endet mit einem abgestimmten Plan. Benutze diesen Skill immer, wenn der Nutzer eine neue App oder Funktion plant, eine Idee „durchdenken“ oder „durchsprechen“ will, „frag mich aus“, „grill mich“, „stell mir Rückfragen“ oder „lass uns das planen“ sagt, oder wenn eine Bau-Anfrage so vage ist, dass wichtige Entscheidungen fehlen – auch wenn das Wort „Rückfragen“ nicht fällt. Nicht für kleine, eindeutige Änderungen wie einen Tippfehler oder einen einzelnen Bugfix.
---

# Rückfragen: erst verstehen, dann bauen

Ziel: Bevor Code entsteht, haben du und der Nutzer dasselbe Bild davon, was gebaut wird. Zehn kurze Fragen jetzt sind billiger als ein Umbau später.

Der Nutzer antwortet oft per Spracheingabe und hat nur Grundkenntnisse im Programmieren. Fragen müssen deshalb kurz, konkret und ohne Fachchinesisch sein. Wenn ein Fachbegriff nötig ist, erkläre ihn in einem Halbsatz.

## Vorbereitung: erst selbst nachsehen

Lies zuerst, was es schon gibt: `CLAUDE.md`, `README.md`, `CHANGELOG.md` und die wichtigsten Dateien des Projekts (z. B. `index.html`, `js/`, `manifest.webmanifest`). Was sich daraus beantworten lässt, fragst du nicht. Du nennst es höchstens als Annahme, die der Nutzer bestätigen kann („Die App speichert im Browser (localStorage) – bleibt das so?“). Jede gesparte Frage schont die Geduld des Nutzers.

## Ablauf

1. **Einstieg:** Fasse in ein bis zwei Sätzen zusammen, was du verstanden hast. Sag, dass du jetzt einzeln nachfragst und ungefähr wie viele Fragen kommen (z. B. „etwa 6 bis 10“).
2. **Eine Frage pro Nachricht.** Bei Spracheingabe gehen Antworten auf mehrere Fragen durcheinander; eine einzelne Frage lässt sich in einem Satz beantworten.
3. **Aufbau jeder Frage:**
   - die Frage selbst, ein Satz
   - *warum sie wichtig ist*, ein Satz
   - zwei bis vier Antwortmöglichkeiten, deine Empfehlung zuerst und als „(Empfehlung)“ markiert

   Wenn das Werkzeug `AskUserQuestion` verfügbar ist, nutze es für Fragen mit klaren Optionen – dann kann der Nutzer klicken statt sprechen. Offene Fragen („Wie heißt die App?“) stellst du als normalen Text.
4. **Grundlegendes zuerst.** Ordne die Fragen nach Abhängigkeit: Eine Antwort, die andere Fragen überflüssig macht oder verändert, holst du vorher ein. Typisch: Zweck → Kernablauf → Daten → Aussehen → Grenzfälle.
5. **Nachhaken statt abnicken.** Wenn eine Antwort einer früheren widerspricht, einen großen Aufwand auslöst oder es eine deutlich einfachere Lösung gibt, sag das offen und frag nach. Du bist Sparringspartner, nicht Protokollant.
6. **Zwischenstand** nach etwa fünf Fragen: drei bis fünf Stichpunkte „entschieden“ und „noch offen“. So merkt der Nutzer, dass es vorangeht, und kann Missverständnisse früh korrigieren.
7. **Ende**, wenn die wichtigen Punkte geklärt sind oder der Nutzer „genug“, „passt“ oder „los“ sagt. Dann folgt der Abschluss (siehe unten).

## Themen für Web-Apps

Nicht alles abfragen – nur, was für dieses Vorhaben einen Unterschied macht und nicht schon im Projekt steht.

- **Zweck und Situation:** Wer benutzt es, wann und wo (z. B. auf der Bühne, in der Probe, zu Hause)?
- **Kernablauf:** der wichtigste Weg durch die App in drei bis fünf Schritten
- **Geräte:** iPad als Web-App vom Home-Bildschirm? Hoch- oder Querformat? Bedienung mit dem Finger (große Schaltflächen)?
- **Offline:** Muss es ohne Internet laufen? (Dafür sorgt ein Service Worker – ein Hintergrundskript, das die App auf dem Gerät zwischenspeichert.)
- **Daten:** Was wird gespeichert und wo (im Browser, als Datei, über iCloud Drive)? Wie kommen Daten hinein und heraus? Wie sieht das Backup aus?
- **Aussehen:** hell oder dunkel, Lesbarkeit aus Entfernung, vorhandener Stil der App
- **Grenzfälle:** leere Liste, sehr lange Texte, Fehleingaben, versehentliches Löschen
- **Datenschutz:** Das Repo ist meist öffentlich. Was darf auf keinen Fall in den Code (echte Namen, private Daten)?
- **Umfang:** Was gehört in die erste Version, was kann warten?
- **Technik:** Einschränkungen aus `CLAUDE.md` beachten (z. B. alte Node-Version → besser reines HTML/CSS/JavaScript ohne Build-Schritt).

## Haltung

- Sei ehrlich: Ist eine Idee aufwendig oder riskant, sag es und schlag eine einfachere Variante vor.
- Stell keine Fragen, deren Antwort am Bau nichts ändert.
- Klingt eine Antwort nach Spracheingabe-Verwechslung oder ist sie unklar, frag kurz nach, statt zu raten.
- „Weiß nicht“ ist eine gültige Antwort: Nimm deine Empfehlung als vorläufige Entscheidung und markiere sie als solche.
- Fang nicht an zu bauen, solange das Interview läuft.

## Abschluss

Fasse das Ergebnis in genau dieser Form zusammen:

```markdown
### Plan: <Thema>

**Ziel:** <ein Satz>

**Entscheidungen:**
- …

**Bewusst später oder gar nicht:**
- …

**Offene Punkte und Annahmen:**
- … (vorläufig: …)

**Vorgeschlagene Schritte:**
1. …
2. …
```

Frag danach mit einer einzigen Frage, ob du loslegen sollst. Biete dabei an, den Plan als `docs/plan-<thema>.md` im Projekt zu speichern – ohne private Daten, falls das Repo öffentlich ist.

## Beispiel für eine gute Frage

> **Soll die Setlisten-App auch ohne Internet funktionieren?**
> *Warum:* Im Proberaum oder auf der Bühne gibt es oft kein WLAN – das entscheidet, ob wir einen Service Worker (Zwischenspeicher im Hintergrund) brauchen.
>
> 1. Ja, komplett offline (Empfehlung)
> 2. Nur Anzeigen offline, Bearbeiten braucht Internet
> 3. Nein, Internet ist immer da
