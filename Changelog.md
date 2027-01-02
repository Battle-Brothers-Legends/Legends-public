20.1.0 - Beauty and the Beasts

## Origins

### Necromancer
- new origin replacing Master Necromancer
- play as a necromancer and hide your powers until you grow strong enough to raise a self-sufficient army that has no need of civilization

## Contracts
- New noble contract `Purge Infection` - purge an attached location overrun by the undead with the help of two paladins, and do not let the necromancer behind it escape the battle
- New noble contract `Eradicate Nest` - burn out a Webknecht nest ruled by a Webherrin and guarded by her strongest brood
- `Horror In The Woods` (spider abductions) reworked:
  - pays a small flat reward plus a larger bonus for every townsfolk brought back alive
  - both the 'Rush in' and 'Come back later' options and resulting fight have been reworked
  - if you bring every captive home then one of them offers to join the company

## Enemies
### Beasts
- Wurms are now immune to Insect Swarm
- New Webknecht variants: the Webkampfer is a larger and stronger Webknecht, the Webspringer leaps onto its prey to batter and knock it over, the Webjager webs from the back line and drags webbed prey out of formation, and the Webherrin spawns Webknecht Clusters around herself
- Roaming Webknecht packs no longer place a random number of eggs on the battlefield
- Beasts and Hexen can now spawn as champions
- Each champion beast rolls a champion effect and is named after it
- Champion beasts drop an Essence of their kind. Used on gear crafted from that beast it turns regular gear into its named version, or rerolls the stats of gear that is already named

### Occult
- Schrats are now immune to Insect Swarm

### Undead
- Ghosts, Skeletons and Zombies are now Immune to Insect Swarm
- Ancient Gladiators now have their own orientation icon
- Embalmed units have more variety, with a second body, three more heads and new bandage wraps

### Civilians
- Removed the Peasant Butcher, Blacksmith, Farmhand, Miner, Poacher, Squire, and Woodcutter enemies
- Witch Hunters no longer travel with peasant parties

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

### Armor
- `Mountain Armor` removed and replaced by the `Mountain Cloak`

## Mod Settings
- New `Skill Visuals` mod setting, off by default

## Bug Fixes
- zombie betrayers, knights and boss are now properly immune to taunt
- legendary contracts once again have 1% to spawn randomly without professions
- the sellsword rescued in `Scuttling Horrors` no longer has an unresolved `%their%` in their mood list
- `Hunting Redback Webknechts` now shares its survivor, old armor and reward text with `Scuttling Horrors`, so they follow the gender of the people in them
- fixed text errors in the offers of `Horror In The Woods` and `Hunting Redback Webknechts`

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

### For Modders

## Refactors/deletions:

Scripts in `scripts/items/legend_armor/named` now all follow the `legend_named_*` convention, and beast gear no longer sits in `legendary`:
- `legend_armor/legendary/legend_skin_armor` moved and renamed to `legend_armor/named/legend_named_skin_armor`
- `legend_armor/legendary/legend_armor_mountain_named` moved and renamed to `legend_armor/named/legend_named_mountain_armor`
- `legend_armor/legendary/legend_stollwurm_hauberk_armor` moved and renamed to `legend_armor/named/legend_named_stollwurm_hauberk_armor`
- `legend_armor/named/legend_lindwurm_scale_armor` renamed to `legend_armor/named/legend_named_lindwurm_scale_armor`
- `legend_armor/named/legend_armor_cloak_rich` renamed to `legend_armor/named/legend_named_cloak_rich`
- `legend_armor/named/legend_armor_named_tabard` renamed to `legend_armor/named/legend_named_tabard`
- `legend_armor/named/legend_armor_cloak_emperors` moved to `legend_armor/legendary/legend_armor_cloak_emperors`, it is now a legendary layer with fixed stats and inherits `legend_armor_upgrade`
- `legend_armor_mountain` and its named version are no longer flagged as `Legendary`
- `legend_armor/plate/legend_armor_mountain` and `legend_armor/named/legend_named_mountain_armor` removed, replaced by `legend_armor/cloak/legend_mountain_cloak` (`legend_armor.body.legend_mountain_cloak`) and `legend_armor/named/legend_named_mountain_cloak` (`legend_armor.body.legend_named_mountain_cloak`), the `mountain_armor_*` sprites and icons are replaced by `cloak_mountain_*`
- `::Legends.Armor.Named.legend_mountain_armor` keeps its ID but now gives the named cloak instead of a plate

