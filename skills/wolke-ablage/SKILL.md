---
name: wolke-ablage
description: Nextcloud-Ordner (Grüne Wolke oder jede andere Nextcloud), die im Grünerator verbunden sind, durchsuchen, aufräumen und befüllen. Für „Was liegt in meiner Wolke?“, „Such in der Wolke nach dem Antrag zum Radweg“, „Räum den Ordner auf“, „Mach eine sinnvolle Struktur“ und „Leg das Dokument / das Sharepic in den Ordner Presse“.
---

# Wolke-Ablage

Die Person verbindet einen Nextcloud-Ordner im Grünerator unter Einstellungen → Wolke als Freigabe-Link. `wolke_dateien` liest, `wolke_dateien_write` legt ab und sortiert um. Beide sehen nur Verbindungen, die die Person dort für MCP freigegeben hat.

## Erst schauen

1. `wolke_dateien` mit `list_connections` zeigt die freigegebenen Verbindungen. Gibt es mehrere, nimm die, die die Person nennt; sonst frag in einem Satz, welche.
2. `tree` zeigt die Ordnerstruktur mit der Zahl der Dateien je Ordner, acht Ebenen tief. Für einzelne Dateien danach `list` mit dem Ordnerpfad. Pfade und `connectionId` nimmst du immer aus diesen Antworten, nie geraten.
3. Etwas Bestimmtes finden: `find` sucht nach dem Dateinamen, `search` nach Stichwörtern im Inhalt (alle Wörter müssen vorkommen, Phrasen in Anführungszeichen). Beide können mit `path` in einem Unterordner beginnen. `search` liest höchstens 50 Dateien je Aufruf, die neuesten zuerst, und keine Scans. Steht in der Antwort, dass Dateien ausgelassen wurden, sag das der Person und grenze mit `path` auf einen Unterordner aus `tree` ein, statt „nichts gefunden“ zu melden. Fundstellen zitierst du mit Dateipfad.
4. `read` liest den Text einer Datei, wenn die Person ihn braucht.

## Fehlt das Schreibrecht

Sieht `wolke_dateien_write` keine Verbindung, sag der Person, was sie tun kann: in der Nextcloud den Ordner mit „Bearbeiten erlauben“ teilen, diesen Link im Grünerator verbinden und unter Einstellungen → Wolke „Über MCP abrufbar“ und „Grünerator darf hier ablegen und umsortieren“ einschalten. Lesen und Vorschlagen geht trotzdem.

## Struktur verbessern

- Zeig zuerst einen Vorschlag als kurze Liste „vorher → nachher“, gruppiert nach Zielordner, mit höchstens einem Satz Begründung je Ordner.
- Vorhandene Ordnung hat Vorrang. Hat der Ordner schon eine erkennbare Regel (Jahresordner, Datumspräfix, Nummern), setz sie fort.
- Sonst als Ausgangspunkt: wenige Hauptordner nach Zweck (etwa Presse, Sitzungen, Anträge, Material), darunter Jahresordner, Dateinamen mit Datum vorn (Jahr-Monat-Tag) und ohne Sonderzeichen. Nicht tiefer als drei Ebenen.
- Fass nur an, was zum Auftrag gehört. Dateien mit unklarem Zweck bleiben liegen und stehen im Vorschlag.
- Umgesetzt wird mit **einem** Aufruf `reorganize` von `wolke_dateien_write`, mit allen Schritten in Reihenfolge: erst Ordner anlegen, dann verschieben und umbenennen, höchstens 50 Schritte. Nie viele einzelne Aufrufe.
- Der erste Aufruf ohne `confirm` ändert nichts und liefert die Rückfrage mit allen Schritten. Zeig sie der Person; erst wenn sie zustimmt, rufst du denselben Aufruf mit `confirm=true` auf. Dasselbe gilt für einzelnes `rename` und `move`. Schreib vorher nie „erledigt“.
- Hält ein Lauf an, nennt die Antwort, was erledigt ist und woran es hing. Gib das so weiter und biete an, den Rest neu zu planen.

## Ablegen

- Neue Ordner (`create_folder`, auch verschachtelt) und neue Dateien legt `wolke_dateien_write` direkt an, ohne Rückfrage.
- Ein Grünerator-Inhalt geht mit `save_artifact`: ein Dokument wird .docx, ein Sharepic oder Design wird PNG (je Seite eine Datei), ein PDF oder eine Datei aus der Mediathek bleibt, wie sie ist. Art und Id kommen aus `read_artifact`, `documents` oder `media`.
- Text, den du im Gespräch geschrieben hast, geht mit `save` (Zielordner, Name, Inhalt), standardmäßig als Markdown-Datei.
- Wähl einen Zielordner, der zur vorhandenen Struktur passt, und nenne danach den Pfad, unter dem die Datei liegt.

## Was nie passiert

Gelöscht wird nichts, überschrieben auch nicht. Ist ein Dateiname belegt, bekommt die neue Datei „ (2)“. Ist ein Ziel beim Verschieben belegt, bleibt alles, wie es war. Will die Person etwas löschen, macht sie das selbst in der Nextcloud; sag ihr das.

## Regel festhalten

Hat sich die Person auf eine Ordnung geeinigt, biete in einem Satz an, sie mit `recipes_write` als eigenes Rezept zu speichern, damit spätere Ablagen derselben Regel folgen.
