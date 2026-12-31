20.1.0 - Beauty and the Beasts

## Origins

### Necromancer
- new origin replacing Master Necromancer
- play as a necromancer and hide your powers until you grow strong enough to raise a self-sufficient army that has no need of civilization

## Contracts
- New noble contract `Purge Infection` - purge an attached location overrun by the undead with the help of two paladins, and do not let the necromancer behind it escape the battle

## Enemies
### Beasts
- Wurms are now immune to Insect Swarm
- Beasts and Hexen can now spawn as champions
- Each champion beast rolls a champion effect and is named after it
- Champion beasts drop an Essence of their kind. Used on gear crafted from that beast it turns regular gear into its named version, or rerolls the stats of gear that is already named

### Occult
- Schrats are now immune to Insect Swarm

### Undead
- Ghosts, Skeletons and Zombies are now Immune to Insect Swarm

## Perks
- `Bard Tree` moved from magic to class
- `Faith Tree` moved from class to magic
- `Overwhelm` has been removed from trees
- `Relentless` - now reduces initiative build up from fatigue by 50% and grants `Overwhelm` on hit or miss
- `Swagger` - now increases armor with your resolve increasing by up to 30% depending on mood
- `Violent Decomposition` - removed, replaced with Corpse Explosion
- `Corpse Explosion` - new perk and active, similar to the Vanilla Flesh Cultist spell, scales with Resolve
- `Extended Control` - renamed from Extended Aura, now increases the range of Necromancer's control aura and grants Possession
- `Possession` - removed, active moved to Extended Control
- `Channeled Power` - removed
- `Mold Carrion`, `Fashion Body` and `Remake Man` - removed, along with the zombie salvaged from human corpses after battle that they unlocked

## Effects
- `Insect Swarm` - effect lowered to 25%

## Items

### Weapons
**Banner** 
- gains the `Withdraw` skill which allows you to move an ally 1 tile back, has a range of 3 tiles when taking `Battlefield Control`

**Scythes**
- loses `Decapitate` and gains `Debilitate`

### Helmets
- New `Hyena Helm` vanity layer, crafted from 1 Hyena Fur, grants +5 Initiative

## Mod Settings
- New `Skill Visuals` mod setting, off by default

## Bug Fixes
- zombie betrayers, knights and boss are now properly immune to taunt
- legendary contracts once again have 1% to spawn randomly without professions

## For modders

- `starting_scenario` `getRosterTierCombat` and `m.RosterTierCombat` removed
- added a new character property - `IsImmuneToInsects`
- moved a few helpers from system/config to the helper directory (static functions, array, text and event_list)
- `legend_violent_decomposition_skill`, `legend_violent_decomposition_effect`, `perk_legend_violent_decomposition` - removed
- `legend_miasma_skill`, `perk_legend_miasma` - removed
- `legend_spawn_zombie_high_skill`, `legend_spawn_zombie_medium_skill`, `legend_spawn_zombie_low_skill` - removed
- `perk_legend_channeled_power` - removed

### Spawnlist

- `::Const.LegendMod.BoxMuller` moved to legends namespace `::Legends.BoxMuller`
- spawnlist functions were rewritten to make code clearer and easier to mod
- `::Const.World.Common.dynamicSelectTroop` removed, more granulated approach added with `::Legends.DynamicTroops.spawnFixed`, `::Legends.DynamicTroops.spawnGuards`, `::Legends.DynamicTroops.spawnDynamic` instead.
- `::Const.World.Common.buildDynamicTroopList` renamed to `::Legends.DynamicTroops.buildDynamicTroopList`
- `::Legends.DynamicTroops.Templates` is removed in favor of more robust system in `::Legends.DynamicTroops.FixedTemplates` and `::Legends.DynamicTroops.applyTemplates(...)`
- `::Const.World.Common.addHostileUnitsToCombat` moved to legends namespace `::Legends.DynamicTroops.addHostileUnitsToCombat`
