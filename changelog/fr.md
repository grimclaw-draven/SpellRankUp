# Changelog

## 1.3.4 – dressage du familier du chasseur

- Corrigé : les chasseurs ne pouvaient pas dresser leur familier (« SpellRankUp a été bloqué » sur « Entraîner »)
- Dressage du familier : les rangs que votre familier connaît déjà sont masqués, les autres sont regroupés

## 1.3.3 – rang de métier chez le maître

- Corrigé : le rang de métier (p. ex. Compagnon alchimiste) en haut de la fenêtre du maître de métier manquait lorsque les compétences apprises étaient masquées

## 1.3.2 – liste de l’entraîneur après l’apprentissage

- Corrigé : après avoir appris un rang chez un entraîneur, des lignes pouvaient afficher « Inconnu » jusqu’à la réouverture de la fenêtre ; les entraîneurs de métier ne sont plus modifiés

## 1.3.1 – icône de comparaison pour les dégâts du Sacré

- Corrigé : dans le client allemand, les sorts infligeant des dégâts du Sacré, comme Consécration, affichaient l’icône de soins

## 1.3.0 – barres, macros et comparaisons

- Nouveau : la fenêtre « Vérifier les barres » (roue dentée sur la page du grimoire ou `/spellrankup check`) liste les anciens rangs de vos barres – clic gauche pour remplacer, clic droit pour garder un rang, « Tout remplacer » (`/spellrankup fix`)
- Nouveau : Maj + molette sur un bouton d’action passe d’un rang connu à l’autre – aussi sur les boutons de macro – avec une petite animation de flèche
- Nouveau : en option, les nouveaux rangs remplacent aussi les anciens dans vos macros (désactivé par défaut, `/spellrankup undo` les rétablit)
- Nouveau : les rangs que vous pouvez apprendre maintenant affichent une comparaison avant/après avec des icônes pour dégâts, soins, bouclier et coût
- Nouveau : les infobulles de sorts indiquent le rang suivant avec niveau et prix, aussi sur les boutons d’action et de macro
- Nouveau : votre or sur la page du grimoire – les prix que vous ne pouvez pas payer sont en rouge ; la roue dentée ouvre les paramètres
- Corrigé : un nouveau rang est remplacé même si le jeu fournit son texte de rang un peu plus tard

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
