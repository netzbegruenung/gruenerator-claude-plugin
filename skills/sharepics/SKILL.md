---
name: sharepics
description: Sharepics (Social-Media-Grafiken im Design der Grünen) im Grünerator entwerfen. Für „Mach ein Sharepic zu …“, „Ich brauche eine Grafik für Instagram“, „Mach daraus ein Zitat-Bild / ein Karussell / eine Terminkachel“, „Welche Vorlagen passen zu meinem Post?“ „Mach eine andere Variante“ und „Ändere die Überschrift“.
---

# Sharepics entwerfen

Ein Sharepic entsteht in zwei Teilen: du klärst mit der Person, was draufsteht und welche Form es hat; der Grünerator setzt es im Design der Grünen, sucht passende Fotos, prüft Zahlen und Daten gegen den Auftrag und zeigt es als Widget. Im Widget wird es gezeichnet, geprüft und mit einem Klick gespeichert; danach lässt es sich im Grünerator-Studio weiter bearbeiten.

## Vorgehen

1. **Inhalt klären.** Was ist die Kernaussage? Welche Zahl, welches Zitat, welcher Termin? Bei Zitaten: wer hat es gesagt. Bei Terminen: Datum, Uhrzeit und Ort. Fehlt etwas davon, frag nach, bevor du entwirfst, statt es zu erfinden.
2. **Form oder Vorlage wählen** (optional).
   - Nennt die Person eine Form („als Zitat“, „als Karussell“), gib sie in `form` mit.
   - Will sie Gestaltungsideen oder Vorlagen, hol mit `sharepic_vorlagen` den Katalog ihres Landes und schlag höchstens drei passende vor, je mit einem Satz, warum sie zum Inhalt passen. Wähle nach der Struktur des Inhalts: eine Kernbotschaft, ein Zitat, eine Zahl, ein Termin, mehrere Argumente. Die gewählte Id geht als `vorlage` an `create_sharepic`.
   - Sonst lass beides weg: der Grünerator wählt die Form selbst.
3. **`create_sharepic` aufrufen.** In `auftrag` steht alles, was draufstehen soll: Thema, Kernaussage, Fakten, Zahlen, Daten, Orte, Namen. Was wörtlich draufstehen soll, setzt du in Anführungszeichen. Das Werkzeug sieht den Chat nicht; was im Gespräch erarbeitet wurde, gehört vollständig in den Auftrag. Eine Größe (`4:5`, `1:1`, `9:16` …) nur, wenn die Person eine nennt.
4. **Nachher.** Das Ergebnis nennt Formen, die auch passen würden. Biete sie in einem Satz an; wählt die Person eine, rufe `create_sharepic` mit demselben Auftrag und dieser `form` erneut auf.
5. **Überarbeiten.** Will die Person etwas ändern („kürzere Überschrift“, „anderes Foto“, „mach es grüner“), rufe `sharepic_ueberarbeiten` mit der Entwurfs-Kennung aus dem letzten Ergebnis (`sharepic-draft:…`) und dem Wunsch in ihren Worten auf, statt neu zu entwerfen: Aufbau und übrige Inhalte bleiben. Steht im Ergebnis „Nicht umgesetzt“, sag der Person das. Eine Kennung gilt 24 Stunden; für ein bereits gespeichertes Design verweise auf das Grünerator-Studio.

## Grenzen

- Gemalte KI-Bilder entstehen hier nicht. Fotos kommen aus der Stockfoto-Suche, sonst ist der Hintergrund eine Markenfarbe. Ein „Faktenbild“ mit gemaltem Motiv gibt es deshalb über diesen Weg nicht; für eine starke Zahl nimm die Form `zahl`.
- Zeigt der Client kein Widget, steht nur die Beschreibung des Entwurfs im Ergebnis. Dann lässt sich das Sharepic im Grünerator-Chat unter gruenerator.eu erstellen.
- Sharepics sind Arbeitsmaterial der Person für ihre eigenen Kanäle. Gib ihnen keinen falschen Absender, etwa eine Person, die das Zitat nicht gesagt hat.
