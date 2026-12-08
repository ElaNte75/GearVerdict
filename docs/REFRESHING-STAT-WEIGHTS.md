# Refreshing the stat weights

How the default stat weights of every specialization are made and how to bring them up to date. Every spec has
**two tables** (agreed with the user 2026-12-08):

- **Leveling table** (`Data/PresetsLeveling.lua`), used below level 60: the stat order of the spec's leveling guide.
- **Level 60 table** (`Data/Presets/<Class>.lua`), used at level 60: MythicSim numbers for the 20 damage specs,
  the Wowhead stat pages for healers and tanks, with Hit counted only until the character reaches the hit cap.

The add-on switches by itself when the character reaches 60 (`Presets:Active`). Enhancement and Restoration
Shaman have no leveling list anywhere, so they use their level 60 table while leveling too.

Custom weights belong to the table that was active when the player set them (`weightsBySpec` for level 60,
`levelingWeightsBySpec` for leveling); the Custom Weights page shows the active table. Custom weights set before
2026-12-08 were copied once to the leveling table, so they keep working while leveling. Forever changes classes often and MythicSim re-measures every week, so **check once a week** (raids
open 2026-12-09, more gear and hotfixes will follow).

## Principle

**We follow the sources; nothing is invented.** Where a simulation gives numbers we copy them; where only a guide
order exists we turn that order into numbers with one fixed rule (below). Questions about single stats are not
decided by hand: change the method here instead, and apply it to every spec.

## Sources

1. **MythicSim** (numbers): `https://mythicsim.com/wow-forever/stat-priority/<page>`. Pages used:
   arms-warrior, warrior (Fury), retribution-paladin, hunter (Beast Mastery), marksmanship-hunter, survival-hunter,
   assassination-rogue, combat-rogue, subtlety-rogue, shadow-priest, elemental-shaman, enhancement-shaman,
   arcane-mage, fire-mage, frost-mage, affliction-warlock, demonology-warlock, destruction-warlock, balance-druid,
   feral-druid. The site's banner and each page say when the engine was last measured; its changelog is
   `https://mythicsim.com/changelog`. Plain downloads work (no browser needed).
2. **Wowhead Forever stat priority pages** (orders):
   `https://www.wowhead.com/forever/guide/classes/<class>/<spec>/stat-priority-pve-<dps|tank|healer>`.
   The text is drawn by script: open the page in the built-in browser and read `#guide-body` (innerText) from the
   heading "STAT PRIORITY IN WOW FOREVER". A plain download returns only the page frame.

3. **Leveling guides** (orders, leveling table only):
   Icy Veins first, `https://www.icy-veins.com/wow-forever/<spec>-<class>-leveling`, section "Stats" (Fire Mage:
   "Stats and Gear"). The pages are served whole: in the built-in browser on icy-veins.com, `fetch` each page,
   parse it with DOMParser and read the list items between the h2 "Stats" and the next h2. Where Icy Veins has no
   list, Wowhead: `https://www.wowhead.com/forever/guide/classes/<class>/<spec>/<role>-leveling-tips`, heading
   "Best Stats for Leveling" (only Elemental Shaman has one). Enhancement and Restoration Shaman have none.

MythicSim tank pages (protection-warrior, protection-paladin, feral-bear-druid) score damage and threat only, not
survival ("which this sim does not score"), so tanks use Wowhead.

## Rules

**Simulated specs** (`basis = "simulated"`, 20 specs): copy the EP column of the page's main list exactly.
- The page's reference stat is 1 (Strength, Agility, Attack Power or Spell Damage); keep it.
- One item stat that covers two rows (melee/spell crit, melee/spell hit, melee/ranged attack power): the higher
  row. Spell Damage row -> Spell Power.
- Rows "off the main list" (weapon damage, school damage, spell penetration, mana) are not used.
- A row the page measures at 0 is written as 0 (for Hit this happens when the reference build is already at the
  hit cap; the caps switch then gives Hit no value above the cap either).
- No Stamina row: `Data/Presets.lua` adds Stamina = 0.3 x the main stat for damage specs (agreed 2026-11-21).

