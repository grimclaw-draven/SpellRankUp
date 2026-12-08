# SpellRankUp

[English](../README.md) · [Deutsch](de.md) · [Français](fr.md) · [Español](es.md) · [Português](pt-BR.md) · [Italiano](it.md) · [Русский](ru.md) · [한국어](ko.md) · [简体中文](zh-CN.md) · [繁體中文](zh-TW.md)

Neuen Rang eines Zaubers gelernt? SpellRankUp legt ihn sofort auf deine Aktionsleisten – auf jeden Platz, auf dem der alte Rang lag.

Außerdem siehst du, welche Ränge beim Lehrer auf dich warten: auf einer eigenen Seite im Zauberbuch, mit Stufen und Preisen, für alle Klassen.

Für **WoW Forever**, in der Sprache deines Spiels.

## So funktioniert es

- Lernst du einen höheren Rang (Stufenaufstieg oder Lehrer), bekommt jeder Aktionsplatz mit einem niedrigeren Rang desselben Zaubers den neuen Rang.
- Wie beim Lernen eines neuen Zaubers: Das Symbol erscheint am Lehrer (oder in der Bildschirmmitte), fliegt zum Knopf und lässt ihn aufleuchten.
- Sonst wird nichts angefasst: andere Zauber und Gegenstände bleiben, wo sie sind, Makros nur, wenn du es einschaltest (siehe unten). Einen absichtlich niedrigen Rang lässt es liegen, solange du keinen neuen Rang dieses Zaubers lernst – oder für immer, wenn du ihn behältst (siehe unten).
- Im Kampf werden die Plätze direkt nach dem Kampf aktualisiert.
- **Leisten prüfen**: `/spellrankup check` (oder das Zahnrad auf der Seite „Ränge beim Lehrer“) zeigt jeden Knopf, auf dem noch ein älterer Rang liegt. Linksklick ersetzt ihn, Rechtsklick behält ihn – behaltene Ränge werden nie ersetzt, auch nicht beim Lernen eines neuen Rangs. `/spellrankup fix` ersetzt alle auf einmal.
- **Umschalt + Mausrad** auf einem Aktionsknopf wechselt zwischen den Rängen, die du kennst (nicht im Kampf) – praktisch zum Downranken. Soll ein niedrigerer Rang auch beim Lernen eines neuen liegen bleiben, setzt du ihn im Prüffenster per Rechtsklick auf „behalten“. Auf einem Makro-Knopf ändert es den Rang im Makrotext. Über dem Knopf ploppt ein kleiner Pfeil mit dem neuen Rang auf.
- **Makros** (standardmäßig aus; Zahnrad oder `/spellrankup macro`): Aus `Frostblitz(Rang 3)` wird beim Lernen der neue Rang. `/spellrankup undo` nimmt die letzte Änderung zurück.

## Beim Lehrer

- Dein Zauberbuch markiert jeden Zauber, dessen nächster Rang beim Lehrer auf dich wartet: Er leuchtet, mit grünem Level-Up-Pfeil.
- Zauber-Tooltips im Zauberbuch und auf den Aktionsleisten zeigen den **nächsten Rang** mit Stufe und Preis, oder „Höchster Rang“.
- Ein Tab im Zauberbuch öffnet eine eigene Buchseite **„Ränge beim Lehrer“**: eine Zeitleiste aller Stufen mit dem, was du gelernt hast, jetzt lernen kannst und später bekommst, samt Preis je Stufe. Die Linie ist bis zu den erreichten Stufen grün und füllt sich mit deinen XP gelb bis zur nächsten. Liegt das jetzt Lernbare auf mehreren Stufen, steht oben die Summe. Neue Zauber sind mit **„Neu“** markiert, Stufen lassen sich einklappen.
- Die Seite zeigt dein Gold: Preise, die du dir noch nicht leisten kannst, sind rot, und über einer Stufe siehst du die Summe bis dorthin. Das Zahnrad öffnet die Einstellungen.
- Jetzt lernbare Ränge zeigen einen **Vorher-nachher-Vergleich** mit deinem aktuellen Rang, mit einem Symbol für das, was steigt (Schwert = Schaden, Kreuz = Heilung, Schild = Absorption, sonst ein Pfeil), und einem Tropfen für die Kosten (z. B. +18 % / +12 %); der Tooltip schreibt es aus.
- Beim Scrollen bleibt **„Gelernt“** immer oben und **„Nicht lernen“** immer unten stehen, ein Klick blendet die Einträge ein oder aus. Rechtsklick auf einen Rang: nicht lernen / wieder lernen. Gelernte Ränge lassen sich wie auf den normalen Zauberbuchseiten auf die Aktionsleisten ziehen (nicht im Kampf).
- Der Tab zeigt, wie viele Ränge warten. Solange es etwas zu lernen gibt, erscheint am Zauberbuch-Knopf in der Menüleiste ein Hinweis-Symbol. Beim Stufenaufstieg steht im Chat, was es beim Lehrer Neues gibt.
- **„Nicht lernen“** pro Char, per Rechtsklick auf der Buchseite oder beim Lehrer (steht im Tooltip): Der Zauber zählt dann nicht mehr und verschwindet aus der Liste des Lehrers (der Tab **„Ausgeblendet“** beim Lehrer zeigt sie) – kein Gold aus Versehen ausgegeben.
- Das Lehrerfenster zeigt von jedem Zauber nur den **niedrigsten nicht gelernten Rang**. Mit einem Knopf in der Zeile klappst du die höheren Ränge darunter auf. Beides funktioniert auch beim **Tierausbilder**.
- Auch die Tierfähigkeiten deines Jägers stehen auf der Buchseite bei den normalen Zaubern. Beim Hexenmeister stehen dort auch die **Grimoires** der Dämonen. Beschwöre jeden Dämon einmal, damit das Addon sieht, was er schon kann.
- Du musst **vorher nicht zum Lehrer**: Die Stufen sind für alle Klassen dabei und die Preise für fast alle Ränge (ohne Ruf-Rabatt). Sobald ein Lehrer oder Händler dir den echten Preis gezeigt hat, gilt dieser. Ränge, die es beim Stufenaufstieg automatisch gibt, stehen nie als Lehrerbesuch in der Liste.

## Befehle

`/spellrankup on` · `/spellrankup off` · `/spellrankup` (Status) · `/spellrankup anim` (Animation an/aus) · `/spellrankup macro` (Makros an/aus) · `/spellrankup wheel` (Mausrad an/aus) · `/spellrankup check` (Leisten prüfen) · `/spellrankup fix` (alle alten Ränge ersetzen) · `/spellrankup undo` (Makro-Änderung zurück) · `/spellrankup train` (Liste im Chat) – kurz: `/sru`
