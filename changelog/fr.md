# Changelog

## 1.2.1 – le grimoire retient la page

- Corrigé : si la page « Rangs chez le maître » était ouverte en dernier, le grimoire s’ouvre de nouveau dessus, comme avec les onglets de Blizzard

## 1.2.0 – rangs chez le maître

- Nouvel onglet du grimoire avec sa propre page : tous les rangs par niveau avec les prix, une frise avec votre progression d’XP, ainsi que les sorts appris et ceux que vous ne voulez pas
- Les niveaux des neuf classes et presque tous les prix sont inclus – inutile d’aller d’abord chez un maître
- Avec les compétences de familier du chasseur et les grimoires du démoniste
- « Ne pas apprendre » par personnage, d’un clic droit ; chez le maître, ces sorts passent dans l’onglet « Masqués » et ne peuvent pas être appris par erreur
- Le maître et le dresseur de familiers n’affichent que le rang non appris le plus bas ; les rangs supérieurs se déplient
- Flèche de montée de niveau sur les sorts du grimoire, icône de notification sur le bouton du grimoire et message dans le chat quand vous gagnez un niveau
- Les sorts appris peuvent être glissés de la nouvelle page vers les barres d’action ; `/spellrankup train` affiche les rangs dans le chat
- Corrigé : le message de combat n’apparaît plus à chaque changement de forme, et les rangs connus ne comptent plus comme nouvellement appris
- Corrigé : l’animation de vol se joue aussi quand le jeu remplace lui-même le rang

## 1.1.0 – animation

- Animation de vol comme quand on apprend un nouveau sort : l’icône apparaît chez le maître (ou au milieu de l’écran), vole jusqu’au bouton d’action et le fait briller
- `/spellrankup anim` active ou désactive l’animation

## 1.0.0 – première version

- Les rangs de sorts nouvellement appris remplacent automatiquement l’ancien rang sur vos barres d’action
- Attend la fin du combat ; `/spellrankup on|off`
