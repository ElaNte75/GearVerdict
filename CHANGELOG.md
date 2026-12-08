# GearVerdict changelog

## 0.1.5 (2026-12-08)

- Updated the stat weights of all 28 specializations from the latest data (MythicSim, measured 2026-12-08, and the current Wowhead Forever stat guides)
- Biggest changes: Haste is now the top stat for Retribution Paladin; Hit is worth less for Fury Warrior and Combat Rogue; Haste is worth less for Enhancement Shaman
- Healers and tanks now follow the Wowhead Forever stat priority pages; tanks (Protection Warrior, Protection Paladin, Feral Bear) use the guide's survival (Defensive) order
- Spell hit cap is now 17% (was 16%)
- New: below level 60 gear is judged with your spec's leveling guide (Icy Veins, Wowhead for Elemental Shaman); at level 60 the level 60 weights take over by themselves. Enhancement and Restoration Shaman have no leveling list and keep their level 60 weights
- At level 60 Hit counts until your own hit rating reaches the cap, then it counts 0 (no switch needed)
- Damage specs at level 60: until the hit cap Hit is worth as much as your best stat; once you reach the cap Hit counts 0 and its worth is shared out over your other stats in their order of importance (the stat bars show this too)
- Below level 60 you follow your spec's leveling guide; the other talent variants (raid, dungeon, open world, hybrid, PvP) open at level 60, with a one-time message when you get there. A variant you picked before is kept and comes back at 60
- Leveling talents follow the Icy Veins leveling guide ("Leveling guide" under Variant). If you had chosen Wowhead's order before, it stays available as "Previous choice" and you can switch between the two
- The Variant description now says where the talents (and, below 60, the stats) come from
- Leveling page: the talent guide choice moved to Variant on the Specialization page, and Place talents was removed (Auto Talents on the Talents page does the same)
- Feral Druid: below level 60 Cat and Bear are one choice (Feral), since they share one leveling guide. GearVerdict counts the time you fight in Cat and Bear Form and at level 60 picks Feral Cat or Feral Bear for you (you can change it)
- Custom weights are kept separately for leveling and for level 60; values you set before are kept for both
- Leveling talent suggestions (Icy Veins) updated for Balance Druid, Fury Warrior, Shadow Priest, Subtlety Rogue and Survival Hunter, whose guides changed; the other 22 were checked and are unchanged

## 0.1.4 (2026-12-06)

- New: upgrade arrows on the loot window and on the Need / Greed / Pass roll frames
- New: Loot History page: every weapon or armor piece you loot, what GearVerdict said then, and whether you equipped it (disagreements are colored)
- Items the game has not loaded yet (fresh dungeon drops) now get their verdict in the open tooltip and their upgrade notice once their data arrives
- When the item you wear is worth nothing for your role, a better item is shown like one for an empty slot ("Upgrade", no percent), naming what it replaces
- Control Panel menu in a clearer order, in three groups: your game (Specialization, Talents, Leveling, Loot History), settings (Custom Weights, Options, Interface), and Facts
- New level-up talent card: the talent's icon, its tree, its name, which point of the build it is, rank and countdown, one per line on a dark card with a gold frame that reads well over the talent window. Close it sooner with the X; unlock the padlock to drag it anywhere, and it remembers where you left it

## 0.1.3 (2026-11-30)

- New: Talents page in the Control Panel, showing the three talent trees of your variant as they look at level 60
- New: Auto Talents puts all your unspent points in the build's order (points not yet applied are undone first; you press Apply yourself)
- New: Talent Order list beside the Control Panel, with every point numbered (tree, talent, rank), your points ticked and the next one highlighted
- New: talent builds from the Icy Veins guides next to Wowhead's
- Control Panel: one fixed size for every page, the old 90% is the new 100%, and a wider Specialization button
- The Control Panel stays open when the game's talent window opens, and the window you click comes to the front
- Facts page rewritten in plain words
- New: "Talent Setup" button next to the Variant opens the Talents page, and a "Specialization" button there goes back

## 0.1.2 (2026-11-23)

- New: upgrade notice when a better item lands in your bags (re-checked on level-up, closes when the item leaves your bags)
- New: item quality option, two-step talent build picker, armor value and vendor arrows
- Talent builds for all classes, based on Wowhead guides
- Weapons, heavier armor and cloak armor are now scored; spec lookup fix
- Control Panel: refreshed look and larger window

