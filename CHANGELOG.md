# Changelog

## 1.3.4 – hunter pet training

- Fixed: hunters could not train their pet ("SpellRankUp has been blocked" on "Train")
- Pet training window: ranks your pet already knows are hidden, the remaining ranks are grouped

## 1.3.3 – profession rank at the trainer

- Fixed: the profession rank (e.g. Journeyman Alchemist) at the top of a profession trainer was missing when learned services were filtered out

## 1.3.2 – trainer list after learning

- Fixed: after learning a rank at a trainer, rows could show "Unknown" until the window was reopened; profession trainers are no longer touched

## 1.3.1 – comparison icon for holy damage

- Fixed: spells that deal holy damage, such as Consecration, showed the healing icon in the German client

## 1.3.0 – action bars, macros and comparisons

- New: "Check action bars" window (gear icon on the spellbook page or `/spellrankup check`) lists old ranks on your bars – left-click replaces, right-click keeps a rank, "Replace all" (`/spellrankup fix`)
- New: Shift + mouse wheel on an action button switches between the ranks you know – also on macro buttons – with a small arrow animation
- New: optionally, new ranks also replace older ranks in your macros (off by default, `/spellrankup undo` restores them)
- New: ranks you can learn now show a before/after comparison with icons for damage, healing, shield and cost
- New: spell tooltips show the next rank with level and price, also on action and macro buttons
- New: your gold on the spellbook page – prices you can't afford are red; the gear icon opens the settings
- Fixed: a new rank is still replaced if the game reports its rank text a moment late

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
