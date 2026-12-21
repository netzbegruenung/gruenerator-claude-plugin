# Grünerator für Claude

Der [Grünerator](https://gruenerator.eu) ist die KI-Plattform für Bündnis 90/Die Grünen in Deutschland und die Grünen in Österreich. Dieses Plugin verbindet Claude mit dem Grünerator-Konto und bringt fünf Skills mit, die Claude zeigen, wie es die Werkzeuge gut einsetzt.

## Was es kann

- **Belegt recherchieren** (`belegt-recherchieren`): Wahl- und Grundsatzprogramme, Beschlüsse der Landesverbände, Parlamentstexte, das KommunalWiki und die eigenen Notebooks in einem Zug durchsuchen und mit Fundstellen antworten.
- **Notebooks befragen** (`notebook-befragen`): die Quellen eines Notebooks auflisten, gliedern und lesen, Zitate prüfen, Fundstellen zählen, Notebooks pflegen.
- **Inhalte erstellen** (`inhalte-erstellen`): Dokumente, Tabellen, Präsentationen und Aufgabenboards im Grünerator-Konto anlegen, vorhandene Dokumente ändern und Inhalte in Projekte legen.
- **Sharepics entwerfen** (`sharepics`): Inhalt, Form und Vorlage mit der Person klären, das Sharepic im Widget zeichnen lassen und andere Formen anbieten.
- **Wolke-Ablage** (`wolke-ablage`): verbundene Nextcloud-Ordner (Grüne Wolke oder jede andere Nextcloud) nach Namen und Stichwörtern durchsuchen, eine Ordnung vorschlagen und umsetzen, Dokumente und Sharepics dort ablegen.

## Einrichten

Nach der Installation den Connector **Grünerator** verbinden. Es öffnet sich die Grünerator-Anmeldung, danach bestätigst du auf einer Zustimmungsseite, worauf Claude zugreifen darf (Suche, eigene Inhalte lesen oder schreiben, Projekte, Medien). Du brauchst ein Grünerator-Konto. Die ausführliche Anleitung steht in der [Grünerator-Doku](https://doku.gruenerator.eu/docs/guides/verbinden/gruenerator-mit-ki-chat-verbinden).

## Was die Werkzeuge ändern können

Neben Anlegen und Bearbeiten eigener Inhalte kann der Server:

- **Löschen:** eigene Dokumente, Notebooks, Medien, Rezepte, Agents und wiederkehrende Aufgaben in den Papierkorb legen; eigene nuudel-Umfragen löschen.
- **Veröffentlichen und teilen:** die eigene Website auf grsites.de veröffentlichen oder offline nehmen; Dokumente, Notebooks und Agents mit einem Projekt teilen; in Projekten Beiträge und Kommentare schreiben; ein Projekt oder Notebook öffentlich stellen.
- **An andere Dienste senden:** auf der eigenen Antragsgrün-Seite einen Antrag einreichen und die Tagesordnung setzen oder eine Seite anlegen (Antragsgrün schickt die Zugangsdaten per E-Mail); nuudel-Umfragen anlegen (nuudel schickt die Links per E-Mail); wiederkehrende Aufgaben können ihr Ergebnis per E-Mail schicken.
- **In einen Nextcloud-Ordner schreiben:** in einem verbundenen Ordner Ordner anlegen, Dateien ablegen, umbenennen und verschieben. Das geht nur in Ordnern, die die Person mit „Bearbeiten erlauben“ geteilt und unter Einstellungen → Wolke ausdrücklich freigegeben hat. Gelöscht oder überschrieben wird dort nie etwas; Umbenennen und Verschieben fragen vorher zurück.
- **Zugang ändern:** mit einem Einladungstoken einem Projekt beitreten.

Jede dieser Aktionen ist ein eigenes Werkzeug (`…_write`, `…_delete`), und Löschen, Teilen, Veröffentlichen, Beiträge und Einreichen fragen vor der Ausführung zurück.

## Daten

Das Plugin selbst führt nichts aus und speichert nichts. Es enthält nur Skills (Text) und den Verweis auf den MCP-Server `https://mcp.gruenerator.eu`. Was Claude über diesen Server abfragt oder anlegt, geht an den Grünerator, der in der EU betrieben wird; dort gelten die [Datenschutzerklärung](https://gruenerator.eu/datenschutz) und die [Transparenzseite](https://gruenerator.eu/transparenz) mit allen eingesetzten KI-Anbietern. Erstellte Inhalte liegen im Grünerator-Konto der angemeldeten Person.

## Lizenz und Quelltext

AGPL-3.0, wie der Grünerator selbst. Dieses Repository enthält nur das Plugin. Den Quelltext des Servers findest du in [github.com/netzbegruenung/Gruenerator](https://github.com/netzbegruenung/Gruenerator) unter `apps/api/routes/mcp-server/`.

## ChatGPT und Codex

Dieselben Skills bilden auch das Plugin für das Plugin-Verzeichnis von OpenAI. Dessen Manifeste liegen auf dem Branch `openai`, weil das Claude-Verzeichnis Dateien außerhalb seiner erlaubten Liste auf `main` ablehnt. Wie das Paket für den Upload gebaut wird, steht im README dieses Branches.
