---
name: belegt-recherchieren
description: Belegte Recherche in Programmen, Beschlüssen und Parlamentstexten von Bündnis 90/Die Grünen (Deutschland) und den Grünen (Österreich) sowie in den eigenen Grünerator-Notebooks. Für Fragen wie „Was sagen die Grünen zu …?“, „Steht im Wahlprogramm etwas zu …?“, „Was hat der Landesverband zu … beschlossen?“, „Was steht in meinem Notebook zu …?“, „Finde die Stelle, an der …“, für Argumentationshilfen, Faktenchecks zur Programmlage und Texte, die sich auf grüne Positionen oder hochgeladene Unterlagen stützen sollen.
---

# Belegt recherchieren

Der Grünerator liefert Passagen mit Fundstelle, keine fertigen Antworten. Die Antwort schreibst du selbst, aus den Treffern und mit Quellenangaben.

## Ablauf

1. **Land klären.** Deutschland (DE) oder Österreich (AT)? Steht es nicht im Gespräch, frag nach, statt zu raten.
2. **Ziele wählen.** `gruenerator_search` durchsucht in einem Aufruf bis zu fünf Ziele: Sammlungen über `collections`, eigene Notebooks über `notebookIds`. Ohne Angabe sucht es nur in `deutschland`.

   | Frage nach … | Ziel |
   |---|---|
   | Programmlage (Grundsatz-, Wahl-, Regierungsprogramm) | `deutschland`, in AT `oesterreich` |
   | Positionen und Texte der Partei im Netz | `gruene-de`, in AT `gruene-at` |
   | Bundestagsfraktion | `bundestagsfraktion` |
   | Reden und Drucksachen im Bundestag | `bundestag-dip` |
   | Abstimmungsverhalten, Nebentätigkeiten | `abgeordnetenwatch` |
   | Landespolitik | den Landesverband (`bayern`, `berlin`, `nordrhein-westfalen`, …), Landtage `landtag-nrw`, `landtag-berlin` |
   | Kommunalpolitik | `kommunalwiki` |
   | eigene Unterlagen (Satzung, Haushalt, Protokolle) | `notebookIds` aus `notebooks` mit `action="list"` |

   Die IDs eigener Notebooks stehen im `ref` der Liste, nie aus dem Namen raten. Passen mehrere Notebooks, frag zurück.
3. **Mehrfach suchen.** Zwei bis vier Varianten: erst den wichtigsten Begriff allein, dann eine Zusammensetzung, dann ein Synonym („Wärmepumpe“, „Heizungsgesetz“, „klimafreundlich heizen“). Ganze Sätze treffen schlechter als Begriffe. Für Namen, Paragraphen und wörtliche Zitate `searchMode: "text"`.
4. **Filter nur mit echten Werten.** Vor einer gefilterten Suche (Jahr, Dokumentart, Gremium) nennt `gruenerator_get_filters` die Werte, die es in der Sammlung wirklich gibt.
5. **Nachlesen statt raten.** Jeder Treffer trägt `notebookId` und `sourceId`. Reicht der Auszug nicht, liest `notebook_quellen` mit `action="read"`, derselben `notebookId` und `sourceId` den Zusammenhang, ab `abschnitt.von` = `charStart` oder auf der `seite` des Treffers. Mit `detail: "full"` kommt gleich die ganze Passage mit.
6. **Zitate prüfen.** Ein wörtliches Zitat vor der Ausgabe mit `notebook_quellen`, `action="cite"` und `zitat` gegen die Quelle prüfen.
7. **Schreiben und belegen.** Zu jeder Aussage die Quelle mit Titel, Seite und Link aus dem Treffer. Treffer mit gleichem `ref` sind eine Quelle; nummeriere deine Quellenliste selbst. Was die Treffer nicht hergeben, sagst du offen.

## Ergebnis lesen

- `score` gilt für die Passage, nicht für das ganze Dokument. `matched: true` heißt, der Suchbegriff steht wörtlich darin.
- `unavailable` nennt Ziele, die nicht durchsucht wurden. Das heißt „nicht nachgesehen“, nicht „steht nicht drin“ — sag es so.

## Fertige Antwort des Grünerators

`notebooks` mit `action="search"` und `answer: true` lässt den Grünerator selbst eine Antwort mit `[n]`-Markern schreiben. Das ist eine Zusammenfassung aus zweiter Hand. Nimm sie nur, wenn die Person genau die will, und gib dann Marker und Quellenliste unverändert weiter.

## Passende Werkzeuge daneben

- `gruenerator_examples_search` findet Beispieltexte (Pressemitteilungen, Social-Media-Posts) als Vorlage für Ton und Aufbau.
- `umfragen` liefert aktuelle Umfragewerte, `briefing_lesen` die Nachrichtenlage des Tages.

## Was diese Recherche nicht kann

Sie kennt nur, was in den Sammlungen und Notebooks des Grünerators steht. Für aktuelle Nachrichten oder Positionen anderer Parteien ist eine Websuche das richtige Mittel.
