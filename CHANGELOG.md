# Macroroni

## v1.10.0 (2026-12-02)

- Added a No Form macro to the Druid Forms section. It shifts you out of any form back to caster form (/cancelform).
- No Form's right-click menu picks a form to shift into from caster form: None (the default), Travel Form (Cat indoors), Cat Form or Bear Form. With one picked, a press in caster form shifts into it, breaking snares, and the next press shifts back out, e.g. "/cast [noform,indoors] Cat Form; [noform] Travel Form" then "/cancelform [form]". It uses Cat Form until Travel Form is learned, and Dire Bear Form once learned. A picked form shows under the macro on the page.
- Config custom macros can have a choice: a right-click menu whose pick is passed to their body function.
- A form's Stay In Form On Recast now casts "!<form>", e.g. "/cast !Cat Form", instead of doing nothing in the form. Pressing the button again in that form shifts you into it again, breaking snares. Use No Form to shift out.
- A form picked on another macro, e.g. Cat Form for Shift, gets the "!" when the form's own macro has Stay In Form On Recast on.
- Added every race's active racials: Perception, Stoneform, Find Treasure, Shadowmeld, Escape Artist, Gift of the Naaru, Blood Fury, Will of the Forsaken, Cannibalize, War Stomp, Berserking, Arcane Torrent and Mana Tap, alongside the Night Elf and Gnome ones already listed.
- Each learned racial gets its own macro in a new Racials section at the end of the page, with the usual right-click options. Racials are still offered in every spell macro's Before Casting and After Casting menus, except the racial's own macro.

## v1.9.0 (2026-11-30)

- New macros go in your character's own macro tab, which on WoW Forever holds 30, up from the 18 Macroroni assumed. Only once it is full do they go in General. Equipment macros now go there too, so each character has its own.
- Macroroni now records the macros on each spec's action bars, for each character.
- Added Clean Up Macros... to the page's settings menu. It deletes the Macroroni macros that are on neither spec's action bars, after listing them and asking. It spares hand-made or hand-edited macros and General macros another character uses. With dual spec, it waits until you have played each spec once since this version. Dragging a spell out of the page makes its macro again.
- The login cleanup for a full General tab now makes again the macros from both specs' bars, not just the active spec's. Each spec's go back on its bars, the other spec's the next time you swap to it.
- Macros already in the General tab stay there. Clean Up Macros removes the unused ones, and new macros go in the character tab.

## v1.8.0 (2026-11-29)

- Talents from your other spec stay in your macros. Macroroni remembers every class spell each character learns, so after a spec swap a spell you no longer have, such as Swiftmend, is still listed on the page and its Shift, Ctrl, Alt, form, condition and help/harm picks stay in the macros that cast it. A macro's text is the same in both specs, so it works as soon as you swap back.
- The other spec's spells keep their ranks, so a picked rank stays picked, and their own macros keep their names on your action bars.
- They show greyed out with "Other spec" on the page. Log in with, or swap to, each spec once so Macroroni learns its talents.
- In the spec without the talent, the part of a macro that casts it fails like any spell you don't have: e.g. holding Shift for Swiftmend does nothing, while the macro's other casts work.

## v1.7.0 (2026-11-19)

- Added an Equip Set menu to each spell macro's right-click menu, listing the sets saved in the Equipment Manager. None, the default, leaves your gear alone; picking a set adds an /equipset line right before the cast, e.g. a Bear Form macro that also puts on your tank set.
- Druids and Warriors can also pick a set for each form or stance, which the macro equips when pressed in that form, e.g. "/equipset [form:1] Bear Tank; [form:3] Cat DPS". The macro's own set, when picked too, is used in any other form.
- The set goes by the form you are in when you press the button. So a Cat Form macro with Feral as its own set and Resto picked for Cat puts on Feral as you shift into Cat, and Resto as you shift out. Armor can't be swapped in combat; there /equipset changes only weapons.
- A set picked and later deleted or renamed in the Equipment Manager stays listed as "(not saved)". A macro that equips a set shows "Equip Set" on the page.

## v1.6.1 (2026-11-15)

- Fixed spells that revive a dead player (Druids' Rebirth and Revive, Paladins' Redemption, Priests' Resurrection, Shamans' Ancestral Spirit) checking that the unit is alive. Their Mouseover, Focus and Target casts, picks and help/harm pairs no longer have the nodead condition, so they land on a dead player, e.g. "[@mouseover,help][] Rebirth".
- These spells no longer fall back to casting on you, which sent them to you when your target was dead.
- The class config files have a new revives list naming these spells.

