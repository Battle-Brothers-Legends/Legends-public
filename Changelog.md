20.1.0 - Name Pending

## Perks
- `Bard Tree` moved from magic to class
- `Faith Tree` moved from class to magic
- `Overwhelm` has been removed from trees
- `Relentless` - now reduces initiative build up from fatigue by 50% and grants `Overwhelm` on hit or miss
- `Swagger` - now increases armor with your resolve increasing by up to 30% depending on mood

## Items

### Weapons
**Banner** 
- gains the `Withdraw` skill which allows you to move an ally 1 tile back, has a range of 3 tiles when taking `Battlefield Control`

**Scythes**
- loses `Decapitate` and gains `Debilitate`


## For modders

- `starting_scenario` `getRosterTierCombat` and `m.RosterTierCombat` removed

### Spawnlist

- `::Const.LegendMod.BoxMuller` moved to legends namespace `::Legends.BoxMuller`
- spawnlist functions were rewritten to make code clearer and easier to mod
- `::Const.World.Common.dynamicSelectTroop` removed, more granulated approach added with `::Legends.DynamicTroops.spawnFixed`, `::Legends.DynamicTroops.spawnGuards`, `::Legends.DynamicTroops.spawnDynamic` instead.
- `::Const.World.Common.buildDynamicTroopList` renamed to `::Legends.DynamicTroops.buildDynamicTroopList`
- `::Legends.DynamicTroops.Templates` is removed in favor of more robust system in `::Legends.DynamicTroops.FixedTemplates` and `::Legends.DynamicTroops.applyTemplates(...)`
- `::Const.World.Common.addHostileUnitsToCombat` moved to legends namespace `::Legends.DynamicTroops.addHostileUnitsToCombat`