- `::Legends.Armor.Legendary.legend_mountain_armor` moved to `::Legends.Armor.Named.legend_mountain_armor`, ID `legendary/legend_mountain_armor` is now `named/legend_mountain_armor`
- `::Legends.Armor.Legendary.legend_skin_armor` moved to `::Legends.Armor.Named.legend_skin_armor`, ID `legendary/legend_skin_armor` is now `named/legend_skin_armor`
- `::Legends.Armor.Legendary.lindwurm_armor` removed, use `::Legends.Armor.Named.lindwurm_armor`
- `::Legends.Helmet.Legendary.legend_mountain_helmet` moved to `::Legends.Helmet.Named.legend_mountain_helmet`, ID `legendary/legend_mountain_helmet` is now `named/legend_mountain_helmet`
- `::Legends.Helmet.Legendary.legend_skin_helmet`, `legend_stollwurm_helmet`, `legend_redback_helmet` and `legend_white_wolf_helmet` moved to `::Legends.Helmet.Named`, their IDs now start with `named/`

- helmet layers now support `InitiativeModifier`, and the helmet defs take an `"init"` value for it
- rock unhold sprites renamed from `bust_<biome>_rockhold_*` to `bust_unhold_rock_<biome>_*` (grass, swamp, winter), the unused `bust_unhold_rock_body_02`, `bust_unhold_rock_head_02` and `bust_unhold_rock_02_injured` set is removed
- trophies that mitigate night penalties use `m.NightMitigation` (in percent) instead of `m.NightMult`
- `firearms_resistance_skill` now applies to any ranged skill of a weapon with the `Firearm` weapon type, and its strength is set with `m.Mult`

- peasant enemies removed: `LegendPeasantButcher`, `LegendPeasantBlacksmith`, `LegendPeasantFarmhand`, `LegendPeasantMiner`, `LegendPeasantPoacher`, `LegendPeasantSquire` and `LegendPeasantWoodsman`
- `LegendPeasantMonk` renamed to `LegendMonk`. Its scripts are now `humans/legend_monk`
- `LegendPeasantMinstrel` renamed to `LegendMinstrel`. Its scripts are now `humans/legend_minstrel`
- `LegendPeasantWitchHunter` renamed to `LegendWitchHunter`. Its scripts are now `humans/legend_witchhunter`
- the Ancient Gladiator uses `ancient_gladiator_orientation` and the Escaped Gladiator `escaped_gladiator_orientation`, the old Embalmed orientation icons were removed
- mummy sprites renamed to the `bust_mummy_*` convention: `mummy_body_01` is `bust_mummy_body_01`, `mummy_dead` is `bust_mummy_body_01_dead`, `mummy_head_0N(_dead)` is `bust_mummy_head_0N(_dead)` and `mummy_bandage_0N(_damaged/_dead)` is `bust_mummy_head_bandage_0N(_damaged/_dead)`
- new mummy sprites: `bust_mummy_body_02` (with `_injured` and `_dead`), `bust_mummy_head_05` to `07` (with `_dead`, and a shared `bust_mummy_head_injured`), `bust_mummy_head_bandage_05` to `07` which fit the head of the same number, and `bust_mummy_body_bandage_01` to `03`
- `legend_mummy` rolls its corpse from the body sprite name plus `_dead`, and has an `injury_body` sprite
- Webknecht eggs are only placed in fights whose combat properties set `LegendSpiderEggs = true` (default `false` in `::Const.Tactical.CombatInfo`)
- new spawn lists `::Const.World.Spawn.LegendSpiderNest` (every Webknecht but the Webherrin) and `::Const.World.Spawn.LegendSpiderBrood` (her guard, without regular Webknechts)
- new effect `LegendCocooned`