## v1.6.0 (2026-11-14)

- Added In Stealth, In Combat and Out Of Combat to each spell macro's right-click menu, below Shift, Ctrl and Alt. Each picks a spell (or an equipped on-use item) to cast instead while that condition holds, with its own Cast On and Rank, like the Shift, Ctrl and Alt picks.
- In Stealth shows for Rogues, Druids and Night Elves. It comes before the form picks, so a Druid's stealth pick wins over the Cat Form one; In Combat and Out Of Combat come after them. Shift, Ctrl and Alt still come first.
- Stealth or Prowl picked for any of these, or for Shift, Ctrl or Alt, is cast only while not stealthed, so a second press never takes you out of stealth: e.g. Kick with Out Of Combat: Stealth casts "[nocombat,nostealth] Stealth; Kick".
- A macro with a condition pick shows "Conditions" on the page.

## v1.5.0 (2026-11-12)

- Added help/harm pairing. An enemy spell's menu has On Friendly, and a friendly spell's has On Enemy: pick a spell to cast instead when the unit is of the other reaction, e.g. a Mouseover Moonfire that casts Regrowth on a friendly mouseover.
- The pair follows the macro's Cast On (Target, Mouseover or Focus). Each spell in the list has its own Rank choice, Highest by default. Shift, Ctrl, Alt and form picks still come first.
- Pairing is off with Cursor, Self or Nearest Player, a sequence, a rank 1 cast or a pet ability. A paired macro shows "Help/Harm" on the page.

## v1.4.0 (2026-11-12)

- Added a Rank menu to each spell macro with more than one trained rank. Highest, the default, always casts your highest rank; picking a rank casts that one, e.g. Moonfire(Rank 3).
- The Shift, Ctrl and Alt picks have their own Rank choice, next to their Cast On choice. It defaults to Highest.
- Form, Then Cast and sequence spells cast at the rank their own macro picked.
- Downrank In Raids and Rank 1 Out Of Combat moved into the Rank menu, as In Raids and Out Of Combat, and work with a picked rank.
- A macro with a picked rank shows it on the page.

## v1.3.1 (2026-11-08)

- Fixed the Druid Smart Travel macro, which shifted out of Cat Form indoors instead of casting Dash once Aquatic Form was learned. It now finds Cat Form on your stance bar instead of assuming it is form 2.
- Smart Travel uses Cat Form until Travel Form is learned, and leaves Dash out until it is learned.
- Smart Travel has a bare #showtooltip like the other macros, so its icon follows the form it would cast.
- Smart Travel updates itself as you learn forms or Dash, without opening the page.

## v1.3.0 (2026-11-08)

- Added Edit Macro... to each spell macro's right-click menu. It opens a window where you can write the macro's text yourself, and Macroroni keeps your text instead of overwriting it.
- The window shows a character count against WoW's 255 limit, and Automatic Text fills it with the text Macroroni would generate.
- An edited macro shows "Edited" on the page. Its options are hidden, since they no longer change it, but its Icon menu still works.
- Revert To Automatic, or Reset To Default, goes back to the generated macro.

## v1.2.0 (2026-11-06)

- Added an Icon menu to each spell macro's right-click menu.
- Automatic keeps a bare #showtooltip, so the icon follows the spell the macro would cast.
- Picking one of the macro's spells names it after #showtooltip, which locks the icon to that spell.
- Custom Icon opens a picker with the game's macro icon list and sets that icon on the macro.

## v1.1.0 (2026-11-06)

- Removed the spell name after #showtooltip in generated macros, so a macro that casts different spells by form or stance shows the right icon.

## v1.0.0 (2026-11-06)

- First version: a renamed copy of Macro Action Bar v1.2.1 by NotStraws.

---

The original addon's changelog follows.

# Macro Action Bar

## [v1.2.1](https://github.com/notstraws/MacroActionBar/tree/v1.2.1) (2026-11-05)
[Full Changelog](https://github.com/notstraws/MacroActionBar/compare/v1.2.0...v1.2.1) 

- Skip restricted frames when measuring spellbook neighbours (#62)  
    Opening the spellbook scans UIParent's children for other addons' tabs  
    and pages. Restricted frames such as PingPin can't be measured, so each  
    GetRect call raised a "Can't measure restricted regions" error blamed on  
    MacroActionBar. Skip frames whose anchoring is restricted or secret  
    before reading their rect or center. Bump LibSpellBookTabs MINOR to 7.  