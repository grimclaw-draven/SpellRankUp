# Changelog

## 1.2.1 – spellbook remembers the page

- Fixed: if the "Ranks at your trainer" page was open last, the spellbook now opens with it again, just like Blizzard's tabs

## 1.2.0 – ranks at your trainer

- New spellbook tab with its own page: all ranks by level with prices, a timeline with your XP progress, plus learned and unwanted spells
- Levels for all nine classes and almost all prices are included – no trainer visit needed first
- Includes hunter pet skills and warlock grimoires
- "Don't learn" per character by right-click; at the trainer, these spells move to the "Hidden" tab and can't be learned by accident
- Trainer and pet trainer show only the lowest unlearned rank; higher ranks can be expanded
- Level-up arrow on spells in the spellbook, notification icon on the spellbook button and a chat message when you level up
- Learned spells can be dragged from the new page onto your action bars; `/spellrankup train` lists your ranks in chat
- Fixed: the combat message no longer appears every time you shapeshift, and shapeshifting no longer makes known ranks count as newly learned
- Fixed: the flight animation now also plays when the game replaces the rank itself

## 1.1.0 – animation

- Flight animation like learning a new spell: the icon appears at the trainer (or in the middle of the screen), flies to the action button and makes it light up
- `/spellrankup anim` turns the animation on or off

## 1.0.0 – first release

- Newly learned spell ranks replace the old rank on your action bars automatically
- Waits until combat is over; `/spellrankup on|off`
