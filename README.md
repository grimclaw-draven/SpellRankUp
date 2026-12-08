# SpellRankUp

[English](README.md) · [Deutsch](readme/de.md) · [Français](readme/fr.md) · [Español](readme/es.md) · [Português](readme/pt-BR.md) · [Italiano](readme/it.md) · [Русский](readme/ru.md) · [한국어](readme/ko.md) · [简体中文](readme/zh-CN.md) · [繁體中文](readme/zh-TW.md)

Learned a new rank of a spell? SpellRankUp puts it on your action bars right away – on every button where the old rank was.

It also shows you which ranks are waiting at your trainer: on its own spellbook page, with levels and prices, for all classes.

For **WoW Forever**, in the language of your game client.

## How it works

- When you learn a higher rank (level-up or trainer), every action button with a lower rank of the same spell gets the new rank.
- Like learning a new spell: the icon appears at the trainer (or in the middle of the screen), flies to the button and makes it light up.
- Nothing else is touched: other spells and items stay where they are, macros only if you switch it on (see below). A lower rank you placed on purpose stays as long as you don't learn a new rank of that spell – or for good, if you keep it (see below).
- In combat, the buttons are updated right after combat.
- **Check your bars**: `/spellrankup check` (or the gear icon on the "Ranks at your trainer" page) lists every button that still holds an older rank. Left-click replaces it, right-click keeps it – kept ranks are never replaced, not even when you learn a new rank. `/spellrankup fix` replaces all at once.
- **Shift + mouse wheel** on an action button switches between the ranks you know (not in combat) – handy for downranking. To keep a lower rank when you learn a new one, right-click it in the check window. On a macro button it changes the rank written in the macro. A small arrow with the new rank pops up above the button.
- **Macros** (off by default; gear icon or `/spellrankup macro`): `Frostbolt(Rank 3)` becomes the new rank when you learn it. `/spellrankup undo` restores the last change.

## At the trainer

- Your spellbook marks every spell whose next rank is waiting at your trainer: it glows, with a green level-up arrow.
- Spell tooltips in the spellbook and on your action bars show the **next rank** with level and price, or "Highest rank".
- A tab in the spellbook opens its own page, **"Ranks at your trainer"**: a timeline of all levels showing what you have learned, what you can learn now and what comes later, with the price per level. The line is green up to the levels you have reached and fills up in yellow with your XP towards the next one. If what you can learn now spans several levels, the total is shown at the top. New spells are marked **"New"**, levels can be collapsed.
- The page shows your gold: prices you can't afford yet are red, and hovering a level shows the total up to that level. The gear icon opens the settings.
- Ranks you can learn right now show a **before/after comparison** with your current rank, with an icon for what increases (sword = damage, cross = healing, shield = absorb, otherwise an arrow) and a drop for the cost (e.g. +18 % / +12 %); the tooltip spells it out.
- While you scroll, **"Learned"** always stays at the top and **"Don't learn"** at the bottom; a click shows or hides their entries. Right-click a rank: don't learn / learn again. Drag learned ranks onto your action bars, just like on the regular spellbook pages (not in combat).
- The tab shows how many ranks are waiting, and a notification icon on the spellbook button in the menu bar lights up while there is something to learn. When you level up, the chat tells you what is new at your trainer.
- **"Don't learn"** per character, by right-click on the page or at the trainer (the tooltip tells you): that spell no longer counts and disappears from the trainer's list (the trainer's **"Hidden"** tab shows them) – no gold wasted by accident.
- The trainer window shows only the **lowest rank you haven't learned** of each spell; a button on its row expands the higher ranks below it. Both also work at the **pet trainer**.
- Your hunter's pet skills also appear on the spellbook page alongside the normal spells. For warlocks, the demons' **grimoires** are listed there too. Summon each demon once so the addon can see what it already knows.
- You **don't need to visit a trainer first**: levels are included for all classes, and prices for almost all ranks (without reputation discounts). Once a trainer or vendor has shown you the real price, it is used instead. Ranks you get automatically on level-up are never listed as a trip to the trainer.

## Commands

`/spellrankup on` · `/spellrankup off` · `/spellrankup` (status) · `/spellrankup anim` (animation on/off) · `/spellrankup macro` (macros on/off) · `/spellrankup wheel` (mouse wheel on/off) · `/spellrankup check` (check bars) · `/spellrankup fix` (replace all old ranks) · `/spellrankup undo` (undo macro change) · `/spellrankup train` (list in chat) – short: `/sru`
