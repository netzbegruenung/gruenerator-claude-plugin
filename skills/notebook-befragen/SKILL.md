---
name: notebook-befragen
description: Mit den Quellen eines Grünerator-Notebooks arbeiten, ohne zu suchen. Für „Welche Dokumente liegen in meinem Notebook?“, „Gliedere / lies mir Abschnitt X vor“, „Wie oft kommt … vor?“, „Stimmt dieses Zitat?“, „Ordne die Quellen nach Datum“ und zum Anlegen und Pflegen von Notebooks. Inhaltliche Fragen an ein Notebook beantwortet der Skill belegt-recherchieren.
---

# Mit Notebook-Quellen arbeiten

Ein Notebook ist eine Wissenssammlung im Grünerator: hochgeladene Dateien, Webseiten, Notizen und Wolke-Ordner. Neben den eigenen gibt es Notebooks, die der Grünerator pflegt (zum Beispiel das Grundsatzprogramm), und öffentlich geteilte anderer Personen.

**Inhaltliche Fragen** („Was steht zu …?“) laufen über `gruenerator_search` mit `notebookIds`, wie im Skill belegt-recherchieren beschrieben.

## Quellen lesen

1. `notebooks` mit `action="list"`. Die id steht im `ref`, nie aus dem Namen raten.
2. Überblick ohne KI: `notebooks` mit `action="overview"` und der id (Umfang, Zeitraum, Gremien, Tags, Priorität, neueste Quellen).
3. `notebook_quellen` mit `action="list"` zeigt die Quellen, sortier- und filterbar (Datum, Typ, Gremium, Titel, Tag).
4. `action="outline"` gliedert eine Quelle, `action="read"` liest sie: eine `seite`, eine `section` aus der Gliederung oder ab `abschnitt.von`.
5. `action="cite"` mit `zitat` prüft ein wörtliches Zitat und nennt die Fundstelle; mit `claim` sucht es Sätze, die eine Behauptung belegen könnten.

## Zählen und ordnen

`grep` zählt wörtliche Vorkommen einer Formulierung, `stats` den Umfang, `rank` ordnet Quellen. Steht im Ergebnis `exhaustive=false`, wurden nicht alle Quellen gelesen: die Zahlen sind dann Untergrenzen, und so sagst du es auch.

## Notebooks verwalten

Anlegen, umbenennen, Quellen hinzufügen oder entfernen läuft über `notebooks_write` und `notebook_quellen_write`, Löschen über `notebooks_delete`. Das tust du nur, wenn die Person es ausdrücklich will.
