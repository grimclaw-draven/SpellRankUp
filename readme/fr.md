# SpellRankUp

[English](../README.md) · [Deutsch](de.md) · [Français](fr.md) · [Español](es.md) · [Português](pt-BR.md) · [Italiano](it.md) · [Русский](ru.md) · [한국어](ko.md) · [简体中文](zh-CN.md) · [繁體中文](zh-TW.md)

Vous avez appris un nouveau rang d’un sort ? SpellRankUp le place aussitôt sur vos barres d’action – sur chaque bouton où se trouvait l’ancien rang.

Il vous montre aussi quels rangs vous attendent chez le maître : sur une page dédiée du grimoire, avec niveaux et prix, pour toutes les classes.

Pour **WoW Forever**, dans la langue de votre client de jeu.

## Fonctionnement

- Quand vous apprenez un rang supérieur (montée de niveau ou maître), chaque bouton d’action portant un rang inférieur du même sort reçoit le nouveau rang.
- Comme quand on apprend un nouveau sort : l’icône apparaît chez le maître (ou au milieu de l’écran), vole jusqu’au bouton et le fait briller.
- Rien d’autre n’est modifié : les autres sorts et objets restent en place, les macros seulement si vous l’activez (voir plus bas). Un rang inférieur placé exprès reste tant que vous n’apprenez pas de nouveau rang de ce sort – ou pour de bon si vous le gardez (voir plus bas).
- En combat, les boutons sont mis à jour juste après le combat.
- **Vérifier les barres** : `/spellrankup check` (ou la roue dentée sur la page « Rangs chez le maître ») liste chaque bouton qui porte encore un ancien rang. Clic gauche le remplace, clic droit le garde – les rangs gardés ne sont jamais remplacés, même quand vous apprenez un nouveau rang. `/spellrankup fix` remplace tout d’un coup.
- **Maj + molette** sur un bouton d’action passe d’un rang connu à l’autre (pas en combat) – pratique pour utiliser un rang inférieur. Pour garder un rang inférieur quand vous en apprenez un nouveau, faites un clic droit dessus dans la fenêtre de vérification. Sur un bouton de macro, cela change le rang écrit dans la macro. Une petite flèche avec le nouveau rang apparaît au-dessus du bouton.
- **Macros** (désactivé par défaut ; roue dentée ou `/spellrankup macro`) : `Éclair de givre(Rang 3)` passe au nouveau rang quand vous l’apprenez. `/spellrankup undo` annule la dernière modification.

## Chez le maître

- Votre grimoire signale chaque sort dont le rang suivant vous attend chez votre maître : il brille, avec une flèche verte de montée de niveau.
- Les infobulles des sorts dans le grimoire et sur vos barres d’action indiquent le **rang suivant** avec niveau et prix, ou « Rang le plus élevé ».
- Un onglet du grimoire ouvre sa propre page, **« Rangs chez le maître »** : une frise de tous les niveaux avec ce que vous avez appris, ce que vous pouvez apprendre maintenant et ce qui viendra plus tard, avec le prix par niveau. La ligne est verte jusqu’aux niveaux atteints et se remplit de jaune avec votre XP vers le suivant. Si ce que vous pouvez apprendre couvre plusieurs niveaux, le total s’affiche en haut. Les nouveaux sorts portent la mention **« Nouveau »**, les niveaux peuvent être repliés.
- La page affiche votre or : les prix que vous ne pouvez pas encore payer sont en rouge, et au survol d’un niveau s’affiche le total jusqu’à ce niveau. La roue dentée ouvre les paramètres.
- Les rangs que vous pouvez apprendre maintenant affichent une **comparaison avant/après** avec votre rang actuel, avec une icône pour ce qui augmente (épée = dégâts, croix = soins, bouclier = absorption, sinon une flèche) et une goutte pour le coût (p. ex. +18 % / +12 %) ; l’infobulle le détaille.
- Pendant le défilement, **« Appris »** reste toujours en haut et **« Ne pas apprendre »** en bas ; un clic affiche ou masque leurs entrées. Clic droit sur un rang : ne pas apprendre / apprendre de nouveau. Faites glisser les rangs appris sur vos barres d’action, comme sur les pages normales du grimoire (pas en combat).
- L’onglet indique combien de rangs attendent. Tant qu’il y a quelque chose à apprendre, une icône de notification apparaît sur le bouton du grimoire dans la barre de menu. Quand vous gagnez un niveau, les nouveautés chez le maître s’affichent dans le chat.
- **« Ne pas apprendre »** par personnage, par clic droit sur la page ou chez le maître (indiqué dans l’infobulle) : ce sort ne compte plus et disparaît de la liste du maître (l’onglet **« Masqués »** du maître les affiche) – pas d’or dépensé par erreur.
- La fenêtre du maître n’affiche que le **rang non appris le plus bas** de chaque sort ; un bouton sur sa ligne déplie les rangs supérieurs en dessous. Les deux fonctionnent aussi chez le **dresseur de familiers**.
- Les compétences de familier de votre chasseur apparaissent aussi sur la page du grimoire avec les sorts normaux. Pour les démonistes, les **grimoires** des démons y figurent aussi. Invoquez chaque démon une fois pour que l’addon voie ce qu’il connaît déjà.
- **Inutile d’aller d’abord chez un maître** : les niveaux sont inclus pour toutes les classes, ainsi que les prix de presque tous les rangs (sans remise de réputation). Dès qu’un maître ou un marchand vous a montré le prix réel, c’est celui-ci qui est utilisé. Les rangs obtenus automatiquement en montant de niveau ne sont jamais listés comme une visite au maître.

## Commandes

`/spellrankup on` · `/spellrankup off` · `/spellrankup` (état) · `/spellrankup anim` (animation oui/non) · `/spellrankup macro` (macros oui/non) · `/spellrankup wheel` (molette oui/non) · `/spellrankup check` (vérifier les barres) · `/spellrankup fix` (remplacer tous les anciens rangs) · `/spellrankup undo` (annuler la modification des macros) · `/spellrankup train` (liste dans le chat) – en bref: `/sru`
