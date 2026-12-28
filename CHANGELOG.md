# Änderungen

## 0.2.0 – 28.12.2026
- **Neuer Skill „veroeffentlichen“**: Bringt eine fertige Version Schritt für Schritt auf GitHub – aber nur, wenn du ausdrücklich Ja sagst.
  - Ein kleines Prüfskript kontrolliert vorher Versionsnummer, Änderungsliste, Absender-Adresse und ob private Daten in den Änderungen stehen.
  - Danach folgen Commit, Pull Request, Übernehmen und der Versions-Tag, in der richtigen Reihenfolge.
  - Zum Schluss wird nachgesehen, ob die Live-App wirklich die neue Version zeigt.
  - Mit „Version vorbereiten“ wird nur geprüft, nichts hochgeladen.

## 0.1.0 – 05.12.2026
- **Neuer Skill „rueckfragen“**: Bevor Claude eine Web-App oder eine neue Funktion baut, stellt es Rückfragen – immer nur eine pro Nachricht, mit Begründung und Antwortvorschlägen.
  - Claude schaut zuerst selbst ins Projekt und fragt nur, was sich dort nicht klären lässt.
  - Nach etwa fünf Fragen gibt es einen kurzen Zwischenstand.
  - Am Ende steht ein Plan mit Entscheidungen, offenen Punkten und den nächsten Schritten. Gebaut wird erst nach deinem Ja.
