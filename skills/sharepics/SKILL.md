---
name: sharepics
description: Sharepics (Social-Media-Grafiken im Design der Grünen) im Grünerator entwerfen. Für „Mach ein Sharepic zu …“, „Ich brauche eine Grafik für Instagram“, „Mach daraus ein Zitat-Bild / ein Karussell / eine Terminkachel“, „Welche Vorlagen passen zu meinem Post?“ „Gestalte eine Weihnachtskarte / einen Gutschein / eine Rezeptkarte“, „Mach eine andere Variante“ und „Ändere die Überschrift“.
---

# Sharepics entwerfen

Ein Sharepic entsteht in zwei Teilen: du klärst mit der Person, was draufsteht und wie es aussehen soll; der Grünerator gestaltet es im Design der Grünen, sucht passende Fotos und zeigt es als Widget. Du gibst also einen genauen Auftrag weiter, gezeichnet wird auf dem Server.

## Baukasten oder freie Gestaltung

- **Baukasten** (Standard, `gestaltung` weglassen): Zitat, Zahl, Termin, Kernbotschaft, mehrere Argumente, Karussell und alle Vorlagen. Das Ergebnis lässt sich im Widget speichern und danach im Grünerator-Studio weiter bearbeiten. Im Zweifel der Baukasten.
- **Frei** (`gestaltung` auf `frei`): wenn die Person ausdrücklich eine freie oder ungewöhnliche Gestaltung will oder etwas, wofür es keine Form gibt, etwa Weihnachtskarte, Gutschein, Eintrittskarte oder Rezeptkarte. Sag vorher, dass daraus ein fertiges Bild wird, das sich speichern, aber nicht im Studio bearbeiten lässt. `form` und `vorlage` gibt es dabei nicht. Für das Design der Grünen Jugend gibt es die freie Gestaltung nicht.

## Vorgehen

1. **Briefing klären, für beide Wege.** Du brauchst:
   - jeden Text, der draufstehen soll, im Wortlaut und in der Reihenfolge, bei mehreren Folien je Folie;
   - Namen mit Funktion;
   - bei Terminen Datum, Uhrzeit und Ort vollständig;
   - das Motiv (was zu sehen sein soll), die Stimmung und, wenn die Person eine nennt, die Größe.
   Fehlt ein Fakt, frag nach, statt ihn zu erfinden. Schlägst du Formulierungen vor, lass die Person sie bestätigen.
2. **Niemandem Worte in den Mund legen.** Ein Zitat oder eine Aussage steht nur dann unter einem Namen, wenn die Person sagt, dass es so gesagt wurde oder freigegeben ist. Ein von dir formulierter Satz ist kein Zitat.
3. **Gesichter nie grün.** Bitte nie um Grünfilter, Duotone oder Farbschleier auf Fotos mit Menschen, und gib einen solchen Wunsch nicht weiter; Gesichter behalten ihre Farben. Färben lassen sich nur Flächen und Fotos ohne Menschen.
4. **Baukasten: Form oder Vorlage wählen** (optional).
   - Nennt die Person eine Form („als Zitat“, „als Karussell“), gib sie in `form` mit.
   - Will sie Gestaltungsideen oder Vorlagen, hol mit `sharepic_vorlagen` den Katalog ihres Landes und schlag höchstens drei passende vor, je mit einem Satz, warum sie zum Inhalt passen. Wähle nach der Struktur des Inhalts. Die gewählte Id geht als `vorlage` an `create_sharepic`.
   - Sonst lass beides weg: der Grünerator wählt die Form selbst.
5. **`create_sharepic` aufrufen.** Das Werkzeug sieht den Chat nicht; was im Gespräch erarbeitet wurde, gehört vollständig hinein. Eine Größe (`groesse`) nur, wenn die Person eine nennt.
   - **Baukasten:** alles in `auftrag`: Thema, Kernaussage, Fakten, Zahlen, Daten, Orte, Namen, Motiv und Stimmung. Was wörtlich draufstehen soll, steht in Anführungszeichen.
   - **Frei:** in `auftrag`, was entstehen soll und für wen. In `vorgaben` gehört in `texte` jeder Text, der auf dem Bild steht, als Liste je Folie, ein Eintrag je Zeile oder Absatz; dazu nach Bedarf `motiv`, `stimmung` und `aufbau`. Was nicht in `texte` steht, erscheint nicht auf dem Bild, auch keine Überschrift wie „Zutaten“ und keine Absenderzeile. Fotos zeigen dabei nie Menschen.
6. **Nachher.** Das Ergebnis nennt, was auf dem Bild steht, und was offen blieb. Sag der Person Offenes weiter und nenn bei Fotos den Fotonachweis. Beim Baukasten nennt es auch passende Formen: biete sie in einem Satz an; wählt die Person eine, rufe `create_sharepic` mit demselben Auftrag und dieser `form` erneut auf.
7. **Überarbeiten.** Will die Person etwas ändern, rufe `sharepic_ueberarbeiten` mit der Entwurfs-Kennung aus dem letzten Ergebnis und dem Wunsch in ihren Worten auf, statt neu zu entwerfen: Aufbau und übrige Inhalte bleiben. Ändern sich bei einem freien Entwurf Texte, gib zusätzlich in `texte` die vollständige neue Liste mit, nicht nur die geänderten Zeilen. Nimm danach immer die Kennung aus dem neuesten Ergebnis. Eine Kennung gilt 24 Stunden.

## Grenzen

- Gemalte KI-Bilder entstehen hier nicht, auch nicht in der freien Gestaltung. Fotos kommen aus der Stockfoto-Suche, sonst ist der Hintergrund eine Markenfarbe. Ein „Faktenbild“ mit gemaltem Motiv gibt es deshalb über diesen Weg nicht; für eine starke Zahl nimm die Form `zahl`.
- Die freie Gestaltung dauert etwa eine bis zwei Minuten; sag das vorher.
- Zeigt der Client kein Widget, steht nur die Beschreibung des Entwurfs im Ergebnis. Dann lässt sich das Sharepic direkt im Grünerator-Chat erstellen.
- Sharepics sind Arbeitsmaterial der Person für ihre eigenen Kanäle. Gib ihnen keinen falschen Absender.
