# Changelog

## 1.3.4 – Wildtierausbildung des Jägers

- Behoben: Jäger konnten ihr Tier nicht ausbilden („SpellRankUp wurde geblockt“ bei „Ausbilden“)
- Wildtierausbildung: Ränge, die dein Tier schon kann, werden ausgeblendet, die übrigen gruppiert

## 1.3.3 – Berufsrang beim Lehrer

- Behoben: Der Berufsrang (z. B. Alchimiegeselle) oben beim Berufslehrer fehlte, wenn bereits Gelerntes ausgeblendet war

## 1.3.2 – Lehrerliste nach dem Lernen

- Behoben: Nach dem Lernen eines Rangs beim Lehrer konnten Zeilen „Unbekannt“ zeigen, bis das Fenster neu geöffnet wurde; Berufslehrer bleiben unverändert

## 1.3.1 – Vergleichssymbol bei Heiligschaden

- Behoben: Zauber mit Heiligschaden wie Weihe zeigten im Vergleich das Heilungssymbol statt des Schadenssymbols

## 1.3.0 – Leisten, Makros und Vergleiche

- Neu: Fenster „Leisten prüfen“ (Zahnrad auf der Buchseite oder `/spellrankup check`) listet alte Ränge auf deinen Leisten – Linksklick ersetzt, Rechtsklick behält einen Rang, „Alle ersetzen“ (`/spellrankup fix`)
- Neu: Umschalt + Mausrad auf einem Aktionsknopf wechselt zwischen deinen Rängen – auch auf Makro-Knöpfen – mit kleiner Pfeil-Animation
- Neu: auf Wunsch ersetzen neue Ränge auch ältere Ränge in deinen Makros (standardmäßig aus, `/spellrankup undo` stellt sie wieder her)
- Neu: jetzt lernbare Ränge zeigen einen Vorher-nachher-Vergleich mit Symbolen für Schaden, Heilung, Schild und Kosten
- Neu: Zauber-Tooltips zeigen den nächsten Rang mit Stufe und Preis, auch auf Aktions- und Makro-Knöpfen
- Neu: dein Gold auf der Buchseite – Preise, die du dir nicht leisten kannst, sind rot; das Zahnrad öffnet die Einstellungen
- Behoben: ein neuer Rang wird auch dann ersetzt, wenn das Spiel seinen Rang-Text erst kurz danach meldet

## 1.2.1 – Zauberbuch merkt sich die Seite

- Behoben: War die Seite „Ränge beim Lehrer“ zuletzt offen, öffnet sich das Zauberbuch jetzt wieder damit, wie bei Blizzards Tabs

## 1.2.0 – Ränge beim Lehrer

- Neuer Tab im Zauberbuch mit eigener Seite: alle Ränge nach Stufe mit Preisen, Zeitleiste mit deinem XP-Fortschritt sowie gelernte und nicht gewünschte Zauber
- Die Stufen aller neun Klassen und fast alle Preise sind dabei – du musst vorher nicht zum Lehrer
- Auch mit Tierfähigkeiten des Jägers und Grimoires des Hexenmeisters
- „Nicht lernen“ pro Char per Rechtsklick; beim Lehrer stehen diese Zauber im Tab „Ausgeblendet“ und werden nicht aus Versehen gelernt
- Lehrer und Tierausbilder zeigen nur den niedrigsten nicht gelernten Rang, höhere lassen sich aufklappen
- Level-Up-Pfeil an Zaubern im Zauberbuch, Hinweis-Symbol am Zauberbuch-Knopf und Chatmeldung beim Stufenaufstieg
- Gelernte Zauber lassen sich von der neuen Seite auf die Aktionsleisten ziehen; `/spellrankup train` zeigt die Ränge im Chat
- Behoben: Die Kampfmeldung erscheint nicht mehr bei jedem Gestaltwandel, und bekannte Ränge gelten danach nicht mehr als neu gelernt
- Behoben: Die Flug-Animation läuft jetzt auch, wenn das Spiel den Rang selbst ersetzt

## 1.1.0 – Animation

- Flug-Animation wie beim Lernen eines neuen Zaubers: Das Symbol erscheint am Lehrer (oder in der Bildschirmmitte), fliegt zum Aktionsknopf und lässt ihn aufleuchten
- `/spellrankup anim` schaltet die Animation an oder aus

## 1.0.0 – erste Veröffentlichung

- Neu gelernte Zauberränge ersetzen den alten Rang auf den Aktionsleisten automatisch
- Wartet bis nach dem Kampf; `/spellrankup on|off`