**Guide-only specs** (`basis = "guide"`): the Wowhead stat priority page, in its order.
- Tanks (Protection Warrior, Protection Paladin, Feral Bear): the guide's **Defensive Priority** list (the add-on
  judges tank gear by survival; every tank follows the same rule). First stat 1, then 0.1 less per rank, never below 0.1. A stat listed twice ("Defense until
  440" / "after 440") counts at its first place. Armor is skipped: the add-on scores it with the armor formula.
- Feral Bear: its Defensive Priority is short (Stamina, Defense, Armor, Agility, Avoidance), so the guide's
  Offensive Priority follows it (Expertise, Hit, Crit, Haste, Strength; Weapon DPS and Feral skill are not item
  stats here). Avoidance = Dodge. The page also has a WoWSims Pawn string; it is NOT used, because it mostly scores
  threat (Expertise far above Stamina) and would judge bear gear differently from the other tanks (decided
  2026-12-08).
- Healers: Healing 1, the next stat 0.6, then 0.1 less per rank (equal stats share a value). Spell Power 0.5 when
  the guide does not rank it (it heals at half value); Stamina 0.05. Stats the guide marks "only while leveling"
  are not used.

**Leveling tables** (`basis = "leveling"`, 26 specs): the leveling guide's list, in its order.
- The guides give an order only (no source measures leveling numbers): first stat 1, then 0.1 less per rank, never
  below 0.1; stats the guide lists together ("Hit & Expertise") share a value and count as one rank.
- Left out, because they are not item stats: Weapon Damage / DPS (the weapon comparison judges it), Item Level,
  notes such as "must use two Daggers". Armor is skipped as for the tanks (armor formula); it does not use a rank.
- A note in the guide that names a "Priority Stat" puts that stat first (Balance and Restoration Druid: Spell Power).
  Holy Paladin: its list starts with Healing, but the guide says Spell Power is the top stat when dealing damage,
  which is what leveling is, so Spell Power comes first.
- Healers whose list has no Spell Power (Discipline, Holy Priest) get Spell Power 0.5 (it heals at half value, as
  in the level 60 healer rule). No Stamina in the list: 0.3 x the main stat, as for the level 60 table.
- Feral: one leveling guide for Cat and Bear.

**Caps** (`Data/Presets.lua`, level 60 tables only): melee hit 8% (80 rating), expertise 6.5% (65), spell hit 17%
(170) for casters and hybrids (was 16% until 2026-12-08). 10 rating = 1% at level 60 for Hit, Expertise and Haste;
14 rating = 1% Crit. **Hit is live**: at level 60 the add-on reads the character's own hit rating (spell hit for
casters and hybrids, ranged for hunters, melee for the rest); Hit keeps its weight up to the cap and counts 0 above
it (`Engine/Scoring.lua`).

**The pouch** (agreed with the user 2026-12-08; damage specs with a hit cap, `hitUntilCap`, level 60 tables only):
the spec's level 60 weights, with Hit counted at its share, make a fixed total. Below the cap Hit's share is fixed at
the value of the spec's best other stat (`HitWeight`); it does not fade near the cap, every point up to the cap counts
the same, and an item's Hit counts only up to the cap. At or above the cap (the character's live hit rating) Hit
counts 0 and its share is spread over the other stats in proportion to their weights:
other weights x total / (total - Hit share), so the total stays the same (`Scoring:Pouch`, `Scoring:WeightNow`).
The stat bars show the weights as they count now. Leveling tables, tanks and healers are unchanged; a Hit weight
the player set by hand on Custom Weights turns the pouch off for that spec. Hit from talents is not counted yet (rating only). Expertise is capped only with the
experimental caps switch, from the worn gear.

## Step by step

1. Read the MythicSim changelog; note the date of the newest stat re-measure.
2. For each MythicSim page above, write down the main-list EP rows (reference build and hit-cap note too).
3. Open each Wowhead stat page in the browser (28 pages, `browser_batch` of navigate + read) and note its order
   and "Updated" date.
4. Put the numbers in `Data/Presets/<Class>.lua`: `source` (page + client), `revision` = today, the rows in the
   page's order. Keep one comment line when a number needs explaining (e.g. Hit 0 at cap).
5. Run the tests (`Tests/Tests.lua` through Python `lupa`, Lua 5.4); the checks "Enhancement uses the MythicSim
   numbers" and the caps line name exact numbers, update them with the data.
6. Leveling tables: open every leveling guide (source 3), compare its list with the `order` line of the spec in
   `Data/PresetsLeveling.lua` and update the numbers by the rule above when the order changed.
7. `/reload` in the game, open the Specialization page and look at the stat bars of a few specs (a character
   below 60 shows the leveling table, one at 60 the level 60 table).
8. Add a line to the log below and an entry to `CHANGELOG.md`.

## Open points

- Wowhead's damage orders often rank stats "per 1%" rather than per point, so they cannot be compared with
  MythicSim's per-point numbers; simulated specs keep MythicSim's order.
- Hit at 0 in the table for specs whose reference build is already capped (Arms Warrior, Retribution Paladin;
  Enhancement melee hit): settled by the pouch rule above. Below the cap their Hit counts as their best stat, at the
  cap 0 with its share given to the other stats. (Retribution for reference: Wowhead gives 1% Hit = 71.4 Attack
  Power, about 2.9 per rating; not used.)
- Hit from talents (for example Precision, Suppression) is not added to the character's hit rating yet.

## Refresh log

- 2026-12-08 (later): leveling tables for 26 specs from the Icy Veins leveling guides (Elemental Shaman: Wowhead);
  automatic switch at level 60; live Hit at 60.
- 2026-12-08: all 28 specs. MythicSim client 1.60.1.70707 (measured 2026-12-08). Biggest changes: Retribution
  Haste 1.48 -> 2.74 (now first), Fury Hit 1.33 -> 0.76, Combat Hit 2.28 -> 1.62, Enhancement Haste 2.15 -> 1.00,
  Arms Hit 1.12 -> 0 (reference at cap). Healers and all three tanks now follow the Wowhead stat pages (were
  NeverFF/StillSixty/ChaosBoost orders); tanks use the Defensive Priority. Spell hit
  cap 16% -> 17%.
- 2026-11-15 / 2026-11-21: first weights (MythicSim client 1.60.1; guide orders for tanks and healers).
