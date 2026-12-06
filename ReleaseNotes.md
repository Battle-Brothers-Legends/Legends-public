### Legend Mod Release Notes

# 20.0.0 - Professions & Protectors

## Mod Compatibility Patches
- added a patch for BD+ by Sato
- added a patch for OFF+ by Sato
- added a patch for Stronghold by TaroEld
- Users no longer need to use Settlement Prices, Settlement Situations, Clever Recruiter, Configurable Pause, EIMO, Find Legendary Maps, or More Save Slots (these features have all been built-in)

## Origins
### Legion
- Removed camera pan to monolith at the start of a legion run after the opening event
- Legate now has background text
- Legion now all have background art, thanks to the squishy and cute Narkh
- Implemented a unique weapon for legion via an event
- Rebalanced the terrain movement modifiers of all possible hires
- Fixes an issue for the Legate in the legion origin where the 'command' skill was capping AP at 4, rather than giving +4 AP
- Fixed an issue where if the player interacted or destroyed the black monolith as legion, the game would hang
- Fixed an issue where the legendary ram hammer for legion had its graphic occasionally apply to random named 2h hammers
- Legion now spawns on top of the attached location it's burning in the steppes (or plains if necessary)

**New camp contracts for Legion:**
- Hunt: nobles (medium-hard)
- Hunt: barbarians (medium-hard)
- Raid: farmstead (low-hard, depending on choices made mid-contract)
- Siege: nobles (very hard)
- Sack & destroy (hard-very hard)

### Necro Trio & Solo
- Shuffled possible backgrounds that could spawn as undead for the purposes of several events
- Most, if not all, necromancer events now decrease relationships with potential employers if the player accepts the rewards of said event(s)
- Summoner loses 1 melee defense talent, gets 2 hitpoint defense talents.
- Puppets shifted in behavior, now require 1 medicine per day to maintain and no food.
> Not maintaining your puppets (and by extension, all zombies in your roster) with medicine will cause them to take 5-20 nonlethal damage per day until medicine is replenished. This alert will show up in their mood tooltip.
- Starting puppet in necro trio now starts at level 2 as opposed to level 1.
- Master necromancer: +20% additional recruit/upkeep cost on most recruits removed.
- Master necromancer: relationship with nobles, peasant and city state factions increased from -50 to -20 on start.
- Master necromancer: starts with `Raise Undead`
> Partly a quick solution until we get more camp contracts made to fill in that early game isolation phase.
- Necro trio: +50% additional recruit/upkeep cost on most recruits lowered to +20%.

### Nomads
- You now earn 0.1 relationship with the nomad faction per day per southern fighter under your command
- Nomads can no longer get the following ambitions: make city states aware, win x arena fights, defeat holy war.
- Indebted are now factored into the southern roster for this origin, and earn the 'anchor' perk for free
- Indebted are now also pushed to Steppe towns as other nomads are
- (Roughly) doubled Nomad spawns in steppe towns
- City states are permanently hostile
- Nomads now start with 2 sturdy slings in their stash
- Nomads can now convert a slave into a Nomad, Muladi, or Blade Dancer via an event
- Nomads can now recruit nomads via a repeating event while in the desert
- New camp contract: Nomads raid caravan

### Anatomists
- new conqueror potion
- new demon alp potion
- new demon hound potion
- new fallen betrayer potion
- new greenwood schrat potion
- new hexe leader potion
- new necrosavant lord potion
- new orc behemoth potion
- new orc elite potion
- new redback potion
- new rock unhold potion
- new stollwurm potion
- new skin ghoul potion
- new white direwolf potion

- Anatomists can no longer be scared of the dark
- Anatomist origin has an additional chance of finding anatomists (~1 in 4 chance per refresh)

## Contracts ## 
- `Taking Action` now takes you to hunt in a location instead of roamers
> credit to Stukov

## Backgrounds

### Background stats
- Randomization has been restored
- Regular Brothers roll between:
> Hitpoints 50 - 60
> Bravery 30 - 40
> Stamina 90 - 100
> MeleeSkill 47 - 57
> RangedSkill 32 - 42
> MeleeDefense 0 - 5
> RangedDefense 0 - 5
> Initiative 100 - 110
- Legion brothers roll between:
> Hitpoints 40 - 50
> Bravery 90 - 100
> Stamina 50 - 65
> MeleeSkill 47 - 57
> RangedSkill 32 - 42
> MeleeDefense 3 - 8
> RangedDefense 5 - 10
> Initiative 95 - 105
- Puppet brothers roll between
> Hitpoints 65 - 75
> Bravery 90 - 100
> Stamina 90 - 100
> MeleeSkill 47 - 57
> RangedSkill 20 - 30
> MeleeDefense -5 - 0
> RangedDefense -6 - -1
> Initiative 65 - 75

### Donkeys
- donkeys and stables have been removed until we figure out what to do with them with the profession rework

### Crusaders
- can no longer be `Sureshot`

### Hedgeknight
- loses the basic background bonus but gains 1 more weapon tree and 1 more defense tree

### Oathtakers
- oathtakers stats aligned with vanilla with a bumped up initiative
- cannot roll hitpoints and ranged skill
- oathtakers get medium armour tree
- oathtakers can have up to 9 weapon trees
- gain Polearm, Shield, Mace, Hammer, Sword, Crossbow trees
- Hiring cost dropped from 350 to 150 in line with vanilla
- old oathtaker gets faith class tree

### Lindwurm Slayer
- stats aligned with vanilla with the exception of higher matk and ratk
- can roll up to 8 trait trees
- can roll up to 3 defensive trees

### Sellswords
- sellswords stats aligned with vanilla
- sellswords can have up to 9 weapon trees

### Shepherds
- gain `Bows` instead of `Cleaver` tree

### Adventurous Noble & Disowned Noble
- both backgrounds now has a ranged and melee version which can be both male and female

### Cannibal:
- Abridged some of the cannibal recruitment event
- New blueprint for sausages - 3 strange meat and 1 cooking spice
- Tweaked cannibal eats part of brother event to be much more forgiving

### Donkey
- donkey appetite and donkey body integrated into the background (no functional changes)

### Vala:
- can no longer roll ranged skill stars
- Vala's Warden will ignore charmed brothers in target acquisition

### Ranger
- renamed to warden

### Commanders
- assassin renamed to Master Assassin
- berserker renamed to Chosen Berserker
- peddler renamed to Merchant

### Gladiators
- every gladiator background (Gladiator, Gladiator Prizefighter, Old Gladiator, Legion Gladiator) now starts with 5 arena wins and the `Arena Fighter` trait, like the gladiators of the Gladiators origin

## Perks

### New Perks
- `Manipulative` - grants `Entice` and `Revolt`, replaces the perks as a single one
- `Near Death Experience` - Martyr Trait Tree
> Confers an experience point bonus based on Hitpoints lost and Injuries gained during combat. Gain 1 XP per Hitpoint and 10 per Injuries. Experience gain is reduced by 90% at level 12 and above.
> Hitpoint damage taken is reduced by 5% and Resolve is increased by 3 for each Injury you have up to a maximum of 30% and 15 achieved at 6 Injuries. Counts both regular and permanent Injuries.
- `Wide Swings` - Large Trait Tree
> Once per turn upon killing an enemy execute an attack of opportunity on an enemy on an adjacent tile for 50% damage.
- `Hammer the Gap` - Grants a stacking +5% to hit as long as you attack the same tile. The bonus is capped at 10%.
- `Underdog` - new perk sharing the vanilla name as that one has been renamed to `Ironside`
> increases hitchance by 10% each time an enemy misses you

### Perk Changes
- `Lithe` - now has ranged between 20 and 40
- `Deflection` - is now in the polearm tree and grants 3 Block when armed with a weapon
- `Staff Spins` - will now also do a follow up attack with a staff against adjacent targets
- `Magic Staff Mastery` - now also lowers the cost of `Draining Touch`, `Insect Swarm`, `Levitate`, `Miasma`, `Paralyze`, `Rust`, `Scry`, `Slumber`, `Stupefy`, `Summon Storm`, `Terrifying Visage` and `Wither`
> also increases the maximum range of every spell it covers by 1, not only `Magic Missile`
- `Summon Storm` - can now also be cast while holding a magic staff, not only with an empty main hand
- `Prisoner's rush` - no longer grants deathblow to regular daggers and a deathblow bonus, now grants a passive 20% armor penetration
- `Shield Bash` - `Shield Bash` and `Buckler Bash` now deals an additional 25% Damage, +50% Armor Damage and +10% Armor Penetration.
> `Knock Back`, `Hook` and `Repel` now have a 100% chance to apply `Knocked Over` against targets that are `Netted`, `Rooted` or `Webbed`.
- `Crossbow Mastery` - now increases armor penetration by 10% down from 20%
- `Ballistics` - now increases armor penetration for crossbows by 5% and an additional 15% if the target is 3 or less tiles away
> xbows got a bit overbuffed but this also nerfs goblins 
- `Strength in Numbers` - has been removed from enemies and players
- `Backstabber` - returns to vanilla effect of double surround bonuses
- `Underdog` - vanilla underdog has been renamed to `Ironside` and will do the vanilla effect of +5 surround mdef
- `Headhunter` - Hitting the head of a target will give you a guaranteed hit to the head with your next attack. Killing an enemy with a hit to the head will increase chance to hit the head and Damage on a hit to the head by +10% for each kill until the end of combat
- `Pugilist` - additionally each successful attack reduces the ap cost of `Kick` by 1 until the end of your turn. 
- `Reach Advantage` - stacks will now decay by 2 at the start of your turn instead of losing all of them
- `Promised Potential` - the bonus per star in attribute is now 3
- `Carnage` - no longer grants `Prepare Graze` and `Prepare Bleed`
- `Backswing` - new gfx to differentiate from feint
- `Anticipation` - removed for now
- `Ballistics` - no longer reduces hitchance penalty with tile traveled, instead deals an additional 2 damage per tile traveled
- `Wind Reader` - reduces hitchance penalty with tile traveled by 2%, gains the vanilla `Anticipation` effect, moved to tier 3
- `Night Raider` - will now also appear in the Devious trait tree
- `Prepared` - crossbows and firearms in your bags will be loaded at combat start; bombs and poisons cost 0 at the first turn of combat
- `Anticipation` - reduce damage taken by 1% for each point of Ranged Defense you have for the first few hits you take in combat
- `Return Favor` - If you're armed with a ranged weapon and a ranged attack misses you, gain a chance to fire back at your attacker. The chance is based on Ranged Defense. If you're armed with a shield and a melee attack is fully blocked, you will strike back with your shield.
- `Versatile` - now grants stacks which will increase damage by 10% damage for the opposite attack type, up to 3 stacks that can gradually be reduced
- `Rebound` - moved to tier 6
- `Overwhelm` - moved to tier 3
- `Lookout` - removed from Slings tree
- `Anchor` - moved to Slings from Bow to replace `Lookout`
- `Poisoner` - renamed from `Poison Mastery`, moved to tier 5, now increases the number of attacks on poison coats, active removed
- `Chain Lightning` - reworked graphical effects, executes faster, is now inversely affected by height difference, doesn't get blocked by cover anymore
- `Sword Mastery` - riposte dual wielding bonus now works with all weapons, instead of granting 5% additional hitchance with swords will now grant 3 block for each sword equipped, 8 for 2h swords
- `Horrify` - moved to tier 3 (illusionist)
- `Stun` - moved to tier 6 (illusionist)
- `Shields Up!` - moved to tier 5 (commander)
- `Incoming!` - moved to tier 5 (archer commander)
- `Extended Aura` - moved to tier 4 (zombie summoning)
- `Fashion Body` - moved to tier 3 (zombie summoning)
- `Bloodbath` - moved to tier 6 (vampire)
- `Night Raider` - no longer grants +1 vision at night (the perk still nullifies the night penalty to vision). Taking the perk will now remove the Nyctophobia and Night Blindness traits if present
- `Terrifying Visage`  - had Horrify's active moved to it, now properly uses horror
- `Lone Wolf` - bonus to movement reworked into a single free move if starting engaged (once per turn)
- `Cacophony` - added new sounds
- `Recover` - the active now automatically ends the bros turn
- `Net Mastery` - gains the Melee Defense bonus that used to be on Net Repair, loses Break Free / Break Ally Free bonuses
- `Freedom of Movement` - gains Break Free / Break Free Ally bonuses that used to be on Net Mastery
- `Clarity` - the 10% armor ignore now always applies and no longer doubles with potions, and the perk grants immunity to being Dazed or Taunted
- `Fury` and `Heightened Senses` get 25% of the regular effect on four tile distance, similarly to `Disharmony`

### Removed Perks
- `Bags and Belts` - effect moved to the Balanced Rucksack consumable, removed from non-donkey player characters
- `Lookout` - effect moved to a profession
- `Skillful Stacking` - effect moved to a profession
- `Efficient Packing` - effect moved to a profession
- `Ammo Binding` - effect moved to a profession
- `Ammo Bundles` - effect moved to a profession
- `Medical Packages` - effect moved to a profession
- `Medical Ingredients` - effect moved to a profession
- `Tools Drawers` - effect moved to a profession
- `Tools Spares` - effect moved to a profession
- `Convincing Proposals` - effect moved to a profession
- `Trustworthy Demeanour` - effect moved to a profession
- `Off-book Deal` - effect moved to a profession
- `Inventor Prosthetics` - effect moved to a profession
- `Gatherer` - effect moved to a profession
- `Potion Brewer` - effect moved to a profession
- `Meal Preparation` - effect moved to a profession
- `Alcohol Brewing` - effect moved to a profession
- `Hippology` - effect moved to a profession
- `Camp Cook` - effect moved to a profession
- `Dog Breeder` - effect moved to a profession
- `Paymaster` - effect moved to a profession
- `Quartermaster` - effect moved to a profession
- `Interpretation` - effect moved to a profession
- `Scholar` - effect moved to a profession
- `Herbcraft` - effect moved to a profession
- `Woodworking` - effect moved to a profession
- `Ore Hunter` - effect moved to a profession
- `Wheel Maintenance` - effect moved to a profession
- `Whip Them In Shape` - effect moved to a profession
- `Net Repair` - effect moved to a profession
- `Master Trainer` - removed
- `Greed` - removed
- `Pacifist` - removed

## Professions
- introduced a new system connecting the camping system to brothers - profession tree
- the tree is accessible via character screen, next to the perk tree
- uses separate points, independent to regular perks and conveys bonuses for the whole company
- profession points are earned from profession experience instead of character levels
- profession experience is gained every hour by brothers assigned to a camp station, at full speed while camping and 10% otherwise
- each brother at a station adds 100% plus their working speed for it, the total is then split evenly between them
- `Scholar` (Profession version) - grants 20% more profession experience
- injured brothers at a dangerous station only gain 20% of their profession experience
- the profession tab shows the camp assignment of the brother and his working speed at each camp station
- favoured enemy professions show a bar with the experience towards the next point of their bonus
- you start with a very basic tree and gradually unlock more perks down the tree
- certain perks will be locked unless of a certain background and certain perks will be unlocked on some of the backgrounds
- `Hippology` is removed from the tree for now
- `Dog Breeder` - animals unleashed in battle have 20% more hitpoints, and an unleashed animal that is downed without a fatality has a chance to survive the battle
- `One Man's Trash` - new profession after `Scrapping`, salvaging needs 20% less durability for each tool, plus 5% for every extra brother with it, up to 40%

## Effects
- `Redback Poison` - will now apply varying effects for each turn afflicted, first turn Baffled, second turn Dazed, third turn Stunned
> does 10 damage per turn

## Traits
- `Lucky` - now additionally gives 10% chance to reroll a missed attack
- `Mad` - now has a chance to shift his morale up or down at the start of each turn in combat, cannot become fleeing from this effect but can rally from fleeing
- `Deathwish` - now additionally increases damage done with up to 25% based on missing hitpoints with the maximum bonus achieved at 40% remaining hitpoints
- `Bloodthirsty` - now heals 2 hp if you kill an enemy with a fatality
- `Sure Footed` - now additionally gives 3 Block
- `Huge` - now additionally gives 2 Block

## Items
- weight and maximum fatigue uniformly renamed as "Fatigue Weight Penalty" across different wearable items; no functional changes
- swords now give 5 Block in the main hand instead of the chance to hit modifiers of `Slash`, `Gash`, `Overhead Strike`, `Split`, `Swing` and `Lunge`. With their mastery it is 10 Block, or 15 for two-handed swords
- bandages now replenish up to 10 HP (only fresh wounds)

### Instruments
- `Named Lute` can now roll additional `Song of Life` healing or `War Chant` recovery
- `Named Lute` has a chance to appear in marketplaces of settlements with a tavern
- `War chant` and `Song of Life` will now work on subsequent applications but will only apply 50% of the bonus down to a minimum of 1
- `Martial March` will now attempt to rally on subsequent applications with a bonus of the user's resolve
- `Song of Life` can now only heal damage received in this fight

### Quivers
- quiver recipes have been revamped and the prices adjusted

### Armors
- added Segmented Breastplate
- added Nomad Mail
- separated Horn Plate Upgrade (L5) into Kraken Shoulderplates (L5) and Horn Plate (L1)
- fixes and recolors of existing armor
- plate_full_greaves_named and plate_full_greaves_painted merged into a single item
- Vala Cloak changed into L4, Vala now always starts with Vala Dress and Vala Cloak equipped

### Helmets
- added 5 more variations of Face Mask, art by Ivan
- `Mountain Helm` and `Demon Alp Helm` are now full helmets of four layers (hood, helm, top and vanity) with new art, the craft makes the whole helmet and the effect sits on the vanity layer, art by Misha
- `Jester's Hat` - no longer grants Taunt or lowers Melee Defense when surrounded, it now only makes enemies 80% more likely to attack the wearer (was 20%)

### Weapons
**Billhooks**
- `Hook` now deals damage and additional damage against targets that are rooted

**Pikes**
- `Repel` now deals damage and additional damage against targets that are rooted

**One Handed Axes**
- `Cull` - an expensive attack that is effective against fleeing and wavering enemies
> Has 30% more damage, 20% more penetration and 20% more chance to hit against enemies that are fleeing, has a 20% more damage, 10% more penetration and 10% more hitchance against enemies that are fleeing 

**Staves**
- `Gnarled Staff` - removed
- `Riposte` is now available to all staves

**Flails**
- with the new Block mechanic flail skills have an innate 25% ignore of shield Block except for `Thresh` which has 0 and `Cascade` + `Hail` which have 50% base
> increased to a total of 50% with the mastery, 25% `Thresh`, 75% `Hail` + `Cascade`

**1h Slings**
- `Sling Stone` ignores 25% of shield Block and 50% with mastery 

**Crossbows**
- `Improvised Strike` - now has a 25(50 with mastery) chance to daze OR stagger on body shot and will always stun on headshot, down from just slapping all 3 debuffs on a headshot

**War Bow, Named War Bow, Hunting Bow**
- gain `Full Draw` and `Mark Target`
> `Mark Target` can now be used on any enemy the character can see, up from a range of 4, but has just 1(2 with mastery) uses per turn
> Full draw has a base 50% armor penetration, 9 max range and 3 min range, 50% block bypass, an extra 30% damage but costs 9 ap without mastery
> mastery boosts armor penetration by 10%, block bypass by 50% and range by 1
> additionally it's a delayed fire skill that will only do damage on the start of your next turn or after wait with mastery
- art adjustments for war bow because the vanilla one was too small

**Wonky Bow, Composite Bow, Short Bow**
- are now 6 range weapons
- they gain `Volley` in their toolkit
- art adjustments for composite bow because the vanilla one was too big

**Masterwork Bow**
- now has 8 range
- gains `Volley`, `Full Draw` and `Mark Target`


**Backup throwing skills**
- now separated from throw javelin/throw axe in the code to avoid errors when dual wielding thrown weapon and item of the same type

**New Weapons**
- Heavy Rusty Battleaxe - new barbarian bardiche
- Named Heavy Rusty Battleaxe - named version

**Daze Bomb**
- will now stun if the target is already dazed

**Throwing**
- `Piercing Javelin` - if the attack is successful also attack the target behind them for 75% damage
> 5 ap, 20 fat
- `Throwing Spear` - is now a tool and sits in offhand

**Daggers**
- all daggers now have a bit of weight for dual wield balancing
- `Redback Dagger` - its poison now works like the bite of a Redback Spider, as the status effects are part of redback poison itself. This also goes for every other source of redback poison

**Puncture Daggers**
- `Backstab` - replaces `Stab` on puncture daggers
> additional 5% damage and 3% armor penetration based on surround count
- `Puncture` - unchanged
- `Throw Dagger` - unchanged

**Qatal Daggers**
- `Stab` - will attack an additional time if under the effect of smoke
- `Deathblow` - unchanged
- `Gut`
> attacks repeatedly the body of the enemy depending on how many injuries they have

**Katar Dagger**
- damage reduced to 25-40, armor damage lowered to 70%

**Obsidian Dagger**
- `Backstab`
> additional 5% damage and 3% armor penetration based on surround count
> will attack an additional time if under the effect of smoke
- `Deathblow` - unchanged
- `Gut`
> attacks repeatedly the body of the enemy depending on how many injuries they have

**Militia Glaive**
- damage reduced by 5 down to 40-50

**2h Cleavers**
- `Hew` - 70% base for each attack, 80% when specialized
- `Harvest` - now is a single target damage ability which costs 6 action points and does 20% damage
> an additional 20% damage is inflicted per injury on the target
> killing the target will refund the ability's action point cost 
- `Exsanguinate` - additionally instantly triggers all damaging poisons and bleeds on the target

**Limp Lopper, Crypt Cleaver and Great Khopesh**
- `Exsanguinate` is replaced with `Decapitate`
> `Decapitate` additionally increases head hit chance depending on how wounded the target is

**1h Cleavers**
- `Cleave` - unchanged
- `Decapitate` - unchanged
- `Debilitate` - a successful strike will apply `Debilitated`
> 4 ap, 20 fat, 50% damage

**Whips**
- `Whip` - ap cost is reduced to 3
- `Disarm` - unchanged
- `Debilitate` - a successful strike will apply `Debilitated`
> 4 ap, 20 fat, 50% damage, 3 range

**Bardiche**
- no longer has `Swing`

**Named 2h Swords and staves**
- can now roll 8-15 block
- `Vala Named Staff` now has 15 block by default

**Named 1h Swords**
- can now roll 4-8 block

**Flamberge**
- can now roll 8-15 block and chance to apply bleed

**Estoc**
- `Perforate` - You have a chance to attack up to 1(3 with mastery) additional times based on the initiative difference between you and your target. The chance for each attack to be executed is rolled independently in increments of 100.
- Named varieties have a chance to roll additional initiative like Fencing Swords

**1h Shamshir and 1h scimitar**
- `Slash` is now `Flowing Slash`
> has a 10 (20 with mastery) % to reroll the attack
- `Gash` - unchanged
- `Debilitate`

**1h ancient swords**
- `Slash`
- `Gut`
> replaces riposte
- `Halfsword`

**1h maces**
- `Bash`
- `Knock Out`
- `Return Favor` - now has 25% (75% with mastery) to stun or else apply daze if you get missed by a melee attack

### Shields
- Shields now have an innate new block system which works as follows: After damage calculations on attacker side (ie Killing Frenzy) and before damage calculations on defender side (Battleforged, Nimble, Lithe) subtract the damage done based on the block value of the shield, relevant perks, effects and items.
- Shields now also have an innate minimum and maximum value which is applied to skills like `Buckler Bash` and `Knock Back`
- Shield damage has been slightly redone - you will now deal 10% of your armor damage as shield damage when you hit the shield, unless using split shield
- `Knock Back` - renamed to `Shield Bash`, now always does damage and can knock back on your turn, will deal additional damage against targets that are rooted
- `Fortify` - removed
- `Safeguard` - now transfers your block value to an ally until the start of your next turn
- `Buckler Effect` - now grants 5% of Initiative as Defense and Block
- `Staggered` will now also reduce block value by 50%
- `Webbed`, `Netted` and `Rooted` now also reduce block value by 50%
- `Distracted` now also reduces block value by 35%
- Attacks whose damage all ignores armor, such as `Puncture` or an attack that `Flourish` lets through, have a chance to pierce Block (based on the Block value)

### Regular Shields
- Shields in general no longer reduce ranged Damage Taken
- Coffin Shield - now has 15 Mdef, 20 Rdef, 36 condition, 13 Block, 10-20 Damage
> classified as a tower shield and gains `Shieldwall` and `Safeguard`
> additionally reduces ranged Damage taken by 15%
- Ancient Tower Shield - now has 25 Mdef, 20 Rdef, 48 condition, 15 Block, 10-20 Damage
> classified as a tower shield and gains `Shieldwall` and `Safeguard`
- Tower Shield - now has 20 Weight, 15 Block, 10-20 Damage
> classified as a tower shield and gains `Shieldwall` and `Safeguard`
- Ancient Southern Tower (Mummy) Shield - now has 20 Weight, 13 Block, 10-20 Damage
> classified as a tower shield and gains `Shieldwall` and `Safeguard`
> additionally reduces ranged Damage taken by 30%
- Auxiliary Shield - now has 8 Block, 10-25 Damage
- Buckler Shield - now has 5 Block, 5-10 Damage
- Wooden Skirmisher (Goblin) Shield - now has 4 Mdef, 8 Rdef, 14 condition, 4 Block, 5-10 Damage
> classified as a buckler and gains `Buckler Bash` and `Buckler Effect`
- Reinforced Skirmisher (Goblin) Shield - now has 5 Mdef, 10 Rdef, 18 condition, 5 Block, 5-10 Damage
> classified as a buckler and gains `Buckler Bash` and `Buckler Effect`
- Ancient Southern (Mummy) Shield - 6 Block, 5-10 Damage, 18 Condition
> classified as a buckler and gains `Buckler Bash` and `Buckler Effect`

- Heater Shield - now has 10 Block, 15-30 Damage
- Kite Shield - now has 10 Block, 10-25 Damage
> additionally reduces ranged Damage taken by 30%
- Orc Light Shield - now has 8 Block, 10-25 Damage, 24 Condition
> additionally reduces ranged Damage taken by 15%
- Orc Heavy Shield - now has 15 Block, 100 Condition and 15-30 damage
- Sipar - now has 15 Block, 10-25 Damage
- Adarga - now has 13 Block, 10-25 Damage
> additionally reduces ranged Damage taken by 15%
- Wooden Shield - now has 10 Block, 10-25 Damage
- Old Wooden Shield - now has 10 Block, 10-25 Damage

### Special Shields
- Gilder's Embrace - now has 25 block and 15-30 Damage
- Named Bandit Heater/Named Undead Heater - now has 10 block, 15-30 Damage
- Named Bandit Kite/Named Dragon Shield/Named Undead Kite - now has 20 Block, 10-25 Damage
> additionally reduces ranged Damage taken by 30%
- Named Buckler - now has 5 Block, 5-10 Damage
- Named Fullmetal Heater - now has 13 Block, 20-35 Damage
- Named Golden Round shield/Named Sipar - now has 15 Block, 10-25 Damage
- Named Lindwurm Shield - now has 25 Mdef, 25 Rdef, 13 Block, 10-25 Damage
> on enemy striking the shield will apply lindwurm acid to attacker
- Named Orc Heavy Shield - now has 15 Block, 100 Condition and 15-30 damage
- Named Wing Shield/Named Rider on Horse Shield - now has 50 Condition, 13 Block, 15-30 Damage
- Named Pavise Shield - now has 25 Mdef, 25 Rdef, 20 weight, 96 Condition, 15 Block, 10-25 Damage
> classified as a tower shield and gains `Shieldwall` and `Safeguard`
- Schrat Shield - now has 20 Mdef, 17 Rdef, 8 Weight, 48 Condition, 13 Block, 10-25 Damage
> once per battle regrow itself to full upon destruction
- Greenwood Schrat Shield - now has 30 Mdef, 25 Rdef, 10 Weight, 72 Condition, 13 Block, 10-25 Damage
> twice per battle regrow itself to full upon destruction

### Named Shield Changes
- shields can now roll damage and block
- because the amount of rollable attributes has been increased, named shields now always roll fatigue

### Consumables
- `Berserker Mushrooms` - if the character has berserker rage it'll grant 5 points of rage at turn start
- poisons are now refillable and use the ammo system
- bandages are now refillable and use the ammo system (but cost medicine)
- added redback poison vials and blueprints

### Runes
- rune effect values were redone slightly, so they all follow the same rules now
- this means that upgraded tent produces up to 1.5 more powerful effects than not upgraded uniformly (rounded)
- affected runes are: endurance, radiance, durability, blazing (slight changes)

### Blueprints
- new `Sipar Shield` blueprint from 1 iron ingot
- new Metalworking blueprints to smelt 4 `Gold Ore`, `Silver Ore` or `Iron Ore` into 1 of their ingots
- `Tower Shield` blueprint now costs 2 quality wood and 1 iron ingot
- blueprints are now sorted via profession, then actual crafted item type
- blueprint previews and items crafted now default to the 1st variant for clarity

### Misc
- `Balanced Rucksack` - usable item sold around marketplaces which adds 2 extra bag slots to a mercenary
- Masterwork tools cost from 750 to 1250.
- Masterwork metal cost from 1450 to 2900.
- Masterwork fabric cost from 950 to 1140.
- Quality Wood cost increased from 180 to 220.
- Raw Wood cost increased from 40 to 60.
- added more trade items to support the expanded gathering system
- Legendary Maps no longer drop when all Legendary Locations have been cleared

## Enemies
- champions now have the `Clarity` perk, as do the `Ijirok`, the `Kraken`, the `Lich`, the `Conqueror`, the `Grand Diviner` and the `Mummy Queen`. They can no longer be Dazed or Taunted
### Dynamic Troops Day To Skip
- `Dynamic Troops Day To Skip` in the start campaign settings has now been disabled, enemies of varying difficulty will naturally appear as your company becomes stronger
- far away camps will now provide a bigger challenge

### Ancient Undead
- `Polearm Mastery` is now granted at day 30 instead of 100
- `Shield Mastery` is now granted at day 60

### Orcs
- `Orc Elite` - now have `Charge`

### Goblins
- `Goblin Berserkers` are now called `Goblin Fiends` and have new art from Ivan

### Beasts
- revamped art for `Demon Alp` from Misha
- revamped art for `Rock Unhold`, with a look for each of plains, swamp and snow from Misha
- `Rock Unhold` - no longer roam as a party of their own, one or two can now join large parties of regular, bog, and frost unholds
- `Rock Unhold` hunting contract - the pack takes the look of the region the contract comes from
- `Redback Spider` - redback poison now lasts 3 turns and deals 10 damage each turn. It leaves the victim Dazed on the first turn, Staggered on the second and Stunned on the third, instead of stunning on every bite. A new dose makes it last its full time again without starting over. Resilient victims are only ever Dazed and are rid of it after a turn, Ailing ones are one step ahead and suffer it a turn longer
- `Schrat` shield gains 10 block
- `Greenwood Schrat` shield gains 15 block but now has 30 Melee Defense and Ranged Defense down from 40, condition is down to 64 from 128
- `Hexe Coven Leader` - can now be champions and can drop named gnarly staves
- `Hexe` - now always have a `Gnarly Staff`
- both `Hexe` and `Hexe Coven Leader` had their Wither ai tweaked, making the spell more likely to cast when approached as well as being a smarter with targeting and reapplying
- `Spider Cluster` - small spiders no longer exert zones of control, you can move freely around them
- `Rock Unholds` - now receive only 75% of damage from cutting and piercing attacks and 50% from fire
- `Lindwurms and Stollwurms` - now receive 120% damage from piercing down from 130%

### Bandits
- `Bandit Executioner` - new enemy that will appear in bandit comps, dressed to impress and armed with cleavers - including the new executioner sword
- `Peasant Blacksmith` - removed from comps
- `Peasant Butcher` - removed from comps
- `Peasant Woodsman` - removed from comps
- `Peasant Miner` - removed from comps
- `Peasant Farmhand` - removed from comps
- `Peasant Poacher` - removed from comps
- `Peasant Squire` - removed from comps
- `Peasant Witchhunter` - removed from comps
- Estoc removed from `Robber Barron` and `Bandit Leader`
- Added dagger mastery to `Swordmasters` and `Fencers` for the purposes of vanilla estoc compatibility

### Beasts
- Nachzehrers and Skin Ghouls are once again vulnerable to poisons

### Nomads
- `Escaped Gladiator` - new enemy that will appear in nomad comps, more or less will feel familiar to regular Gladiators you meet in arena, but they aren't dressed like they're putting on a show
> `Lithe` will replace `Nimble` vs regular gladiators

### City States
- `Gladiators` - gain `Net Casting`, `Net Mastery`, additionally gain `Alert` and `Lone Wolf` on Legendary

### Barbarians
- `Barbarian Reavers` and `Barbarian Pillagers` now show up in smaller groups, roaming warbands are no longer only `Thralls` and `Warhounds` for most of the early game
- roaming barbarian warbands are slightly larger
- `Barbarian Chosen` and `Barbarian Bloodletters` need a slightly larger group before they show up
- `Barbarian Drummers` gain `Entrancing Song` after day 30

### Zombies
- gain Immune to Taunt

## Ambitions
- New ambition: make city states aware (triggers at 800 renown or more).
- Updated the 'allied nobles' ambition to give the player a randomly chosen named weapon (11 possibilities) upon ambition completion.
- Updated 'roster of six' ambition to give an item payout of food supplies to ease that sharp shift more difficult origins experience from this milestone expansion.

## Events
- Implemented a game-wide check that prohibits donkeys, undead ('untalkables') and skeletons ('origin-locked') from interacting in events unless SPECIFICALLY mentioned.
- added a new town encounter during drought
- added a new event requiring a well read person
- added a new event involving the Golden Goose
- Added an event involving a sighthound
- Added an event involving a northern warhound
- Removed moral rep. hit from children crusade event
- Two brave and/or fearless trait bros can now cure another bro of their fear of the dark trait
- Added puppet interacting with anatomist
- Added an event to necro both origins to convert a cultist to a puppet
- Added event between anatomist and alchemist
- Added an event between surgeon and anatomist
- Resurrect stronger variant of undead (cyclical) - necro origins only
- Resurrect a knight as undead (semi-unique, rare) - necro origins only
- Puppets in a town cause trouble - necro origins only
- Necromancer(s) run into a witchhunter patrol - necro origins only
- Visit nomad tents location(s) with detailed interactions - Nomads origin only
- Deathspiral (generic) - legion only
- Trenches (generic) - legion only
- Training (cyclical) - legion only
- Crypt (unique) - legion only
- added an event requiring a wolf to be equipped

## Retinue
- removed all current retinues
- purchasable camp upgrades became the new retinues with gorgeous art by Misha
- no renown requirements anymore, just a bunch of gold

## Camping
- made most dialogs shorter
- the commanders tent lists its tents four in a row and is taller on screens that are high enough, so all of them are visible without scrolling
- brothers can be dragged onto a tent in the commanders tent to assign them to it. A left click or drag assigns the Primary task and a right click or drag the Secondary task, and camping presets store both
- brothers can be given a Secondary task in the commanders tent which they move on to if their Primary task has nothing left to do, or while they are injured and the Primary task is dangerous, and rest when neither has work for them
- a brother shows his Primary task as the large flag and his Secondary task as a small one, tents list how many brothers have them as a Secondary task, and the flag of a task that is not being worked at right now is dimmed while camping
- ammunition is fletched hour by hour, so fletchers that join or leave during a camp only count for the hours they worked
- the mood bonus for resting goes by the hours a brother has rested during the camp (8, 12 and 16) instead of by the length of the camp and who is resting when it ends
- brothers training, scouting or gathering can get hurt during any hour of the camp instead of only when it ends, with the same chances over a whole camp
- the hourly camping text lists the brothers that moved between their tasks and those that got hurt in that hour
- hunters tent removed
- crafting system has been overhauled
- cooking tent (station) added
- cleaned up cooking and enchanting ui
- cooking and enchanting now work similarly to regular crafting (allows crafting forever and preselecting recipes)
- most crafting and cooking recipes now require professions
- professions affect the crafting process
- crafted item types reassigned in some cases to make it more intuitive
- small visual reorganization to make the stations easier to click
- right click tents to open the correct list in commander's tent
- painter tent allows painting the shoulder layer
- upgraded scouting has been improved and allows the party to scout for locations while camping (but not while escorting)
- gathering and scouting can injure/exhaust bros similarly to training
- injured bros now work at dangerous stations (gathering, scouting, training) at 20% efficiency instead of being unable to work
- healing tent gains intensive treatment of hitpoints at the cost of medicine when upgraded
- scout tent now always produces a scouting message
- gathering now incorporates hunting and has been overhauled
- gathering now allows the company to collect more types of materials
- it is now possible to restrict the types of materials to gather
- crafting dialog is now filtered by profession, recipes that aren't using the new def system are assigned "Other" automatically
- blueprints are no longer typed, instead default sorting defaults to the item type of the crafted item

## New Campaign
- changed the labels so the functions are easier to understand
- replaced the water connectivity and landmass settings with a unified water slider
- generated maps should be more consistent with the chosen setting and generate much quicker in some cases
- added a bridging function to map generation to ensure connections between bigger islands and continents and the mainland
- cleaned up the option dialogs
- large mining villages now have a temple next to their tavern and either an armorsmith or a weaponsmith, instead of the same buildings as a medium one
- large swamp forts now have a training hall
- large steppe villages now have a black market

## Gender settings and changes
- added a mod setting allowing the player to choose the gender of the commander avatar
- added a mod setting allowing the player to choose % of female characters
- added a mod setting allowing the player to choose % of enemy female characters
- some backgrounds received female counterparts: Fisher, Shepherd, Vagabond, Inventor, Brawler, Widow, Caravan Hand, Miner, Servant (southern), Juggler
- fixed a bunch of remaining gender issues

## Noble Houses
- introduced 40 new traits into the noble house trait system
- expanded the number of mottos available to noble houses
- added noble house traits to units and towns belonging to noble houses
- modified the faction window to include traits
- added short description to noble house traits available upon mouseover in faction window

## Quality of life
- added speed settings to combat and world expanding on vanilla systems
> use 1-4 in the World, F1-F4 in combat to change the speed
> alternatively use the buttons on the top of the respective screens
> buttons are fully functional during caravan and camp activities
> the combat speed you pick now carries over to the next battle and to later sessions
- added expanded settlement situation tooltips to support new situations natively
> settlement situations displayed similarly to a popular mod
> new modifiers are supported
- added pause options in Legends General mod settings tab
> pause on events, ambitions and encounters
> pause on new dawn while camping (when town buildings become usable after a night)
> pause on new day (when contracts etc. reset)
> pause on entity discovered
> pause on movement stop
> resume on setting new destination / path
- added an option to show the average stat potential directly on statistic bars
> shows average values at a glance (min/max ranges are still visible on mouseovering the bros background)
- added an option to show the named item enhanced stat potential on tooltips
> shows the value range for enhanced rolls only
- added an option to show the recruit stat potential while recruiting
> shows the min and max value recruits can roll with
> improvements tied into the profession system
- added inventory management toggle on items
> allows setting the item type to be marked for sale, autorepair and sale, autorepair, autosalvage
> the setting is completely optional
> marked items can be sold with a single click in shops and new items acquired will respect these flags
> newly acquired items with flags will automatically start be added to repair/salvage queue
> broken items set to autosalvage are scrapped for 1 tool each while the Salvage Tent is working
> flags are now visible in shop and loot screens
> quickly loot items based on current value (new button; ignores legendary, named, quest, food)
> quickly loot items based on potential value, also sorts and layers/unlayers items to maximize value
> looting supplies (money, tools, ammo, medicine) now automatically consumes them adding to the company totals
> combine items to save inventory space with a single click with respect to automation state
- sped up inventory load times by loading items in batches
- added a simple perk planning system
> 3 states
> shows the level needed to acquire the build
> shows the number of optional perks picked
- added a visual to display the number of books and scrolls read/available
- books/scrolls will now show a tooltip in shops and other screens based on last selected bro (with name)
- Lone wolf equipment will now self-equip on game start as opposed to being in the stash
- clarified rotten flesh tooltip
- clarified the tools usage tooltip.
- background details can now be found in the projects github wiki (https://github.com/Battle-Brothers-Legends/Legends-public/wiki/Backgrounds)
- world economy campaign option is now always on; option removed from new campaign settings
- damage over time effects now always give xp on kills; option removed from new campaign settings
- distance scaling is now always on; option removed from new campaign settings
- distance scaling now affects aggressive groups in a reduced manner in early game (defender groups remain unchanged)
- recruit scaling now always off; option removed from new campaign settings - recruitment progression now reflected in professions
- brothers that weren't with the company for at least 1 day can no longer get compensated while dismissing
- tooltips in the character screen now compare armor layers with the currently selected character's equipped layer
> if the selected item is a base armor (no layers attached), the tooltip will compare against the currently equipped base armor (as if no layers are attached)
> if the selected item is an armor set (base armor with at least 1 layer attached), the tooltip will compare against the entire currently equipped armor set
> added a tooltip listener that regenerates tooltips on brother switch (A/D) for easier item comparison
- buckler bash skill now uses the buckler bash overlay in battle (the icon that plays over the character's head) instead of mace overlay
- added a functionality allowing various weapon swapping with 1h weapons with tooltips
- divided and reorganized the starting scenarios thematically; slowed scrolling speed so its easier to navigate
- nets now return to their previous slots after throwing
- prayer of hope and prayer of faith effects now have their respective mini icons (the ones that appear above the character in battle)
- fatality chances can now be hidden if they are clogging your skill tooltips
- reworked on actor hover tooltips to allow dynamic combat descriptions
- changed the way immunities are displayed on enemy tooltip, expanded the list of displayed immunities
- enemy tooltips reworked to include turns left, non-stacking effect stacks
- the background tooltip in the hiring screen now lists the background's special effects (e.g. Witchhunter, Swordmaster, Oathtaker) under `Background Effects`
- added skill icons to weapons and shields
- added simple values to stats in character screen on mouseover
- the character screen shows Block in place of the effectiveness against armor
- item tooltips now list what the item can be crafted into, which replaces the `Items and Recipes` mod
> can be turned off with `Show Crafting Uses` in the Legends Tooltips mod settings tab
- replaced 5 different filter buttons in the character screen with a single one that cycles through the 5
- redesigned the advanced armor filtering to better fit the game's graphical style
- added a new option under Logging - Condensed Logging
> removes all newlines in the combat log

## Bug Fixes
- black market in town screens can now be highlighted on mouseover
- various text fixes
- graphical/ui fixes
- bros can now use the basic training options until level 12 in town training halls instead of 11
- fixed settlement situations applying twice
- improved stability
- assassinate no longer grants more damage than the tooltip indicates
- dog and bag item functionality and tooltip fixes
- fixed hover boxes on camp objects
- fixed travelling bard
- fixed tips button in camp screen overflowing the log
- fixed encounter event issues
- donkeys can no longer use tools
- fixed daze bomb stun
- fixed window opening related ui bugs
- various scenario fixes
- players aren't required to have a brother on the first two rows anymore
- brothers will be deployed on three rows properly during edge deployment
- fixed intensive training preferring ranged defense as a trained stat
- fixed hurt brothers being counted towards training modifier
- fixed encounters in towns sometimes being inconsistent
- Meistersanger now states it needs an instrument equipped to use in the perk desc
- fixed the spawning mechanism (dogs, bears, zombies, etc.) to always be 'animals' for the purposes of preserving lone wolf activation and not absorbing xp in battle.
- fixed gauntlets penetration stat not being used
- fixed hand to hand not being  modified by damage
- fixed a few issues with moving weapons in and out of bags in combat
- fixed Lorekeeper's headpiece
- Swapped graveyard & crypts to mass graves and sunken castles for legion 'defend x' camp contracts as crypts & graveyards could shuffle zombies in which caused the player to get attacked by a sally or scout force
- fixed holy flame sometimes not awarding kills properly
- fixed miasma, fire bombs, firefield, fire rune not awarding kills properly
- fixed prepare to bleed bugs
- fixed grazes not awarding kills for kills properly
- fixed rounding errors making too many settlements appear on the map under certain campaign settings
- getting attacked while camping now shows the finished camping dialog before combat
- white wolves can now sometimes roam the steppes
- stollwurms can now sometimes roam the plains
- greenwood schrats can now sometimes roam the farmland
- fixed a bug with undead ambushers and roamers clogging actions in the inquisition scenario
- fixed distance scaling erroneously not affecting orc defender parties
- fixed distance scaling erroneously not affecting undead roamer parties
- fixed serpents erroneously preferring snowy areas 
- fixed goblin ambushers not getting the sufficient boost during greenskin invasion on legendary difficulty
- fix firefield not applying the same number of fire hits when recasting on the squares that are already aflame
- female southern backgrounds will use Bint instead of Ibn as last name now
- fixed mummies head armor showing empty bars and incorrect maximum values
- fixed athletic sometimes using a different path than the calculated one
- fixed escorting not restricting certain camping activities; expanded the number of available ones so only gathering and training aren't available (scouting is changed)
- fixed the veteran and expert party strength formulas (mostly results in veteran late nerf and expert late buff and slight early game normalization)
- fixed identical bag items losing track of active skills after unequipping the source of the active skill (usually first equipped item)
- fixed Jester's Hat removing the Battlefield Control granted Taunt skill in a specific case
- fixed Thresh sometimes crashing while trying to apply an effect to a dead target
- fixed missing Wither skill icon
- fixed tavern rumors showing the base item's name only on layered composites
- fixed a rare Lorekeeper Lightning Storm AI loop bug
- attempted fix of entities sometimes attacking through the Fleeing state after getting put into it by a Riposte
- fixed blade dancer background using bounty hunter stats instead of their own
- fixed Versatile perk: damage bonus now works correctly and tooltip will appear in combat
- fixed offhand items sometimes displaying flipped after saving and loading
- fixed master necromancer getting too cozy with the nobles after getting rid of his early troupe 
- the perk groups tooltip in the hiring screen will no longer show perk groups meant for enemies only
- fixed event crusaders not being paid a wage
- fixed Vala not getting xp for warden kills
- fixed crash when the company retreats from battle and someone has the footwork skill
- bloodbath effect tooltip correctly shows a flat increase to relevant stats rather than a % increase
- fixed Anticipation and Bone Plating not affecting enemies in full
- fixed Onslaught's Baffled effect being stopped by stun immunity
- Baffled effect is now correctly stopped by daze immunity
- fixed levitating effect conflicts
- Second Wind now procs at falling below 50% hp as intended rather than after taking a hit while being under 50% hp
- Infected no longer mistakenly gives an extra AP point to the ailing on first turn
- fixed Stun effect not reducing defensive stats
- fixed Taunt skill not increasing the aggro factor of the caster
- split man should no longer behave erratically
- stollwurms contracts can now properly appear in steppe villages
- white wolves can now properly appear in snow villages and with 1.5 the chance
- Magic Missile and Chain Lightning are now properly affected by AP modifier
- fixed Flourish, Freedom of Movement, Music Mastery and Minnesanger not affecting fatigue costs
- fixed Recuperation and Himshaw proccing twice
- fixed Immovable Object not granting its advertised effects on exactly 50 and 80 weight
- fixed a bug where leaving camp and going into main menu would still allow the camp screen to pop up and crash the game on quit
- fixed a bunch of camping desyncs on serialize/deserialize
- fixed single throw spears and bolas not getting extra hit chance from Bloody Harvest
- item skills should now properly reappear instantly on the bro after consuming an oblivion potion
- fixed a bug with stray stake shots targeting vampires dealing extra dmg to other targets
- holy fire's consecrated effect now properly renders undead vulnerable to poisons
- Unhold nets are now treated as nets for all perk purposes
- Double Grip no longer mistakenly affects Direct Damage multiplier of Ambidextrous followup attacks and Zombie Bite
- Net Mastery (formerly on Net Repair) Melee Defense bonus no longer works with broken nets
- Fortified outposts now sell the Legends armored wardog instead of the vanilla one
- Beast Slayers now start with a broken Throwing Net (no ammo) instead of the old Broken Throwing Net item
- Net Casting no longer mistakenly lowers the cost of equipping nets (was supposed to be removed in the previous rework)
- Fixed dragging loot on the combat result screen, the dragged icon was attached to the town screen so drops failed and the icon could stay stuck there
- Shops no longer sell low durability items such as Wooden Stakes already broken
- Fixed a script error when hovering the Company Name field on the new campaign screen
- Master Archers now wear the layered hood and headscarf instead of the old vanilla helmets
- Keen Eyesight no longer throws an error on a character wearing a helmet that is not layered
- Riposte no longer logs a warning when the other hand holds a shield
- The spider nest of the Horror In The Woods contract no longer asks for a banner that does not exist
- Fixed stacks of Bleeding and other stacking effects sharing one instance, so several stacks only dealt the damage of one
- Fixed a UI error when Alt + right-clicking an item in a shop that can not be repaired
- Fixed the missing inventory icons of the layered mummy bandage hood
- Fixed an error in the events where a wildman trashes a shop and where the company asks for a raise when letting a peddler work out the payment
- Fixed natural rain never applying the Raining effect or reducing the cost of skills that needed 'Rain'
- Fixed Marked, Compromised Armor, Skin Ghoul Blood and the drink effects not having their duration reset when applied again while still active
- Fixed a possible crash when the follow-up attack of Ambidextrous killed the target an AI character was planning around
- The arena overview no longer shows two options called 'I'll have to think it over', the one that gives up the fight and uses up an attempt now says so
- Fixed the arena staying open after an arena tournament, a tournament now counts as one of the day's fights
- Fixed the roots from Root never dealing damage each turn when cast while holding a named goblin staff
- Fixed the Vala staff crafting encounter not using up the staff it was made from
- Arena traits now go by the number of arena wins alone, a character who missed a step no longer stays stuck on a lower trait like Pit Fighter
- Named goblin notched blades now correctly have throw knife
- Ambidextrous no longer lowers AP of throw knife
- Throw Knife no longer consumes a 2nd dagger if its not thrown
- Throw Knife now allows using the skill when on 1 ammo and double gripping (throws 1 knife)
- Fixed an error when a character under the Fury chant died right after their payback attack was triggered
- Fixed a crash when a character died while a ranged AI unit was still deciding where to move
- Fixed Line Them Up with Crossbow Mastery hitting the third tile twice instead of reaching a fourth tile
- backgrounds that had been added to the recruit lists of the vanilla settlement types now actually turn up, they were on scripts world generation no longer uses. Among them the ranged nobles, blacksmiths, ironmongers, butchers in fishing villages and the extra nomads of the Nomad origin on the steppe
- small tundra villages no longer always get a taxidermist when they do not roll a weaponsmith, and can have a temple again
- medium steppe villages can have a temple again and no longer end up without their extra building one time in three
- the first medium coast fort, small swamp fort and small tundra fort of a world get a kennel if there is none yet, as the other forts already did
- world generation no longer errors when no settlement is left to place a guaranteed building in
- world generation with `All Trade Locations` no longer hangs forever when a trade location can not be placed at any settlement
- `Decapitate` of a scythe no longer lowers the hit chance of its other skills against adjacent targets
- `Puncture`, `Choke` and `Obliterate` no longer count hit chance bonuses from perks twice
- the penalty against adjacent targets of two-tile weapons with two weapon types is removed by the mastery of either type, like their tooltips say (`Cleave` of a scythe, `Heartseeker`, `Rupture`, `Smite`)
- `Smite` of a halberd now has the penalty against adjacent targets its tooltip mentions
- backing out of the combat dialog right as it opens no longer leaves the world map without its UI
- fixed units that rise from the ground, like resurrected undead, sometimes staying half buried and impossible to attack until their next turn
- recipes no longer count every `Cooking Spices` item as 8 uses when checking if they can be crafted, only the uses it has left
- enemies no longer skip their attack when their weapon has attacks with different ranges and the one they picked couldn't reach anyone, like a pike with `Impale` and `Heartseeker`
- Fixed the acid immunity of lindwurm and stollwurm armor being lost when one of two such layers was taken off, e.g. a `Lindwurm Scale Cloak` worn over a named lindwurm scale armor
- Fixed an error when the named lindwurm helmet layer was removed from a helmet that is not worn
- Acid flasks now eat 20% of the head armor each turn as their tooltip says, it was 4%
- layered armors and helms now properly follow the state of repair they should when obtained majorly undamaged by player
- Fixed item descriptions at the taxidermist showing raw color tags like `[color=#8f1e1e]Tool[/color]` when MSU's `Expanded Item Tooltips` setting is on
- Fixed used up flasks and bombs (holy water, acid flask, fire, smoke and daze bombs) still being throwable and showing `2 use left` when the company has no one to refill them
- Stollwurms now share Taunted between their heads and tails too
- Fixed the Military Warscythe showing the wrong variant on the bro, the second and third variants had their sprites swapped
- Fixed Double Swing being usable while disarmed, it used up Action Points and Fatigue without attacking
- Fixed the `Arena Fighter` trait showing the description of `Pit Fighter`
- No food event won't fire anymore while escorting
- fixed Inspired by Nearby Leader disappearing and reappearing constantly
- fixed many Orcs not finding their leaders particularly inspiring
- fixed the missing greyed out icons of the ghoul claws and some bite skills
- fixed the taxidermist not opening when a submod adds blueprints without a category
- fixed a script error when a ranged weapon broke on a delayed shot such as Aimed Shot or Sling Stone, the shot now lands before the weapon breaks
- fixed a script error when removing or looking up a profession through the profession helpers
- Rotting Flesh trait tooltip no longer lists the movement cost twice
- Cat o' Nine Tails disarm tooltip shows its hit chance instead of a null value
- the Raining effect has its own icon above units instead of the Nighttime one
- units that join a battle after it starts, such as raised dead and unleashed dogs, now get the Raining and Nighttime effects
- dynamic spawnlists will respect MinCount in Fixed units
- fix Sanctified effect being loaded after injuries for the effect immunity sake
- Legendary maps now correctly identify visited locations
- Skin Ghouls once again hit targets at range of 2 after taking a half a year break

### For modders:
- new character property `IsImmuneToTaunt`, `Taunt` can not target or affect a character that has it
- new character property `AggroMult`, it multiplies how much enemies want to attack a character without the side effects of `TargetAttractionMult` (AI allies protecting the character, enemies always considering it for stuns)
- you can turn back perk tree rearrangement via setting `::Const.Perks.AllowRearrangement` to true
- you can now offset fatigue bonuses via `InitiativeFatigueOffset`. In vanilla if you add fatigue to `currentProperties` it'll give back initiative that you've lost from equipping armor and gear
- it is now possible to use `[i][/i]` and `[size=18px][/size]` to customize ui text size easily with xbbcode
- added color templates to event lists, instead of vanilla way, you can specify colors as `` now
- defs created for backgrounds
- background_stats created for background stat rolls and migrated them from bgs
- background modifiers moved to character properties
- background modifiers: terrain are now using objects instead of arrays
- new `RerollAttackChance` property in `CharacterProperties`, allows you to reroll a miss
- human gender now randomized using randomizeHumanGender (separately on bgs and humans), which respects the new mod setting
- enemy gender now randomized using randomizeEnemyGender, which respects the new mod setting
- bro sprite setting per background moved to bg's setGender; uses setBodyCharacteristics which accepts an object with fields to overwrite default sprites with (default are northern, all)
- added `legend_player_legion` that sets all the relevant traits of a legion brother
- `character_background`'s onAdded now handles adding the `Fleshless` trait to legion brothers who are using the regular bgs
- removed delayed event fix (Vanilla already fixed it in a better place in the chain, possibly fixes event bugs)
- moved `player_party` bro and equipment strength calculations to difficulty helper
- camp screen and building changes
- camp flags are now indexed by building
- camp buildings moved to ::Legends.Camp
- Hunting tent stuff removed / integrated into Gathering, including from background modifiers
- food can no longer be placed in bag slots or eaten in combat
- blazing RSW and firefield now use their own fire effects
- legend tile effects moved to tactical_state (like vanilla tile effects) so they can be spawned by other sources more conveniently
- added a bunch of QoL mods whose functions were superseded by Legends to incompat
- Tooltip changes: new `section` attribute which allows types of `text`, `image`, and `progress-bar` to be sorted according to `section`. Defaults to 0 if unspecified
- Tooltip changes: new `divider` values for `text` type: `parent-top` and `grandparent-top`
- submod scenarios are now displayed in the custom group on the scenario selection screen
- if you have custom armor layers that add tooltips due to special effects, you can check `mod_legends/helper/inventory/items_effects` to see how it might be handled by the new comparison tooltip
- added names and icons to trait defs; traits are now using onCreate
- scenarios now support onNewDay handling
- scenarios now use their ID to set their player figures
- slight change to `::Legends.Backgrounds.BackgroundDefObjects`,`::Legends.Effects.EffectDefObjects`, `::Legends.Actives.ActiveDefObjects` and `::Const.Perks.PerkDefObjects`. They're a table now, if you just access them, nothing is changing for you, if you iterate over them, you need to add key to your loops too.
- Jimmy's tooltips have been integrated directly into Legends codebase
- demon hound aura is no longer applied to all human's in every fight indiscriminately, but instead uses `LegendDemonHoundAuraSource` directly on hollenhunds which adds the effect in fights featuring them
- UnactivatedPerkTooltips have been turned into DynamicTooltips and support both active and inactive perks in the tree
- `::Const.World.Common.pickLegendArmor` becomes `::Legends.Items.pickLegendArmor`
- `::Const.World.Common.pickLegendHelmet` becomes `::Legends.Items.pickLegendHelmet`
- `::Const.World.Common.pickItem` becomes `::Legends.Items.pickItem`
- `::Const.World.Common.pickHelmet` becomes `::Legends.Items.pickHelmet`
- `::Const.World.Common.pickArmor` becomes `::Legends.Items.pickArmor`
- `::Const.World.Common.pickArmorUpgrade` becomes `::Legends.Items.pickArmorUpgrade`
- `::Const.World.Common.pickOutfit` becomes `::Legends.Items.pickOutfit`
- `::Const.World.Common.convNameToList` becomes `::Legends.Items.convNameToList`
- added a blueprint defs system, it is optional, but using it allows custom recipes to use profession crafting modifiers and to be categorized under certain filters
- possible effect tooltips on named weapons are now defined in the m table so they can be added in weapon's own tooltip (for ordering)
- a bunch of `::Legends.S` functions were moved to separate files, check depreciation messages
- added some useful functions to `::Legends.Array`, `::Legends.Text`, `::Legends.Items` etc., check the helper directory
- added `isEngagedInMelee()` and `getOpponentsInRange(_maxrange, _minrange = 1)` functions to actor and `getAllItemsAtSlots(_array)` and `getStaminaModifier(_array)` to item container (behavior of the funcs known from msu should be unchanged)
- added `isMainhandFree()`, `isOffhandFree()` and `canDoubleGrip()` to actor and `allowsOffhandActions()` to weapons, the latter allowing offhand weapons like the Hand Crossbow to allow Double Grip (together with a property)
- changed the way Double Grip is calculated to only apply to melee weapon attacks
- Perk Duelist now lists exact item ids rather than arbitrary strings in Allowed Items
- `GenderEquality` setting renamed to `GenderStatDifference` to avoid issues with values saved in MSU
- `::Legends.Tactical.Tiles.spawnWall(_tile)` spawns an impassable wall on the tile
- added `::Legends.Inventory` functions that allow calculating item's potential value (current / repaired / salvage), found in `inventory.nut`
- added `addHitChanceBonus(_bonus = 0)` to skills, for `onAnySkillUsed` of attacks: adds `_bonus` to `HitChanceBonus` and returns the bonus of the skill itself to add to `MeleeSkill` or `RangedSkill`, as adding `HitChanceBonus` as a whole counts the bonuses of perks twice

Refactors/deletions:
- `LegendExtendendAura` -> `LegendExtendedAura`
- `LegendTattos` -> `LegendTattoos`
- `LegendFortify` -> deleted
- `LegendDoubleStrike` -> `LegendFlux`
- `legend_fortify_skill` -> deleted
- `legend_fortify_effect` -> deleted
- `legend_ancient_summoner_background` -> deleted
- `legend_astrologist_background` -> deleted
- `legend_cannibal_background` -> deleted
- `legend_conjurer_background` -> deleted
- `legend_death_sumoner_background` -> deleted
- `legend_diviner_background` -> deleted
- `legend_druid_commander_background` -> deleted
- `legend_enchanter_background` -> deleted
- `legend_entrancer_background` -> deleted
- `legend_healer_background` -> deleted
- `legend_noble_background` -> deleted
- `legend_philosopher_background` -> deleted
- `legend_premonitionist_background` -> deleted
- `legend_runesmith_background` -> deleted
- `legend_spiritualist_background` -> deleted
- `legend_trader_background` -> deleted
- `legend_spiritualist_background` -> deleted
- `legend_trader_background` -> deleted
- `legend_trader_commander_background` -> deleted
- `legend_transmuter_background` -> deleted
- `legend_witch_background` -> deleted
- `legend_qiyan_background` -> deleted
- `legend_bear_bite_skill` -> deleted
- `legend_staff_lunge_skill` -> deleted
- `legend_unarmed_lunge_skill` -> deleted
- `legend_staffwall_skill` -> deleted
- `legend_staff_thrust_skill` -> deleted
- `legend_staffwall_effect` -> deleted
- `legend_witch_commander_background` renamed to `legend_seer_background`
- `legend_noble_ranged` renamed to `legend_arbalester_background`
- `legend_noble_shield` renamed to `legend_foot_soldier_background`
- `legend_noble_2h` renamed to `legend_house_guard_background`
- `perk_legend_double_strike` renamed to `perk_legend_flux`
- `perk_legend_albedo` -> deleted
- `perk_legend_nigredo` -> deleted
- `perk_legend_citrinitas` -> deleted
- `perk_legend_boondock_blade` -> deleted
- `legend_nigredo_skill` -> deleted
- `legend_albedo_skill` -> deleted
- `legend_citrinitas_trance_skill` -> deleted
- `legend_cascade_skill` -> `legend_volley_skill`
- `legend_puncture_parry_dagger_skill` -> deleted
- `legend_goblin_berserker` -> `legend_goblin_fiend
- `LegendGoblinBerserker` -> `LegendGoblinFiend`
- `legend_charge_skill` -> deleted
- `legend_boar_gore_skill` -> deleted
- `legend_rat_bite_skill` -> deleted
- `legend_rat_claws_skill` -> deleted
- `legend_darkflight_skill` -> deleted
- `legend_transform_into_boar_skill` -> deleted
- `legend_transform_into_bear_skill` -> deleted
- `legend_transform_into_rat_skill` -> deleted
- `legend_transform_into_wolf_skill` -> deleted
- `legend_transform_into_tree_skill` -> deleted
- `perk_legend_bearform` -> deleted
- `perk_legend_wolfform` -> deleted
- `perk_legend_trueform` -> deleted
- `perk_legend_surpress_urges` -> deleted
- `perk_legend_master_anger` -> deleted
- `perk_legend_control_instincts` -> deleted
- `legend_demon_shadows_skill` -> deleted
- `legend_dog_handling_skill` -> deleted
- `legend_dog_master_skill` -> deleted
- `legend_drink_cat_skill` -> deleted
- `legend_drink_ironwill_skill` -> deleted
- `legend_drink_lionheart_skill` -> deleted
- `legend_drink_night_vision_skill` -> deleted
- `legend_drink_recovery_potion_skill` -> deleted
- `perk_legend_enthrall` -> deleted
- `legend_enthrall_skill` -> deleted
- `legend_hold_the_line` -> renamed to `legend_hold_the_line_skill`
- `perk_legend_entice` -> deleted
- `perk_legend_revolt` -> deleted
- `legend_field_repairs_skill` -> deleted
- `perk_legend_field_repairs` -> deleted
- `perk_legend_bribe` -> deleted
- `perk_legend_danger_pay` -> deleted
- `perk_legend_field_treats` -> deleted
- `legend_field_treats_skill` -> deleted
- `legend_bribe_skill` -> deleted
- `legend_danger_pay_skill` -> deleted
- `legend_harvest_tree_skill` -> deleted
- `legend_harvest_rock_skill` -> deleted
- `legend_harvest_bush_skill` -> deleted
- `legend_hex_skill` -> deleted
- `perk_legend_hex` -> deleted
- `legend_horrific_scream` -> deleted
- `legend_horrify_old_skill` -> deleted
- `perk_legend_magic_burning_hands` -> deleted
- `legend_magic_burning_hands` -> deleted
- `perk_legend_levitation` -> deleted
- `legend_levitate_person_skill` -> deleted
- `legend_magic_chain_lightning_skill` -> deleted
- `perk_legend_magic_chain_lightning` -> deleted
- `legend_magic_circle_of_protection_skill` -> deleted
- `perk_legend_magic_circle_of_protection` -> deleted
- `perk_legend_magic_hailstone` -> deleted
- `legend_magic_hailstone_skill` -> deleted
- `legend_magic_healing_wind_skill` -> deleted
- `perk_legend_magic_healing_wind` -> deleted
- `legend_magic_imbue_skill` -> deleted
- `perk_legend_magic_imbue` -> deleted
- `legend_magic_levitate_skill` -> deleted
- `perk_legend_magic_levitate` -> deleted
- `perk_legend_prepare_bleed` -> deleted
- `perk_legend_prepare_graze` -> deleted
- `legend_prepare_bleed_skill` -> deleted
- `legend_prepare_bleed_skill` -> deleted
- `legend_ranged_lash_skill` -> deleted
- `legend_ranged_flail_skill` -> deleted
- `legend_blowgun` -> deleted
- `legend_attack_target_skill` -> deleted
- `legend_protect_target_skill` -> deleted
- `legend_raise_undead_skill` -> deleted
- `legend_redback_puncture_skill` -> deleted
- `legend_relax_skill` -> deleted
- `legend_ritual_abstract_skill` -> deleted
- `legend_shadows_skill` -> deleted
- `legend_shoot_dart_skill` -> deleted
- `legend_sleep_skill` -> deleted
- `legend_slingstaff_bash_skill` -> deleted
- `legend_spawn_skeleton_high_archer_skill` -> deleted
- `legend_spawn_skeleton_high_skill` -> deleted
- `legend_spawn_skeleton_low_archer_skill` -> deleted
- `legend_spawn_skeleton_low_skill` -> deleted
- `legend_spawn_skeleton_med_archer_skill` -> deleted
- `legend_spawn_skeleton_med_skill` -> deleted
- `legend_sprint_skill` -> deleted
- `legend_sprint_skill_4` -> deleted
- `legend_sprint_skill_5` -> deleted
- `legend_necro_background` -> deleted
- `perk_legend_relax` -> deleted
- `perk_legend_sleep` -> deleted
- `perk_legend_spawn_skeleton_high` -> deleted
- `perk_legend_spawn_skeleton_low` -> deleted
- `perk_legend_spawn_skeleton_med` -> deleted
- `legends_skeleton_high` -> deleted
- `legends_skeleton_high_archer` -> deleted
- `legends_skeleton_low` -> deleted
- `legends_skeleton_low_archer` -> deleted
- `legends_skeleton_med` -> deleted
- `legends_skeleton_med_archer` -> deleted
- `legend_read_omens_trance_skill` -> deleted
- `legend_scry_trance_skill` -> deleted
- `legend_spawn_skill` -> deleted
- `legend_staff_riposte_skill` -> deleted
- `legend_stealth_skill` -> deleted
- `legend_teleport_skill` -> deleted
- `legend_trance_abstract_skill` -> deleted
- `legend_wake_ally_aoe_skill` -> deleted
- `legend_wither_skill` -> deleted
- `legend_wooden_stake_stab_skill` -> deleted
- `perk_legend_infectious_rage` -> deleted
- `perk_legend_read_omens_trance` -> deleted
- `perk_legend_scry_trance` -> deleted
- `perk_legend_teleport` -> deleted
- `perk_legend_specialist_shield_push` -> deleted
- `legend_pie_effect` -> deleted
- `legend_porridge_effect` -> deleted
- `legend_pudding_effect` -> deleted
- `legend_rations_effect` -> deleted
- `legend_commander_abstract_effect` -> moved to skills from skills/effects
- `legend_backswing_effect` -> deleted
- `legend_bleed_prepared_effect` -> deleted
- `legend_graze_prepared_effect` -> deleted
- `legend_pushing_forward` -> renamed to `legend_pushing_forward_effect`
- `legend_skin_ghoul_claws` -> renamed to `legend_skin_ghoul_claws_skill`
- `legend_RSS_radiance_effect` -> renamed to `legend_rss_radiance_effect`
- `legend_RSW_bleeding_effect` -> renamed to `legend_rsw_bleeding_effect`
- `legend_RSW_poison_effect` -> renamed to `legend_rsw_poison_effect`
- `perk_legend_magic_daze` -> `perk_legend_stupefy`
- `legend_magic_daze_skill` -> `legend_stupefy_skill`
- `legend_daze_effect` -> `legend_stupefy_effect`
- `legend_daze_skill` -> `legend_cacophony_skill`
- `perk_legend_daze` -> `perk_legend_cacophony`
- `perk_legend_curseofyears` -> deleted
- `legend_curseofyears_skill` -> deleted
- `legend_drums_of_life_skill` -> `legend_song_of_life_skill`
- `legend_drums_of_life_effect` -> `legend_song_of_life_effect`
- `legend_war_chant_skill` -> `legend_war_chant_skill`
- `legend_war_chant_effect` -> `legend_war_chant_effect`
- `wolfsbane_necklace_blueprint` -> deleted
- `legend_wolfsbane_necklace_item` -> deleted
- `legend_wolfsbane_item` -> deleted
- `scripts/skills/actives/legend_eat_pie_skill` -> deleted
- `scripts/skills/actives/legend_eat_porridge_skill` -> deleted
- `scripts/skills/actives/legend_eat_pudding_skill` -> deleted
- `scripts/skills/actives/legend_eat_rations_skill` -> deleted
- `scripts/skills/effects/legend_dazed_effect` -> deleted
- `scripts/skills/effects/legend_guard_effect` -> deleted
- `scripts/skills/effects/legend_guarded_effect` -> deleted
- `scripts/skills/effects/legend_hunting_big_game` -> deleted
- `scripts/skills/effects/legend_imbue_effect` -> deleted
- `scripts/skills/effects/legend_leaderbanner_effect` -> deleted
- `scripts/skills/effects/legend_levitating_effect` -> deleted
- `scripts/skills/effects/legend_marked_effect` -> deleted
- `scripts/skills/effects/legend_motivated_effect` -> deleted
- `scripts/skills/effects/legend_overwatch_effect` -> deleted
- `scripts/skills/effects/legend_pie_effect` -> deleted
- `scripts/skills/effects/legend_porridge_effect` -> deleted
- `scripts/skills/effects/legend_pudding_effect` -> deleted
- `scripts/skills/effects/legend_rat_poison_effect` -> deleted
- `scripts/skills/effects/legend_rations_effect` -> deleted
- `scripts/skills/effects/legend_read_omens_effect` -> deleted
- `scripts/skills/effects/legend_satiated_effect` -> deleted
- `scripts/skills/effects/legend_scroll_effect` -> deleted
- `scripts/skills/effects/legend_sprint_effect` -> deleted
- `scripts/skills/effects/legend_staff_riposte_effect` -> deleted
- `scripts/skills/effects/legend_steps_guided` -> deleted
- `scripts/skills/effects/legend_stuffed_effect` -> deleted
- `scripts/skills/effects/legend_wolfsbane_effect` -> deleted
- `scripts/skills/injury_permanent/legend_infected_injury` -> deleted
- `scripts/skills/perks/perk_legend_sprint` -> deleted
- `scripts/skills/special/legend_animated_player_properties` -> deleted
- `legend_gold_nugget_item` -> `legend_gold_ore_item`
- tile effect `shadows` -> `legend_shadow_mist`
- `Tabbard` -> `Tabard` | `tabbard` -> `tabard` (layers)
- `Hesistant` -> `Hesitant` (perk)
- `legend_dilapitated_sling` -> `legend_dilapidated sling`
- `getModifierToolip` -> `getModifierTooltip` camp building method
- `Barter` -> `Haggle` (character property)
- `Hunting` -> deleted (character property)
- `legend_mage_background` -> deleted
- `legend_mage_commander_mage` -> deleted
- `legend_assassin_commander` -> `legend_commander_assassin`
- `legend_beggar_commander` -> `legend_commander_beggar`
- `legend_berserker_commander` -> `legend_commander_berserker`
- `legend_necro_commander` -> `legend_commander_necro`
- `legend_noble_commander` -> `legend_commander_noble`
- `legend_peddler_commander` -> `legend_commander_peddler`
- `legend_ranger_commander` -> `legend_commander_ranger`
- `legend_ranger_background` -> `legend_warden_background`
- `legend_armor_upgrade` now always stores `m.BraveryMult` (default value 1.0). Applying it in `onUpdateProperties` will now be handled there and children no longer need to individually apply it in `onUpdateProperties`. This impacts some named armor layers, such as `scripts/items/legend_armor/named/legend_armor_cloak_emperors.nut` for example. If an armor layer from your submod modifies `m.BraveryMult`, you should remove it from `onUpdateProperties` so it will not be doubly applied.
- `scripts/skills/perks/perk_legend_deathtouch` -> `scripts/skills/perks/perk_legend_death_touch`
- `scripts/skills/perks/perk_legend_siphon` -> `scripts/skills/perks/perk_legend_draining_touch`
- `scripts/skills/actives/legend_siphon_skill` -> `scripts/skills/actives/legend_draining_touch_skill`
- `scripts/skills/perks/perk_legend_spawn_zombie_low` -> `scripts/skills/perks/perk_legend_mold_carrion`
- `scripts/skills/perks/perk_legend_spawn_zombie_med` -> `scripts/skills/perks/perk_legend_fashion_body`
- `scripts/skills/perks/perk_legend_spawn_zombie_low` -> `scripts/skills/perks/perk_legend_remake_man`
- `scripts/skills/perks/perk_legend_ubernimble` -> `scripts/skills/perks/perk_legend_unburdened`
- `scripts/skills/perks/perk_legend_summon_cat` -> `scripts/skills/perks/perk_legend_summon_familiar`
- `scripts/skills/perks/perk_legend_insects` -> `scripts/skills/perks/perk_legend_insect_swarm`
- `scripts/skills/perks/perk_legend_woodworking` -> deleted
- `scripts/skills/perks/perk_legend_summon_catapult` -> deleted
- `scripts/skills/perks/perk_legend_bruiser` -> deleted, replaced with smackdown on the entities that used it
- `scripts/skills/perks/perk_legend_debilitate` -> deleted
- `scripts/skills/perks/perk_legend_lookout` -> deleted
- `scripts/skills/perks/perk_legend_hippology` -> deleted
- `scripts/skills/perks/perk_legend_herbcraft` -> deleted
- `scripts/skills/perks/perk_legend_alcohol_brewing` -> deleted
- `scripts/skills/perks/perk_legend_meal_preparation` -> deleted
- `scripts/skills/perks/perk_legend_become_berserker` -> deleted
- `scripts/skills/actives/legend_call_lightning_skill` -> deleted
- `scripts/skills/perks/perk_legend_adaptive` -> deleted
- `scripts/skills/perks/perk_legend_ammo_binding` -> deleted
- `scripts/skills/perks/perk_legend_ammo_bundles` -> deleted
- `scripts/skills/perks/perk_legend_barter_convincing` -> deleted
- `scripts/skills/perks/perk_legend_barter_greed` -> deleted
- `scripts/skills/perks/perk_legend_barter_paymaster` -> deleted
- `scripts/skills/perks/perk_legend_barter_trustworthy` -> deleted
- `scripts/skills/perks/perk_legend_bring_of_death` -> deleted
- `scripts/skills/perks/perk_legend_call_lightning` -> deleted
- `scripts/skills/perks/perk_legend_camp_cook` -> deleted
- `scripts/skills/perks/perk_legend_climb` -> deleted
- `scripts/skills/perks/perk_legend_composure` -> deleted
- `scripts/skills/perks/perk_legend_crusher` -> deleted
- `scripts/skills/perks/perk_legend_deflect` -> deleted
- `scripts/skills/perks/perk_legend_distant_visions` -> deleted
- `scripts/skills/perks/perk_legend_dogbreeder` -> deleted
- `scripts/skills/perks/perk_legend_efficient_packing` -> deleted
- `scripts/skills/perks/perk_legend_field_triage` -> deleted
- `scripts/skills/perks/legend_forceful_swing` -> `scripts/skills/effects/legend_forceful_swings_effect`
- `scripts/skills/perks/perk_legend_gatherer` -> deleted
- `scripts/skills/perks/perk_legend_helpful` -> deleted
- `scripts/skills/perks/perk_legend_inventory_anatomy` -> deleted
- `scripts/skills/perks/perk_legend_master_trainer` -> deleted
- `scripts/skills/perks/perk_legend_mastery_bandage` -> deleted
- `scripts/skills/perks/perk_legend_mastery_chain_lightning` -> deleted
- `scripts/skills/perks/perk_legend_mastery_dual_wield` -> deleted
- `scripts/skills/perks/perk_legend_mastery_hailstone` -> deleted
- `scripts/skills/perks/perk_legend_med_ingredients` -> deleted
- `scripts/skills/perks/perk_legend_med_packages` -> deleted
- `scripts/skills/perks/perk_legend_off_book_deal` -> deleted
- `scripts/skills/perks/perk_legend_ore_hunter` -> deleted
- `scripts/skills/perks/perk_legend_paymaster` -> deleted
- `scripts/skills/perks/perk_legend_poison_immunity` -> deleted
- `scripts/skills/perks/perk_legend_possess_undead` -> deleted
- `scripts/skills/perks/perk_legend_potion_brewer` -> deleted
- `scripts/skills/perks/perk_legend_prepared_for_anything` -> deleted
- `scripts/skills/perks/perk_legend_quartermaster` -> deleted
- `scripts/skills/perks/perk_legend_resurrectionist` -> deleted
- `scripts/skills/perks/perk_legend_scholar` -> deleted
- `scripts/skills/perks/perk_legend_scroll_ingredients` -> deleted
- `scripts/skills/perks/perk_legend_skillful_stacking` -> deleted
- `scripts/skills/perks/perk_legend_staff_block` -> deleted
- `scripts/skills/perks/perk_legend_tools_drawers` -> deleted
- `scripts/skills/perks/perk_legend_tools_spares` -> deleted
- `scripts/skills/perks/perk_legend_tools_strict_sermons` -> deleted
- `scripts/skills/perks/perk_legend_teacher` -> deleted
- `scripts/skills/perks/perk_legend_vala_trance_perspective` -> deleted
- `scripts/skills/perks/perk_legend_untouchable` -> deleted
- `scripts/skills/perks/perk_legend_wheel_maintenance` -> deleted
- `scripts/skills/perks/perk_legend_whip_them_in_shape` -> deleted
- `scripts/skills/perks/perk_legend_doghandling` -> `scripts/skills/perks/perk_legend_dog_handling`
- `scripts/skills/perks/perk_legend_dogwhisperer` -> `scripts/skills/perks/perk_legend_dog_whisperer`
- `scripts/skills/perks/perk_legend_holyflame` -> `scripts/skills/perks/perk_legend_holy_flame`
- `scripts/skills/perks/perk_legend_mastery_staves` -> `scripts/skills/perks/perk_legend_mastery_magic_staff`
- `scripts/skills/perks/perk_insects` -> `scripts/skills/perks/perk_legend_insect_swarm`
- `scripts/skills/perks/perk_legend_magic_sleep` -> `scripts/skills/perks/perk_legend_slumber`
- `scripts/skills/perks/perk_legend_packleader` -> `scripts/skills/perks/perk_pack_leader`
- `scripts/skills/perks/perk_legend_stun` -> `scripts/skills/perks/perk_legend_paralyze`
- `scripts/skills/perks/perk_legend_specialist_cult_armor` -> `scripts/skills/perks/perk_legend_penance`
- `scripts/skills/perks/perk_legend_specialist_cult_hood` -> `scripts/skills/perks/perk_legend_dedication`
- `scripts/skills/perks/perk_legend_mastery_staff_stun` -> `scripts/skills/perks/perk_legend_staff_spins`
- `scripts/skills/perks/perk_legend_specialist_selfdefense` -> `scripts/skills/perks/perk_legend_deflection`
- `scripts/skills/perks/perk_legend_specialist_shield_skill` -> `scripts/skills/perks/perk_legend_mastery_shields`
- `scripts/skills/perks/perk_legend_specialist_spearwall` -> `scripts/skills/perks/perk_legend_spearwaller`
- `scripts/skills/perks/perk_legend_prayer_of_life` -> `scripts/skills/perks/perk_legend_prayer_of_hope`
- `scripts/skills/perks/perk_legend_magic_missile_mastery` -> `scripts/skills/perks/perk_legend_mastery_magic_missile`
- `scripts/skills/perks/perk_legend_taste_the_pain` -> `scripts/skills/effects/legend_taste_the_pain_effect`
- `scripts/skills/actives/legend_magic_stun_skill` -> `scripts/skills/actives/legend_paralyze_skill`
- `scripts/skills/actives/legend_magic_sleep_skill` -> `scripts/skills/actives/legend_slumber_skill`
- `legend_catapult_blueprint` -> deleted
- `scripts/skills/effects/legend_vala_trance_perspective_effect` -> deleted
- added the `_trait` suffix to all prosthetic trait scripts
- `scripts/skills/traits/legend_cannibalistic` -> `scripts/skills/traits/legend_cannibalistic_trait`
- `scripts/skills/traits/legend_fear_dark_trait` -> `scripts/skills/traits/legend_nyctophobia_trait`
- `scripts/skills/traits/legend_heavy_trait` -> `scripts/skills/traits/legend_lumbering_trait`
- `scripts/skills/traits/legend_rotten_flesh_trait` -> `scripts/skills/traits/legend_rotting_flesh_trait`
- `scripts/skills/traits/legend_inquisition_disciple_trait` -> `scripts/skills/traits/legend_disciple_of_the_inquisition_trait`
- `scripts/skills/traits/legend_gift_of_the_people_trait` -> `scripts/skills/traits/legend_charming_trait`
- `scripts/skills/traits/legend_brothers_in_chains_trait` -> `scripts/skills/traits/legend_united_in_chains_trait`
- `scripts/skills/traits/legend_beastslayers_trait` -> `scripts/skills/traits/legend_natural_order_trait`
- `scripts/skills/traits/legend_lw_relationship_trait` -> `scripts/skills/traits/legend_lone_wolf_relationship_trait`
- removed nomad, peasant and necromancer origin traits, effect moved directly to individual scenarios
- `scripts/skills/backgrounds/legend_guildmaster_background` -> `scripts/skills/backgrounds/legend_guild_master_background`
- `scripts/skills/backgrounds/legend_lonewolf_background` -> `scripts/skills/backgrounds/legend_lone_wolf_background`
- `scripts/skills/backgrounds/legend_warlock_summoner_background` -> `scripts/skills/backgrounds/legend_reanimator_background`
- `scripts/skills/actives/legend_bandage_skill` -> deleted
- `scripts/skills/actives/legend_drain_skill` -> deleted
- `scripts/skills/actives/legend_field_triage_skill` -> deleted
- `scripts/skills/actives/legend_pass_skill` -> deleted
- `scripts/skills/actives/legend_poison_weapon_skill` -> deleted
- `scripts/skills/actives/legend_spawn_zombie_low_xbow_skill` -> deleted
- `scripts/skills/actives/legend_spawn_zombie_med_xbow_skill` -> deleted
- `scripts/skills/actives/legend_spawn_zombie_high_xbow_skill` -> deleted
- `scripts/skills/actives/legend_unleash_catapult_skill` -> deleted
- `scripts/skills/actives/legend_use_catapult_skill` -> deleted
- `scripts/skills/actives/legend_summon_bear_skill` -> deleted
- `scripts/skills/actives/legend_banshee_scream` -> `scripts/skills/actives/legend_banshee_scream_skill`
- `scripts/skills/actives/legend_command_legion_skill` -> `scripts/skills/actives/legend_command_legionary_skill`
- `scripts/skills/actives/legend_deathtouch_skill` -> `scripts/skills/actives/legend_death_touch_skill`
- `scripts/skills/actives/legend_haftstrike` -> `scripts/skills/actives/legend_haftstrike_skill`
- `scripts/skills/actives/legend_holyflame_skill` -> `scripts/skills/actives/legend_holy_flame_skill`
- `scripts/skills/actives/legend_intensely_charm_skill` -> `scripts/skills/actives/legend_infatuate_skill`
- `scripts/skills/actives/legend_possession_skill` -> `scripts/skills/actives/legend_possess_undead_skill`
- `scripts/skills/actives/legend_prayer_of_life_skill` -> `scripts/skills/actives/legend_prayer_of_hope_skill`
- `scripts/skills/actives/legend_unleash_cat_skill` -> `scripts/skills/actives/legend_summon_familiar_skill`
- many of the gfx files used in the mod had their names normalized so they follow the naming scheme of consts
- all runes and unused `relationship_check` and `horserider` effects had the `_effect` suffix added
- rune applied effects that were using the `_effect` suffix for their effects applied to enemies have been renamed (`RSS blind`, `RSW bleed` and `RSW poison` runes)
- rune ids are now prefixed with `rune_sigils` rather than `special`
- `scripts/skills/effects/legend_summoned_catapult_effect` -> deleted
- `scripts/skills/effects/legend_buckler_effect` -> `scripts/skills/effects/legend_buckler_defense_effect`
- `scripts/skills/effects/legend_dodging_incoming` -> `scripts/skills/effects/legend_bracing_for_impact_effect`
- `scripts/skills/effects/legend_dual_wield_effect` -> `scripts/skills/effects/legend_dual_wielding_effect`
- `scripts/skills/effects/legend_greenwood_sap_effect` -> `scripts/skills/effects/legend_heartwood_focus_effect`
- `scripts/skills/effects/legend_hexe_ichor_potion_effect` -> `scripts/skills/effects/legend_hexe_ichor_effect` (potion effects are for anatomists, this is a consumable)
- `scripts/skills/effects/legend_holding_the_line` -> `scripts/skills/effects/legend_holding_the_line_effect`
- `scripts/skills/effects/legend_lurker_effect` -> `scripts/skills/effects/legend_lurking_effect`
- `scripts/skills/effects/legend_lw_relationship_effect` -> `scripts/skills/effects/legend_band_of_brothers_effect`
- `scripts/skills/effects/legend_marked_target_effect` -> `scripts/skills/effects/legend_marked_effect`
- `scripts/skills/effects/legend_possession_effect` -> `scripts/skills/effects/legend_possessed_effect`
- `scripts/skills/effects/legend_vala_currently_chanting` -> `scripts/skills/effects/legend_vala_currently_chanting_effect`
- `scripts/skills/effects/legend_vala_in_trance` -> `scripts/skills/effects/legend_vala_in_trance_effect`
- `scripts/skills/effects/legend_vala_warden_damage` -> deleted, functionality merged into the warden script instead
- `scripts/skills/effects/legend_veteran_levels_effect` -> deleted, functionality merged player's updateLevel function
- `scripts/skills/effects/legend_realm_of_nightmares_effect` -> deleted
- `scripts/skills/effects/legend_web_at_start_effect` -> deleted, functionality changed to use Web active's onUse
- `scripts/skills/effects/legend_freedom_of_movement_effect` -> `scripts/skills/effects/legend_lightning_reflexes_effect`
- `legend_holyflame` -> `legend_holy_flame`
- `legend_helmet_mountain_helm` (vanity) -> `legend_helmet_mountain_helmet` (helm)
- `legend_helmet_demon_alp_helm` (vanity) -> `legend_helmet_demon_alp_helmet` (helm)
- `perk_battering_ram` and `perk_stalwart` are no longer used, instead entities are granted immunities directly (for tooltip clarity)

# 19.4.0 - Bandits & Greenskins

## Skills
- `Skewer` renamed to `Run Through`

## Enemies

### Dodge on Enemies
- `Dodge` now doesn't scale with hitpoints on enemies so the overall values will be reduced

### Bandits
- `Bandit Veteran` -> renamed to `Bandit Marauder` as per vanilla changes and added to spawnlists
> the entity has been reworked to include the new vanilla armors

### Orcs
- `Rage` - now applied to all orcs with reduced effects
> gain 1 stack when they get hit and when hitting a target, gain 2 stacks when killing someone
> Berserkers gain 3 stacks when hit and hitting a target, 5 stacks when killing someone
> stacks are capped at 50
- `Warcry` - each warcry now applies 5 stacks of rage
- `Orc Berserker` - Base HP dropped to 200, gain `Colossus` and 10% damage that they had in vanilla, gain `Nimble` on Legendary Difficulty
- `Orc Mad Berserker` - lose `Nudist`, gain 10% damage, gain the ability to use `Adrenaline`
- `Barbarian Marauder` renamed to `Barbarian Bloodletter`

### Goblins
- `Goblin Harrier`
> hitpoints down to 80 from 120
> resolve down to 65 from 85
> melee defense down to 30 from 45
> ranged defense down to 15 from 25
> gains `Tumble`
- `Goblin Berserker`
> hitpoints down to 120 from 140
> initiative up to 130 from 110
> will now appear much less likely
- `Goblin Direwolfrider`
> hitpoints down to 160 from 180
> resolve down to 80 from 100
> melee skill down to 75 from 80
> melee defense down to 25 from 30
> now spawns `Goblin Skirmisher` instead of `Goblin Plunderer`
> after 80 days will start spawning with `Goblin Harrier` and gain extra stats
- `Goblin White Warwolfrider`
> hitpoints down to 200 from 240
> resolve down to 100 from 120
- `Goblin Witchdoctor`
> loses schrat racial
- overall cost in spawnlists has been reduced to account for these changes so you'll get to fight more, but weaker goblins

# For modders
- `LegendSkewer` -> `LegendRunThrough`
- `legend_skewer_skill` -> `legend_run_through_skill`
- `LegendBarbarianMarauder` -> `LegendBarbarianBloodletter`
- `legend_barbarian_marauder` -> `legend_barbarian_bloodletter`
- `legend_bandit_veteran` -> deleted
- `BanditVeteran` -> deleted
- `legend_named_blacksmith_hammer` -> deleted
- `legend_named_sickle` -> deleted
- `legend_named_butchers_cleaver` -> deleted
- `legend_named_estoc` -> deleted
- `legend_estoc` -> deleted
- `legend_named_sickle` -> deleted
- `LegendGoblinPlunderer` -> deleted
- `legend_goblin_plunderer` -> deleted

# 19.3.0 - Left & Right

## Dual Wielding

Any one-handed weapon can be equipped in the offhand slot when the mainhand already holds a one-handed weapon.

This activates Dual Wield:

- Automatically triggers a free **follow-up offhand attack** after every mainhand attack
- Applies a **fatigue and hit chance penalty** based on the offhand weapon's weight
- Grants the **Double Swing** active skill (an AoE attack hitting up to 3 adjacent tiles, using both weapons)

## Traits
- `Hesitant` now acts last in turn order
- `Impatient` acts first in turn order but cannot wait and loses 10% of melee defense
> Both of the above can still be manipulated by effects like adrenaline, the exact math is that Adrenaline increases turn order number by 2000, Hesitant and Impatient subtract/add 1000 respectively
> A character with Adrenaline and Hesitant will act before every other character but will act after a character with Adrenaline who does not have Hesitant
> A character with Impatient will act before everyone else but will act after a character with Adrenaline unless they also have Adrenaline, in which case they will always be first
- `Greedy` will now increase wage by 25% but also gain 1 to every attribute for every 10 gold paid in wages
- `Eagle Eyes` now increases vision by 2
- `Team Player` now gets 5% melee skill and ranged skill when adjacent to an ally

## Perks

- `Sword Mastery` -  Riposte can trigger from both weapons when dual wielding swords
- `Axe Mastery` - Split Shield uses combined shield damage from both weapons when dual wielding axes
- `Flail Mastery` - Both attacks apply Bleed when dual wielding flails
- `Double Strike` - Offhand successful hits grant -1 AP and +10% damage on next mainhand attack when dual wielding daggers
- `Ambidextrous` - Now also reduces weight penalty by 33% when dual wielding other weapons
- `Onslaught` - now increases melee damage by your 2% for every 100 armor you have
- `Immovable Object` now also counts accessory slot
- `Battlefield Control` now additionally `Knock Back`, `Repel` and `Hook` skills have 100% chance to hit when targeting an allied character and will not apply negative effects or damage when used on an ally
- `Ballistics` now also increases range of handgonne
- `Stick Fighting` now gives 16 matk, mdef and rdef when wielding a staff or a magic staff and 8 when wielding a hybrid staff or musical instrument
- `Muscularity` now has no lower bound.
- `Thrust Master` tooltip fixes
- `Barrage` tooltip fixes
- `Battle Forged` maximum reduction capped at 80%

### One Handed Tree
- no longer exists in short
- `Duelist` is in the Sword Tree
- `Push The Advantage` is in the Polearm Tree
- `Versatile` is in the Throwing Tree

### Two Handed Tree
- no longer exists as well
- `Push The Advantage` is in the Mace Tree
- `Slaughterer` and `Bloody Harvest` are in the Axe Tree 

### Specialist Perks
- spec perks are now disabled from this version onwards
- because recent legends perk work focused on making a lot more recruits viable and interesting to play we decided that spec perks aren't as worthwhile anymore
- they also pigeonhole players into certain builds and make lowborn backgrounds disproportionately better than expensive recruits
- they're still in legends so we don't break compatibility and some of their effects will make their way on other perks
- you also might see it in a submod ;)

### Favoured enemy rework

Perks were condensed into a few:
Favoured Enemy - Beasts
Favoured Enemy - Occult
Favoured Enemy - Greenskin
Favoured Enemy - Undead
Favoured Enemy - Civilization
Favoured Enemy - Outlaw
Favoured Enemy - Sword Master

## Backgrounds
- `Belly Dancer` receives 20% scouting modifier for camping purposes
- `Berserker` can no longer roll `Sureshot` and `Steady Hands` traits
- `Gladiator Prizefighter` added new icon
- `Pilgrim` added new icon

## Origins
- ranger origin's druid rebalanced to use the regular druid background with extra talents and melee skill

## New enemies

- Orc Tyrant - elite orc warlord, his warcry can cascade on other warlords
- Orc Mad Berserker - elite version of the orc berserker, has nimble and nudist
- Wicht - armored ghost enemies who cannot be killed until you destroy their armor
> very resistant to status effects

## Enemy Changes

- Bandit Warlord is renamed to Robber Baron
- Webknechts lose 10 rdef and 10 mdef on Legendary, but retain Dodge
- Bandit Rabble should start being phased out by Bandit Thugs much quicker
- Normalized Bandit Thug outfits by removing the highest one
- Zombies will now have increased action points but will move slower on all terrains (like a reverse pathfinder)
> Wiederganger 6 to 8;
> Armored Wiederganger 6 to 8;
> Fallen Hero 7 to 9;
> players turned Wiederganger 6 to 8;
- Nomad Slingers will now more likely to spawn with a Sturdy Sling before day 30 and gain a chance for more armor after day 40
- Lindwurm and Stollwurms
> health decreased to 950 and 1500 respectively
> lose resilient so they are more succeptable to bleeding
> gain 25% damage reduction from cutting and blunt attacks but damage is increased by 30% from piercing
> Stollwurm tail now spends AP on head's long moves
> fixed stagger effect desynchronizing head and tail turn order
> wurms no longer get Baffled, Dazed, Withered, Stupefied, Swarm of Insects and Staggered when an appropriate attack hits the tail
> both parts of the wurm now get Baffled, Dazed, Withered, Stupefied, Swarm of Insects and Staggered when an appropriate attack hits the head
> tails cannot be Choked anymore

## New Runes

- Weapon Fire rune - sets tile on fire on hit
- Helmet Patience rune - initiative bonus, hit chance on wait
- Shield Durability rune - additional durability to shields, a chance to ignore shield damage

## Integrated mods

- Integrated Better Obituary v3, thanks to Allania
- layer logger from Merc - check mod options under misc

## Item Changes

### Helmets
- merged the two fencer hats
- removed duplicate aventail (chain scarf)
- added named Rotten Great Helm, Facemask, Horsetail, Norman Helm, Aventail, Full Chain Hoods
- added a number of recolors and new variants to a number of helmets
- differentiated sounds for upgrades and composites
- description fixes and changes
- named items naming fixes and changes
- fixed beard/hair hiding while covering items are set to invisible
- modified layering so some L2's go under L1
- all tail items moved to lower vanity
- allowed layering and unlayering on combat result and town shop screens
- added sound effect while removing layers

### Shields
- added a few missing shield paints
- fixed towershield paint to only the wooden part
	
### Armors
- added Studded Aketon
- differentiated sounds for upgrades, composites and attachments
- description fixes and changes
- named items naming fixes and changes
- hyena fur, white wolf pelt, direwolf pelt upgrades reformed into cloaks
- regular cloaks now displayed over upgrades
- allowed layering and unlayering on combat result and town shop screens
- added sound effect while removing layers

### Weapons

#### New Weapons
- `Rusty Warcleaver` - named cleaver with very high shield damage, will appear on Runechosen
- `Horn Decorated Mace` - named mace, will appear on Runechosen
- `Named Longsword` - named version of the longsword
- `Blooddrinker` - Legendary Cleaver which will drop from the Mastaba
- `Golden Cestus` - named version of the cestus

#### New Weapon Abilities

* Named Cleaver and sword riposte effects will no longer roll on named items

**Infantry Axes**
- `Chop` is replaced with `Hack`
> 40% armor penetration and 25% better chance to hit the head

**Throwing**
- `Throw Backup Spear` - each one handed spear has 1 stack of a throwable ability
- `Throw Backup Axe` - each one handed axe has 1 stack of a throwable ability
- `Throw Backup Daggers` - each puncture dagger (daggers that don't have deathblow innately) has 8 stacks of a throwable ability
> attacks twice if you have a free offhand, 4 ap cost, 12 fatigue, 3 maximum range
> headshots will apply Distracted

**Warbrand and Rhompaias**
- `Breach` - `Slash`
> will deal an additional 15% damage vs enemies armed with polearms and melee weapons with range
- `Swing` - unchanged
- `Split` - unchanged
- `Into The Fray` - 2 tile charge and attack with `Breach`

**One Handed Straight Swords**
* Ancient sword, Arming Sword, Gladius, Short Sword, Named Sword, Noble Sword
* `Slash` - unchanged
* `Riposte` - unchanged
* `Halfsword` - puncture
> 5 ap cost and requires double grip to be usable
* `Mordhau` - batter (hammer)
> 5 ap cost, more armor piercing damage, 50% more armor damage with this skill and always deals at least 10 hp, hits to the head will daze

**Longsword**
- `Slash` - unchanged
- `Riposte` - unchanged
- `Halfsword`
- `Mordhau`

**Greatsword**
- `Overhead Strike` - unchanged
- `Swing` - unchanged
- `Halfsword` - 7 ap cost, -80% hitchance instead of -65%
- `Mordhau` - 7 ap cost, hits to the head will stagger

**Falchions**
- `Breach` - `Slash`
> will deal an additional 15% damage vs enemies armed with polearms and melee weapons with range
- `Gash` - unchanged
- `Riposte` - unchanged

**2h Axes**
* `Split Man` - unchanged
* `Round Swing` - unchanged
* `Split Shield` - unchanged
* `Haftstrike` - a weak but quick attack with the haft 
> costs 4 ap, 12 fatigue and does 30% damage, the ap cost reduces by 1 with each successful attack this turn by **other** skills 

**2h Hammers**
* `Smite` - unchanged
* `Shatter` - unchanged
* `Split Shield` - unchanged
* `Obliterate` - exceptionally strong slow hammer attack - added to 2h hammer
> 6 ap, 30 fatigue, 150% damage and 33% lower threshold to inflict injury
> -75% chance to hit increased, +25% from mastery and +50% against targets being rooted
> staggers on hit and hitting already staggered enemies will stun them

**Handgonnes**
* `Fire Handgonne` - unchanged
* `Reload`
* `Line Them Up`
> 3 (4 with mastery) tile shot in a straight line, does 25% more damage

**Sword Cleavers**
* Two Handed Saif, Scimitars and Khopesh are now all purely cleaver weapons
* `Hew` - split attack which does 50% of it's damage to both the body and the head, regardless of chance to hit head
> 35% base penetration, 6 ap, 20 fatigue
* `Harvest` - two tile swing which applies 5-10 bleeding damage, deals an additional 20% damage when the target is bleeding
> 25% penetration, 6 ap, 30 fatigue cost
* `Decapitate`
> 6 ap, 30% armor penetration, 30 fatigue cost
* all of these weapons have had their durability, price and damage bumped (damage by ~20 points)

**Crossbows**
* gain `Piercing Shot` by default
* `Strafing Shot` gains a new icon

**Shortbows**
* gain `Cascade`
> the Initiative difference between you and the target will be added as additional damage

**Bolas**
* `Throw Bola` can now `Constrain` your target
> `Constrained` - additional 2 ap and 5 fatigue per tile traveled (we know you think goblins are easy)

**Firelance**
* `Thrust`
* `Heartseeker`
* `Ignite Firelance`
* `Spearwall`

**Goblin Pike**
* `Rupture`
* `Repel`
* `Skewer`

**Goblin Spear**
* `Breach`
* `Rupture`
> 1 tile range, 5 ap - can be reduced to 4 ap with mastery, 13 fatigue cost, 25% armor penetration
* `Skewer`

**Glaives (not militia)**
* `Great Slash`
* `Rupture`
> 1 tile range, 5 ap - can be reduced to 4 ap with mastery, 13 fatigue cost, 25% armor penetration
* `Skewer`

### New recipes

- new silk blueprint
- 3 new gold ingot blueprints
- 3 new silver ingot blueprints

## Various

- additional info is now provided on support skill including if the skill is considered an attack, it's range and the maximum level difference
- african male heads have been updated and adjusted to start showing up on brothers
- bros in training hall with no training options are now hidden from the list
- training hall now shows the current veteran trait while Merciless Regimen trait reroll option is on the list

## Bug Fixes

- possible fix for ai rotation crashes
- fixed an error giving higher scaling to starts that have less than 3 characters
- fixed an error with gear scaling using sell price instead of value
- fixed incorrect time and item count tooltips on the camp screen
- fixed rerolling trait into the same trait during merciless regimen
- fixed crafting window not updating components properly
- fixed white wolf scaling
- fixed white wolf pet spawning as hostile
- fixed bandit army contract incorrectly assuming raiding party on load
- fixed bandit army contract reveal on killing instead of sparing
- fixed vala fury incorrectly affecting brothers at distance of over 3 with full effect of fury chant
- fixed shop named item sell warning dialog (icon layering, runed items)
- fixed female bodies generating with non-matching combinations of body and head colors

### For modders:

> deleted `legend_haunted_01_trait`, `legend_haunted_02_trait`, `legend_haunted_03_trait`, `legend_haunted_04_trait`, `legend_haunted_05_trait`, `legend_haunted_06_trait`

- you can assign scaling on the origin itself with the `BrotherScaling` property
> look at `militia_scenario` and `lone_wolf_scenario`

- `LegendKnifeplay`, `perk_legend_knifeplay` perk has been deleted
- `LegendCascade`, `perk_legend_cascade` perk has been deleted
- `LegendPiercingShot`, `perk_legend_piercing_shot` perk has been deleted
- Bandit Warlord renamed to Robber Baron
> `LegendBanditWarlord` -> `LegendRobberBaron`
> `legend_bandit_warlord` -> `legend_robber_baron`

- `longsword` now refers to longsword instead of greatsword
- `greatsword` and `named_greatsword` now refers to greatsword instead of zweihander
- `legend_zweihander` and `legend_named_zweihander` are now the zweihander
- `legend_named_longsword` is the newly added named longsword
- hopefully this clears up the confusions about 2h swords with minimal confusion to the player

```
legend_bandit_warlord.nut -> legend_robber_baron.nut
::Const.EntityType.LegendBanditWarlord -> ::Const.EntityType.LegendRobberBaron

```

Item refactors:

```

Added a new way of defining outfit variants: for example [1, "vanity/legend_helmet_southern_noble_crown", [1,2,3]], where variants can be now defined as an array.

A number of armor name refactors and normalization to use the same value in the name field and the .pngs, removing the brush field and separating
items that used the same brush name into standalone definitions. Note that items marked as 'separated' have their variant numbering restarted from 1.
The .pngs have also gone necessary changes, see the link below for more details (includes removal of bust_ prefix).
For clarity, legend_armor is prefixed at make_legends_armor level and should be referenced as such while building outfits.
Description changes for both armors and helmets.
Added named helmet bases support.
Refactored vanity_lower -> vanity in outfits and lowervanity defs field to lower, IsLower to Lower, created IsLower() helper function.
Lower layers are now available for helms and masks.
The display ordering is as follows:
VanityLower -> VanityLower2 -> Head -> Helmet -> HelmLower -> TopLower -> Helm -> Top -> Vanity -> Vanity2
Chain, Plate, Tabard and Cloak layers are now displayed on bodies.
Base, Chain, Helm, Vanity layers are now displayed on bodies.
Added template definition for armor's brush_only_layers to define armors with custom size via front/back sprites.
Changed named helmet and armor fields to an object for better readability (for armor min and max CON have been reversed, so both helmets and armor work the same way).

Armor refactors in legend_armor defs.py: 
https://github.com/Battle-Brothers-Legends/Legends-public/commit/7e2a567abdfc71395283994a488e3150d47b53a0

legend_ancient_cloth -> ancient_cloth
legend_ancient_cloth_restored -> ancient_cloth_restored
legend_apron_butcher -> apron_butcher / separated from legend_apron
legend_gladiator_harness -> southern_gladiator_harness / moved over from vanilla
legend_gambeson -> gambeson / normalized the numbering to 1-40 from 0-39
legend_gambeson_plain -> removed / defined in the new way in outfits as [weight, gambeson, [1,2,3]]
legend_gambeson_named -> gambeson_named
legend_padded_surcoat -> quilted_aketon / separated from legend_gambeson, renamed to better fit it's role as L0
legend_padded_surcoat_plain -> removed, see legend_gambeson_plain
legend_peasant_dress -> peasant_dress
legend_robes -> robes / separated from legend_robes
legend_vala_dress -> vala_dress
legend_vala_robe -> vala_robe
legend_armor_rabble_fur -> fur_rabble
legend_robe_magic -> robes_magic
legend_robes_wizard -> robes_wizard
anatomist_robe -> robe_anatomist
legend_robes_nun -> robes_nun / separated from legend_robes
legend_sackcloth_tattered -> sackcloth_tattered / separated from legend_sackcloth
legend_sackcloth -> sackcloth / separated from legend_sackcloth
legend_sackcloth_patched -> sackcloth-patched / separated from legend_sackcloth
legend_bandages -> bandages
legend_tunic -> tunic
legend_tunic_wrap -> tunic wrap
legend_tunic_collar_thin -> tunic_collar_thin
legend_tunic_collar_deep -> tunic_collar_deep
legend_dark_tunic -> dark_tunic
legend_tunic_noble -> tunic_noble
legend_tunic_noble_named -> tunic_noble_named
legend_southern_robe -> southern_robe
legend_knightly_robe -> knightly_robe
legend_southern_gambeson -> southern_gambeson
legend_southern_split_gambeson -> southern_split_gambeson
legend_southern_tunic -> soutern_tunic
legend_southern_noble_surcoat -> southern_noble_aketon
legend_fleshcultist_tunic -> fleshcultist_tunic
legend_armor_ancient_double_mail -> ancient_double_mail
legend_armor_ancient_mail -> ancient_mail
legend_armor_basic_mail -> basic_mail
legend_armor_hauberk -> hauberk
legend_armor_hauberk_full -> hauberk_full
legend_armor_hauberk_full_named -> hauberk_full_named
legend_armor_hauberk_sleevless -> hauberk_sleeveless
legend_armor_mail_shirt -> mail_shirt
legend_armor_mail_shirt_simple -> mail_shirt_simple
legend_armor_reinforced_mail -> reinforced_mail
legend_armor_reinforced_mail_shirt -> reinforced_mail_shirt
legend_armor_reinforced_rotten_mail_shirt -> reinforced_rotten_mail_shirt
legend_armor_reinforced_worn_mail -> reinforced_worn_mail
legend_armor_reinforced_worn_mail_shirt -> reinforced_worn_mail_shirt
legend_armor_rusty_mail_shirt -> rusty_mail_shirt
legend_armor_short_mail -> short_mail
legend_southern_cloth -> southern_cloth
legend_southern_padded_chest -> southern_padded_chest
legend_southern_mail -> southern_mail
legend_armor_leather_brigandine -> leather_brigandine
legend_armor_leather_brigandine_hardened -> leather_brigandine_hardened
legend_armor_leather_brigandine_hardened_full -> leather_brigandine_hardened_full
legend_armor_leather_brigandine_named -> leather_brigandine->named
legend_armor_leather_jacket -> leather_jacket
legend_armor_leather_jacket_named -> leather_jacket_named
legend_armor_leather_studded_jacket_named -> leather_studded_jacket_named
undertakers_apron -> apron_undertakers
legend_armor_leather_jacket_simple -> leather_jacket_simple
legend_armor_leather_lamellar -> leather_lamellar
legend_armor_cult_armor -> cult_armor
legend_armor_leather_lamellar_harness_heavy -> leather_lamellar_harness_heavy
legend_armor_leather_lamellar_harness_reinforced -> leather_lamellar_harness_reinforced
legend_armor_leather_lamellar_heavy -> leather_lamellar_heavy
legend_armor_leather_lamellar_heavy_named -> leather_lamellar_heavy_named
legend_armor_leather_lamellar_reinforced -> leather_lamellar_reinforced
legend_armor_leather_noble -> leather_jacket_fine
legend_armor_leather_padded -> leather_padded
legend_armor_leather_riveted -> leather_riveted
legend_armor_leather_riveted_light -> leather_riveted_light
legend_armor_leather_scale -> leather_scale
legend_armor_plate_ancient_chest -> plate_ancient_chest
legend_armor_plate_ancient_chest_restored -> plate_ancient_chest_restored
legend_armor_plate_ancient_gladiator -> plate_ancient_gladiator
legend_armor_plate_ancient_harness -> plate_ancient_harness
legend_armor_plate_ancient_mail -> plate_ancient_mail
legend_armor_plate_ancient_scale -> plate_ancient_scale
legend_armor_plate_ancient_scale_coat -> plate_ancient_scale_coat
legend_armor_plate_ancient_scale_harness -> plate_ancient_scale_harness
legend_armor_plate_ancient_scale_coat_restored -> plate_ancient_scale_coat_restored
legend_armor_plate_ancient_scale_harness_restored -> plate_ancient_scale_harness_restored
legend_armor_plate_chest -> plate_chest
legend_armor_plate_chest_rotten -> rotten_plate_chest
legend_armor_plate_cuirass -> plate_cuirass
legend_armor_plate_milanese, legend_armor_plate_triangle, legend_armor_plate_krastenburst -> merged into legend_armor_plate_full_greaves as variants
legend_armor_plate_full -> plate_full
legend_armor_plate_full_greaves -> plate_full_greaves
legend_armor_plate_full_greaves_named -> plate_full_greaves_named
legend_armor_plate_full_greaves_painted -> plate_full_greaves_painted
legend_armor_scale -> scale
legend_armor_scale_coat -> scale_coat
legend_noble_scale -> noble_scale
legend_armor_scale_coat_named -> scale_coat_named
legend_armor_scale_coat_rotten -> rotten_scale_coat
legend_armor_scale_shirt -> scale_shirt
legend_animal_hide_armor -> animal_hide_armor / note: barb armors are still using vanilla graphics for the time being
legend_heavy_iron_armor -> heavy_iron_armor
legend_hide_and_bone_armor -> hide_and_bone_armor
legend_reinforced_animal_hide_armor -> animal_hide_armor_reinforced
legend_rugged_scale_armor -> rugged_scale_armor
legend_scrap_metal_armor -> scrap_metal_armor
legend_thick_furs_armor -> thick_furs_armor
legend_thick_plated_barbarian_armor -> thick_plated_barbarian_armor
legend_thick_plated_barbarian_armor_named -> thick_plated_barbarian_armor_named
legend_bronze_armor_named -> unused
legend_southern_named_golden_plates -> unused
legend_southern_named_plates -> southern_named_plate / in place of above legend_southern_named_golden_plates
named_emperors_armor -> unused
davkul -> unused
legend_southern_plate_full -> southern_plate / it had the stats and description of southern plate
legend_southern_plate -> southern_plate_full / it had the stats and description of full southern plate
legend_southern_padded -> southern_padded
legend_southern_arm_guards -> southern_arm_guards
legend_southern_strips -> southern_strips
legend_southern_leather_jacket -> southern_leather_jacket
legend_southern_leather_plates -> southern_leather_plates
legend_southern_leather_scale -> southern_leather_scale
legend_southern_scale -> southern_scale
legend_diviner_jacket_named -> diviner_jacket
legend_fleshcultist_jacket -> fleshcultist_jacket
legend_shoulder_cloth -> shoulder_cloth
legend_noble_shawl -> noble_shawl
legend_dark_wooly_cloak -> cloak_wooly_dark
fur_cloak -> cloak_fur
legend_armor_cloak_common -> cloak / separated from legend_armor_cloak_common
cursed_cloak -> cursed_cloak
legend_armor_cloak_crusader -> cloak_crusader / separated from cloak
legend_armor_cloak_heavy -> cloak_heavy / separated from cloak
legend_armor_cloak_noble -> cloak_noble / separated from cloak
dukes_cloak -> cloak_duke
legend_sash -> sash
legend_southern_scarf -> southern_scarf
legend_religious_scarf -> religious_scarf
legend_animal_pelt -> animal_pelt
legend_southern_scarf_wrap -> southern_scarf_wrap
legend_common_tabard -> tabard / separated from legend_tabard
legend_noble_tabard -> tabard_noble / separated from legend_tabard
legend_southern_wrap_right -> southern_wrap_right
legend_southern_wrap_left -> southern_wrap_left
legend_southern_wide_belt -> southern_wide_belt
legend_noble_vest -> noble_vest
legend_southern_wrap -> southern_wrap
legend_southern_shoulder_cloth -> southern_shoulder_cloth
legend_southern_overcloth -> southern_overcloth
legend_southern_tabard -> southern_tabard
legend_diviner_tabard -> diviner_tabard
legend_fleshcultist_tabard -> fleshcultist_tabard
named_emperors_cloak -> cloak_emperors_named
named_emperors_armor -> armor_emperors_named

Armors defined via manual scripts:
cloak_spider -> removed
cloak_lindwurm (added to defs)
cloak_stollwurm (added to defs)
cloak_serpent (added to defs)
cloak_basilisk (added to defs)
cloak_hexe (standardized for defs)
cloak_redback (added to defs)
cloak_cursed (warlock item, added to defs, reformed into a cloak)
armor_davkul_named (added to defs)
pauldrons (added to defs)
pauldrons_belt_shield (added to defs)
pauldrons_bone_platings (added to defs)
pauldrons_chain_and_mail (added to defs)
pauldrons_double_mail (added to defs)
pauldrons_gladiator_light (added to defs)
pauldrons_gladiator_heavy (added to defs)
pauldrons_heavy (added to defs)
pauldrons_heraldic_plates (added to defs)
pauldrons_joint_cover (added to defs)
pauldrons_leather (added to defs)
pauldrons_leather_neck (added to defs)
pauldrons_mail_patch (added to defs)
pauldrons_metal (added to defs)
pauldrons_metal_plates (added to defs)
pauldrons_named (added to defs)
pauldrons_padding_light (added to defs)
pauldrons_protective_runes", "min" : 1 (added to defs)
pauldrons_skull_chain (added to defs)
pauldrons_spiked_chain (added to defs)
pauldrons_stag" (added to defs)
pauldrons_strong" (added to defs)
pauldrons_swan (added to defs)


Old and unlayered armored scripts removed:
legend_named_warlock_cloak
legend_redback_cloak_upgrade
legend_named_warlock_hood
legend_armor_hexe_leader_cloak_upgrade
legend_armor_redback_cloak_upgrade
legend_lindwurm_armor
legend_black_leather_armor
legend_brown_coat_of_plates_armor
legend_golden_scale_armor
legend_green_coat_of_plates_armor
legend_heraldic_mail_armor
legend_named_bronze_armor
legend_named_golden_lamellar_armor
legend_named_noble_mail_armor
legend_named_plated_fur_armor
legend_named_sellswords_armor
legend_named_skull_and_chain_armor

Helmet refactors:
basinet -> bascinet
bronze_helm -> unused
legend_armet -> armet
legend_frogmouth -> frogmouth
legend_frogmouth_close -> frogmouth_named
southern_named_conic -> southern_conic_named
southern_cap_dark -> merged into southern_cap
legend_ancient_gladiator -> ancient_gladiator
legend_ancient_legionaire -> ancient_legionary_helm
legend_ancient_legionaire_restored -> ancient_legionary_helm_restored
dentist_helmet -> unused
legend_armet_01_named -> armet_named
leather_hood_barb -> barb_hood_leather
helm_adornment_rotten -> rotten_helm_adornment
faceplate_winged -> separated into faceplate_winged, faceplate_winged_full and faceplate_winged_long
faceplate_full_01_named -> faceplate_winged_full_named
faceplate_gold, faceplate_full_gold -> integrated into winged faceplates
added -> rotten_great_helm_named
added -> facemask_named
noble_southern_crown -> southern_noble_crown
noble_southern_hat -> southern_noble_hat
faction_decayed_helmet -> rotten_faction_helmet
thick_braid_rotten -> rotten_thick_braid
wallace_sallet -> cervelliere / renamed to better fit the graphics
deep_sallet -> deep cervelliere / renamed to better fit the graphics
enclave_great_bascinet -> enclave_peaked_bascinet / renamed to fit the name used in game
enclave_great_bascinet_visor -> enclave_peaked_bascinet_visor / renamed to fit the name used in game
enclave_venitian_bascinet -> enclave_great_bascinet / renamed to fit the name used in game + typo
enclave_venitian_bascinet_visor -> enclave_great_bascinet_visor / renamed to fit the name used in game + typo
flat_top_helm_low -> flat_top_helm_rusted
flat_top_helm_polished -> removed / removing well-maintained version that only existed for 3 helms in the game
kettle_helm_low -> kettle_helm_rusted
kettle_helm_med -> kettle_helm 
kettle_helm -> removed (unused)
warlock_skull -> removed (item from defs, unused)
fencerhat and fencer_hat -> merged into fencer_hat

Helmet added via manual script:
warlock_skull (added to defs)

Old unlayered helmet scripts removed:
legend_demonalp_helmet
legend_mountain_helmet
legend_redback_helmet
legend_skin_helmet
legend_stollwurm_helmet
legend_white_wolf_helmet
```

Following trees were removed, refer to `z_perks_tree_enemy.nut` for replacements:

```
::Const.Perks.GhoulTree
::Const.Perks.DirewolfTree
::Const.Perks.SpiderTree
::Const.Perks.LindwurmTree
::Const.Perks.SchratTree
::Const.Perks.HexenTree
::Const.Perks.AlpTree
::Const.Perks.SkeletonTree
::Const.Perks.ZombieTree
::Const.Perks.VampireTree
::Const.Perks.OrcsTree
::Const.Perks.OrcTree
::Const.Perks.GoblinTree
::Const.Perks.UnholdTree
::Const.Perks.CaravanTree
::Const.Perks.MercenaryTree
::Const.Perks.NoblesTree
::Const.Perks.OutlandersTree
::Const.Perks.BanditTree
::Const.Perks.BarbarianTree
::Const.Perks.ArchersTree
::Const.Perks.ArcherTree
::Const.Perks.SouthernersTree
::Const.Perks.NomadsTree
::Const.Perks.MysticTree
```

17.0.8
The following lower-tier enemies now have randomized perks (similar to character-unit backgrounds):
- Peasants, Caravan Guards + Hands, Bandit Rabble + Thugs + Poachers
- Each enemy is given a "level", which dictates how high in the perk tree they can get perks
- Each enemy is given an amount of perk-points, unlike players this isn't necessarily dictated by level. e.g. Caravan Guards + Thugs could randomly roll to be the same level, but not always have the same amount of perks
- Each enemy is given different lists of what they can roll, e.g. a Caravan Guard or Hand could roll Bags and Belts, however a Bandit could not
- Units are given "defensive" perks first, so for things like Bandit Rabble you might tend to see things like Meek very often
- Enemies are then given a "tree" based on what they could possibly roll, similar to player backgrounds the tree that they roll affects their stats, e.g. an enemy that rolled the Large tree has slightly lower melee defense and slightly higher health
- (Seer/Xytu) is looking for feedback on this setup, things that seem too strong or seem too weak compared to previous builds, and perks that seem out of place on units. 

17.0.7
Permanent injuries removed from training tent injury pool, however:
- trainees now additionally get exhausted about as often as they get injured
- If you put an injured person in to train and they get injured again, it will be permanent 
- The same fate awaits if they train while exhausted, drunk, hungover, irritable or have a headache 
Gatherering rate reduced, it had escaped the nerfs of the other tents 

Fixes error where Krastenbrust plate and noble tabards didn't spawn 
Fixes error where gold nugget couldn't be found when completing an orc camp 


17.0.6
Fixes crashes when fighting noble guard, men at arms, manhunter handgonners and manhunter veteran handgonners.
Fixes error if a caravan arrived with no items
Fixes Camp Kitchen not working properly when upgraded
Fixes Heraldic plates not having graphics
Fixes instance where faction helmets wouldn't load
Fixes more issues with scars and warpaint not loading correctly
Balance:

Nine tails flogging can target three tiles
Thieves and assassins guaranteed bow skills so they can always act as lookouts for your party


17.0.5
Fixes

Fixes errors with women not having scars, tattoos and warpaint. This stops the cause of some corrupted saves and graphics issues
Fixes instances where noble and manhunter parties couldn't attack or be attacked.
Fixes log errors from caravans exporting invaluable items, this fixes some instances of towns not being enterable
Fixes Steelbrow not working correctly
Fixes vampires taking too little damage from most weapons
Fixes log errors from parties not knowing where they came from
Fixes the noble joiner event from giving both disloyal and loyal to the recruit
Fixes a typo in the 'helpful' perk
Fixes perfect fit not applying the initiative bonus correctly
Balance

Big game hunter reworked: gain an additional modifier that deals bonus damage based on the target's missing health. When not fighting beasts, gain +10% ranged weapon damage but no additional modifier. Only works with ranged weapons.
Ambidextrous does not reduce AP cost until you have mastery, also doesn't apply to attacks of opportunity
Buffs debilitate by reducing the fatigue cost, making it so that it is not lost on miss and adds +15% damage

Version 17.0.4

Caravans can be a bit better guarded
Buffs debilitate by reducing the fatigue cost and making it so that it is not lost on miss. Also adds +15% damage against debilitated targets

Fixes

Fixes an issue where cities couldn't be entered due to an Australian mispronouncing liquor as liguor
Fixes a crash when a spiked collar died
Fixes scaling beggar sometimes having too many perks to fit on the screen
Fixes named bladed pikes not appearing
Fixes nose plate not loading in battle or buildings
Fixes crowns not appearing in the black market
Fixes a typo in the named bladed pike's ID that was causing it to be incorrectly referenced.
Fixes incorrect instance of cultists not getting an offhand item assigned in battle
Fixed and issue where refugees and supply caravans didn't know where they had come from
Fixed a caravan error when world economy was disabled
Fixed and issue with faction helmets not loading

17.0.3
Unarmed tree perks reordered
Inquisition undead crisis made stronger, and made the fight undead ambition available  
Fixed Adaptive sometimes not giving you a perk tree
Fixes error with clarity rune not spawning in Black Market
Fixes beasts not spawning because they were checking if they were allowed in the tundra 
Fixed Small Target defense values not adding up correctly until you get into battle 
Fixed an error with padded leather armor not spawning 


17.0.2  

Duelist also gains half benefit from the offhand crossbow 
Pacifist moves to tier 1 to allow conscientious objection early 
Skull chain reduced to +5% chance to hit the head 

**Fixes** 
Fixes scenario mode
fixed crash in tactical state from campaign menu issue
fixed adaptive not granting the Shovel perk tree
fixed error in Hidden perk if no armor is equipped 
fixed rare helmets not spawning in black market 
fixed log error from helmet antlers
fixed log errors from a missing blackmarket image
fixed log errors from greater evil live phase 
fixed log errors from campaign menu module 
fixes from 17.0.01: 
fixes missing image for black market 
fixes greater eveil log spam
fixes menu module error 

**changes missed in v17 patch notes**
Clarification - food consumption rate not increased. This was reverted and patch notes not updated.
Training can now rarely result in a permanent injury. Brain damage, a broken knee or a missing finger. 
Unarmed tree perk order shifted around 
Hand crossbow available in the bowyer event if you have an inventor 
Wooden stake condition increased to support witch hunting
Legendary creature rewards buffed and appear in slightly smaller groups. 


**reminder**
Many mods may be broken 
- more save slots 
- woditor
- PTR 


## 17 Wildlands Warriors

**Environment**
-Greater variety of trees, grasses, bushes, logs and flowers on the world map 
-Forest biomes now blend into each other to create more natural looking terrain
-Marshes can sometimes be lush Wetlands with a new tactical map type. This is more common near forest edges 
-Kobolds can now found in Wetlands, where they disapear into the undergrowth while their dart guns waylay you
-You can try them out in a new tactical scenario 'Kobold Swamp'
-Beasts can now sometimes roam well outside their usual territories, this includes legendary beasts. 

**Hats**
Vanity:
-Undertaker's Hat
-Torse in 6 colours 
-Rotten Torse 
-Physician's Hood 
-Chaperon in 9 colours 
-Felt Chaperon in 9 colours

Top:
-Physician's Mask 
-Helm Adornment
-Tarnished Helm Adornment
-Undertaker's Scarf

Helm:
-Full Helm
-Kettle Hat
-Guilded Sallet
-Sir Giles Helm 

Hood:
-Beak Hood
-Full Mask 

**Armors** 
Cloth:
-Anatomist Robe 
-Wanderer's Coat
-Knightly Robe in 8 colours 
-Magician's Robe expanded to 6 colours

Plate:
-Heavy Mail in 14 colours
-Noble Scale in 6 colours 
-Undertaker's Apron

Chain:
-Wild scale 

Cloak: 
-Anatomist Hood
-Decorative Cowl in 11 colours 
-Duke's Cloak in 4 colours
-Fur Cloak in 4 colours  
-Relic Hood  in 10 colours 
-Religious Scarf in 4 colours 
-Tabbed Cowl

Attachments:
- Amulet Coif - +3 resolve and taunts enemies in battle 
- Spiked Coif - +3 mdef -10 init 20 condition -3 stamina 
- Skull Chain - +10% chance to hit head, +1 fatigue per tile moved 
- Sacred Shield - +5% resolve 
- Iron Pauldrons, Heavy Pauldrons, Strong Pauldrons, Stag Pauldrons, Swan Pauldrons and Guilded Pauldrons

**World economy**
Caravans now take goods out of each building's inventory of the town they leave, carry the goods in their inventory, and deliver the goods into the inventory of the town they arrive at. Paying the origin town when they unload.
Patrols, Mercenaries, Ships, Peasants and caravans are more frequent to increase the odds of caravans making it through and towns surving and thriving.
Enemy caravan ambushes can also happen more frequently

Attached locations: 
- Increased production rates by introducing smaller versions of their trade goods. This increases the number of trade goods without overall ballooning trade values
- New items produced are: Fresh fish, Fresh milk, gem shards and fur scraps
- have expanded descriptions to explain what they do for the town.
- Rebuilding can happen more freuqently 

**Camp Balance**
Camp adjusted to make visiting cities more appealing, contributing to their economy. 
You'll now need an upgraded tent to get full benefit from camping.  

Healing:
- Background healing rate outside camp reduced by 25%, and medicine consumption increased by 10%
- a healing tent increases healing rate by 10%, with skilled backgrounds increasing the rate and decreasing consumption
- an upgraded healing tent increases healing rate by 66%

Food:
- Background food consumption rate increased by 50% to incentivise cooking
- Hunting tent renamed to Camp Kitchen to better reflect its role, description updated to explain what it does  
- Upgraded kitchen now allows production of mead, porridge, pudding and pies, while also increasing the hunting rate and chance of getting better foods.
- Assigned cooking backgrounds have a small chance to produce cured goods without a cooking perk, though the perk drastically increases the chances.
- It is still possible to improve food using spices in the crafting tent. 

Training: 
- Training speed halved, upgrading the tent doubles the rate back to current
- Training can now rarely result in a permanent injury. Brain damage, a broken knee or a missing finger. 

Gathering:
- Description updated to explain what it does, making it clearer you're offsetting medicine consumption rate. 
- miners and woodsmen sent to gather will return smaller versions of their resources until they're high level.
- no longer requires both apocatheries and brewers to produce potions. Instead needing apocatheries and upgraded tent 

Repair: 
- rate slowed by 33% outside camp, camp passive repair rate decreased closer to normal rate, mercenaries assigned and skills increase the rate further
- upgraded tent multiplies the rate by another 33% while decreasing tool use by 33%. Description improved

Scrap 
- item durability required to produce a tool nerfed to 30 from 15.   Upgrading the tent reduces this by 66%


**Noble armies**
Nobles have much smaller armies with harder high tier units closer to Orc Elites 
Fencers, Halberdiers and Slingers are all stronger and appear later in your campaign. 
New unit: Noble Guard - High tier with plate armor 
New unit: Man at Arms - Very high tier with decorated armor and new helmets 
You can try them out in a new tactical scenario 'Noble Camp' 


**Background changes**
A few outlier backgrounds have been brought back closer to average stat ranges to increase the variety of compositions. 
Arbelester loses 5 stamina and 10 initiative, hiring cost increased. To make them a bit less powerful without impacting their core benefits
Beggar gain up to 2 mdef and 3 ranged defense, from years taking abuse on the streets
Cannibal gains 5-10 melee attack, 5-8 initiative and 3-2 hitpoints. To make the trade-off more worthwhile
Cripple gain 0-5 resolve and 0-5 fatigue, a little more likely to persist through their hardship. still not great.
Eunuch gains  5-15 initiative 0-5 hitpoints and 0-10 bravery, they gain situational advantages, and can be a bit less frail, but still aren't fighters.
Foot soldier loses -5 ranged skill and -5 initiative,  hiring cost increased.  A bit less dominating without losing their core benefits
Historians gain 0-5 bravery, 0-7 melee skill, -3-3 Mdef, -6-6  Rdef, -5-5 Init.  This increases variability, making it possible to rarely find some who know a little bit about fighting, but also possible for them to be worse
Maids gain 0-10 Bravery, 0-5 ranged defense, 0-10 initiative. More likely to stay by your side and dodge thrown objects.
Shieldmaiden loses -2 melee and ranged skill, and increased daily cost by 5. Still very strong defenses, but less oppressively powerful in all areas.  
Troubadour gains 8-5 Fatigue, loses ~5 hitpoints, gains 2 melee defense and 3 ranged defense, this brings their more in line with a female ranged version of a minstrel.  
Warrior hiring cost increased. They are still quite powerful, but you'll need to pay for it. 
Widow and widower gains 5 melee defense, self defense skills earned through the years in short abusive relationships since their partner died.  

**Perk Changes**
Weapon perk groups now more strongly influence stats for each recruit. This should result in more recruits being able to use their weapon perks. 
New Perk - Small Target: Gain +100 Melee and Ranged defences. Lose 1 point for every point of armor and health you have
New Perk - Fashionable: You can wear tabards, cloaks and helmet vanity layers without negatively impacting Small Target
New Perk - Meek: Gain %100 lucky chance to force an enemy to reroll a successful attack. Lose 1% for every point of melee and ranged defense you have, not counting perks like Small Target.
New Perk - Adaptive: add a new group of perks to your perk tree based on what is currently equipped in your hands. Found in the Intelligent Perk Group
New Perk - Recuperation: Heal 2 hp and 2 fatigvue per turn. Found in the Sturdy Perk Group
New Perk - Helpful: Gain the ability to freely give items from your bag to allies. Foudn in the Organised perk group
Lookout now enables autopause when character is assigned to the scout tent
Deulist now works with parrying dagger and buckler
Fortified mind moved from intelligent to sturdy perk group
Backflip also increases the range of leap, stacking with the existing range increase from staff mastery 
Fixed an issue where duplicate perk trees were resulting in some recruits having too few perks. 


**Trait changes**
These changes mainly serve to reduce the impact of extreme traits. 
New Trait - Nocturnal - The negatives and positives from night and day are reversed 
New Trait - Pugilist: +10% chance to hit the head, and +5% melee skill, but -10% experience gain. A counterpoint to pragmatic and predictable
New Trait - Deceiver: +0.15% barter, +20% chance to have an attacker require two successful attack rolls, +50% daily wage
New Trait Event - Reserve becomes Glutton - with event art - This creates a cycle of events, where people in reserves can become gluttons, gluttons can become fat and the fat can be lost over time.  The more people you have in reserve, the more likely this is to happen.

Addict Trait: Withdrawals now give +10% Melee Skill as they lash out in anger. Other negatives remain. A minor mitigation on a still bad trait. 
Craven Trait: Provides +5 ranged defense in addition to the existing -10 Resolve. Always looking for the exit makes them better at spotting incoming fire. 
Deathwish Trait:since they don't care about being hit or injured, it now also lowers their melee defense by -3. The benefits of this trait were huge, it is now a mixed bag.  
Impatient:Now has -5% melee defense in addition to always acting first. The benefits of acting first are huge, but perhaps they should have waited to avoid being hit. 
Insecure Trait:adds +5% to Defenses as they cower for cover in addition to the existing never being at confident morale 
Peaceful Trait: adds +5% to Defenses in addition to the -5 to attack skill. While they won't attack and still start out poor fighters, if they train in self defense they can get quite good at peaceful self defense. has a new icon to stop duplicating another trait. 
Pragmatic Trait: Lowers from -20% to -10% chance to hit the head as it was nearly stopping all head hits. Retains skill bonuses. You can still reach similar levels of body hit, but you'll need both traits.    
Predictable Trait: Raises from -5% to -10% chance to hit the head, retains -5 initiative penalty. Reduces how much worse than pragmatic this was. 
Unredictable Trait: Raises from +5% to +10% chance to hit the head. More in line with predictable, pragmatic and pugilist. 
Double Tongued Trait: 
- Lowered from 10% to 5% chance to depress company morale each battle
- Mercenaries who are Pessimistic, Superstitious, Paranoid, Traumatized, or have a Deathwish are strangely inspired by these dark speeches and gain +2AP for the first turn.
- Characters with this trait can now stop the children's crusade event - with event art 

**Retinue changes**
Implemented a new requirement system for retinue, incorporating legends backgrounds and perks
Changes to the UI screen of world_campfire_screen_hire_dialog_module.js to fit with the use of the new requirement system for retinue.
Converted all scripts in retinue/followers folder to use the new system.
'Stolen Documents' now has an alternative requirement: 'Raid 3 caravans'.
'Training Dummies' doesn't require certain specific backgrounds to have a permanent injury. Has has an alternative requirement: 'Won 50 battles'.
'Meeting Point' has an alternative requirement: 'Negotiated for the payment of contracts 10 times'.

**Visual Changes:**
Visual pass on legends weapons and shields to more closely follow Overhype art process guides, reducing blur, colour issues, and alignment issues.
Alignment pass on sallets, armets and faceplates. 
Most decorative layers had their condition and value reduced. 
Undead facemask helmets moved to top layer so they can be stacked on helmets
The emporer's wreath helmet now has a wreath 
Updated Legends event art 
Bear graphics updated 
Parrying daggers held askew 

**Other Changes**
Noble scenario can unlock noble contracts from the start
Inquisition begins in the middle of an undead crisis 
Named items will always drop as loot even if the condition is at 0. An indirect nerf to 'Blacksmith's Tools'.
Named items now always have more durability than unamed 
More variety added to character and location names 
Legendary beasts spawn in lower numbers with an increased chance of rare drops
Rumors and camp descriptions are now gender neutral 
Simplified logic for Grand Tournament, has some additional art
Necrosavants gain a racial weakness to crossbows, in addition to massive weaknesses to wooden stakes and spiked impalers
Bandit rabble poachers have improved aim, sling damage reduced. You'll take more small hits rather than constantly being missed.  
Ijirock loses nimble on Legendary difficulty, gains colossus, fearsome, killing frenzy, last stand, underdog and slaughter
Towershield defenses changed to 25/20 from 30/15 
Minor nerf to hidden to make it less effective when heavily armored, explained in tooltip
Added fresh fish, fresh milk as products from attached locations and a recipe for Goat Curry 
Added gold dust, gold nuggest, seashells and small furs as small trade items 
Parry daggers apply parried effect when enemies miss 

**Fixes**
Repackages image brushes to improve graphics efficiency
Fixes warlock scenario not setting veteran perks correctly
Fixes bandit and lone wolf tabards which didn't exit 
Fixed Mark Target being usable on allies
Fixes Tumble not working on Great Lunge
Fixes bug where Pacifist could ruin moods at the wrong time. Now it just makes them unhappy each time they're in battle
Fixed issue where radiance rune worked up and down many levels 
Fixed an issue where sub-healthpoint healing was being rounded.  This was making tent heal skills not work as expected, and making passive healing round to zero in higher difficulties.
Fixes Blend In not reducing enemy target attraction properly. 
Fixed the most common mime errors in logs
Bandages can now heal grazes 


## Build 16.2.0, Smoke & Faith

* New Content
- Adds a new enemy type: frenzied zombies, to zombie rosters. Dev note: this should spice up the encounters in undead parties, as opposed to 30 turns of two types of zombies.
- Improved named helmet random stat rolls (increased min and max - they were often too close to normal helmets to justify their value)
- Noble fencers can now spawn as champions. Dev note: Noble parties often lacked champions, this should fill that void and make them more rewarding to fight 
- Adds a new effect to some champion enemies: Warmonger.
- Warmonger greatly increases defensive and offensive stats of their allies within a small radius. Killing the champion producing the effect removes it. Making the fight easier. Champion entities with this enabled effect are: Brigand leaders, Brigand warlords and Necromancers
- Adds a new background image for man-at-arms background
- Adds in a calculation to a ranged weapon tooltip if the entity has the close combat archer perk enabled (Thanks to WNTR Jimmy)

* Assassin origin rework;
- Adds a new world marker for assassin origin
- Tiles covered in smoke now give the 'hidden' effect identical to how a bush would.
- Adds a new background unique to this origin - the bounty hunter
- Rewrites the intro event text and many of the aspects of the starting scenario of the origin, including the story, starting perks and supplies
- Updates assassin and southern assassin skills and traits to be marginally more powerful (not specific to this origin)
- Completely reworks assassin perktree with new skills (Thanks to WNTR Jimmy and Abysscrane for most of this)

* Tweaks & Balance
- Militia melee AI will be much more reserved in engagements and prefer not to engage initially, but will frequently chase down enemies and dogpile them if they think they have an advantage. Dev note: Militia were too aggressive and often fed enemy AI resolve bonuses as a result, this change should make them less of a liability.
- Removes resilience runes from crafting
Dev note: this is part of the steel brow rework that seeks to remove some blanket immunity for both players and AI - blank immunity to effects is not an engaging mechanic and often trivialised fights where the ai relied on stuns or grabs which made them very boring to fight
- Adds wolves into kennels as a possible item to be bought
- Fixes a balance issue where named bandit leaders could spawn with named whips
- New training grounds that limits xp gain after level 11 to prevent afk xp farming. Bros after 11 can get a buff that gives more xp from their next battle. (thanks to Kvothe for this rework)
- Gave estoc a one handed sword tag but it still requires both hands. Added tooltip explaining this for better clarity.
- Favoured enemy: greater undead now gives a 5% bonus to resolve base against its associated enemies when active in addition to its old effect.
- Favoured enemy: caravan perk now grants 10% more loot dropped per instance of the perk (but only when fighting caravans). Dev note: enemies in this category were often easy enough to kill. This change sweetens the pot and allows raiding playstyles to gain an advantage.
- Hexe cloak remade. Now gives +10% resolve and +40 resistance against mental attacks.
- Trader origin now has an increased chance to find hedge knights in town rosters
- Ijirok armour now grants 25% damage resistance to ranged and throwing attacks when worn. Increases damage taken from fire attacks by 50% (for both pieces).
- Ijirok no longer has nimble, unless you are playing on Legendary combat difficulty. Dev note: Feedback was loud and clear on the Ijirok testing we did on a previous build recently - the fight was too hard and the rewards were too slim. The armour set has now been improved and the fight made slightly easier to balance the two parts out.

- Blacksmith changes:
  - Removes requirement of blacksmith from various crafted items
  - Blacksmith upkeep reduced from 50 crowns to 23
  - Blacksmith given marginally more base melee skill

- Greed perk rework:
        OffensiveMultiplier = from 18.0 -> 4.0 per 10K
        DefensiveMultiplier = from 2.0 -> 5.0 per 10K
        ResolveMultiplier = from 16.0 -> 3.0 per 10K
        Softcap is at 50K crowns, which grants half the bonus to every stat increment per 10K crowns beyond this point.
        Greed tooltip updated to reflect the above.
  Dev note: Greed had very heavy scaling and could be easily exploited, this new formula still rewards bros with this perk and encourages them to accumulate wealth without making those bros pass the usability of professional fighters.

- Tweaked the parrying dagger (named and normal) values to be more consistent. Item description made more clear. Dev note: Some named parry daggers could roll better than shields, which wasn't fair on shield users.
- Tweaked the crusader origin starting event to be less cluttered
- Upped the durability of the greenwood schrat's shield from 64 to 128 (NOT the player shield)
- Enemies with greenwood schrat racial types (hexe coven leaders + Greenwoods) now take +50% damage from fire based attacks (compared to none from before, as normal schrats take +33%) and also return 15% of the melee damage received to the attacker.
- Fixes the cabal deathly spectre trait from reading struck down bros as dead bros and turning them into zombies
- Allows converted cultists to gain deathly spectre when converted
- Gives an additional +10 melee skill to cultists, graverobbers and gravediggers when recruited by the Cabal.
- Fixed an issue where zombie action points were displayed as '-3/6' on some occasions - they will now display correctly as 6/6 or lower
Dev note: Issues with potential recruits being too weak and there not being any buildable focus are frequent points of feedback of the Cabal origin. Cultists gaining additional stats should allow a better focus to be had for lategame company building. The main cabal issues have now been fixed and should be more well rounded off. Some issues still remain but this origin will get new specific events and content at a later date.
- Cultist recruits from the cultist origin now gain +10 melee skill by default when hired or converted
- Cultist Magister now has a much higher chance to spawn in the cultist origin
- Starting cultists in the cultist origin now have +10 Melee skill at the start
- All cultists should now have a chance to spawn as female as intended (thanks to Rainor)
- Recruitment rules will now properly apply to cultists in this origin (thanks to Rainor)

- Random party tweaks;
  - Removes magic origins from random party
  - Adds in missing southern backgrounds to random party
Dev note: Magic backgrounds were not functioning as intended and now shouldn't spawn in random party starts, they were a large source of bug reports that will be mostly fixed when magic is reintroduced later on. You can now get both the southern backgrounds legends and vanilla adds in via this start now as well. Don't worry it is still possible to spawn with a donkey.

- Composure & Stalwart perks removed from all player backgrounds, Steel brow reworked to provide immunity to stuns and turn them into dazes instead. Dev note: flat immunity was very game-y and broke some fights quite substantially in terms of balance  (see: orks). Instead we wanted to draw focus back on some perks that were often not picked due to them underperforming and make them more powerful.

* QoL Changes
- The amount of brothers listed on the roster tooltip is now limited to 12 (Thanks to Darxo)
- Zombies summoned by the player now have poison immunity
- All favoured enemy perks have been reformatted to be more clear. Dev note: all of these perks were very messy and due for housekeeping. Hopefully these are more digestible to read - some players were put off by the number of words in these skills.
- All favoured enemy perk titles have been changed to singular as opposed to plural - before they were an mix of tenses
- Favoured enemy: Vampires renamed to 'Favoured enemy: Greater Undead' to reflect that this group also contains ghosts, embalmed and banshees in addition to necrosavants
- Favoured enemy: bandits renamed to 'Favoured enemy: Brigand'
- Favoured enemy: caravans renamed to 'Favoured enemy: Peasantry' to reflect that it impacts both caravans and peasants
- Corrects old information present in the training tent tooltip saying that it gave players an xp boost after training
- Typo fixes for a few items and events
- Adds in missing info to trader event explaining that the origin has an avatar and how hiring mechanics work
- Slightly shortens the guild master background text
- Changes retinue reminder event to have a minimum cooldown of 33 days (compared to vanilla 0). Event now talks about retinue as equipment rather than people
- Man-mangler weapon now has its weapon skills in the correct order (overhead -> great slash -> split shield) compared to (great slash -> overhead -> split shield)
- Terrain Modifier that are equal to 0% are no longer listed on the roster tooltip (Darxo)

- Lone wolf origin;
  - Fixed a bug where donkeys in stables could be bought for 0 crowns
  - Lone wolf now spawns with additional ranged talent stars so they may make use of ranged weapons more.
  - Melee champion event decreased from 55 days cooldown to 22 days cooldown
  - Ranged champion event decreased from 45 days to 20 days cooldown
  - Berserker event decreased from 144 days to 66 days
  - Blacksmith event decreased from 115 days to 45 days.
  Dev note: A quick fix for feedback regarding lone wolf recruits coming in too slow. I did intend more events to be made on release but making and troubleshooting them takes a considerable amount of time. More events will come and when they do these events will be adjusted again

* General Fixes
- Removes unarmed perktree from all backgrounds that have it. There is a slim chance backgrounds can still roll with it but in this manner we can ensure we do not break submods until this is reworked.
- Fixes the 'old man sells' event (Thanks to Kvothe for providing this fix)
- Removes traits that true believer should be removing on cultist origin when cultists are hired or started with
- Potentially fixes an issue where hyenas would spawn in frozen regions
- Fixes an issue where the adventuring party crusader could spawn with two stacks of the 'undead killer' trait
- Fixed an issue where a high level file was overwriting the xp modifiers of player zombies and skeletons. This has been disabled so they may be more easily managed by submodders via events, traits, etc. rather than editing a core file.
- Fixed an issue where Hexe coven leaders were not using the correct AI package to use the 'sleep' skill - hanging the game on their turn.
- Fixes the northmen forest ambush event (Thanks to Kvothe for providing this fix)
- Fixes an issue where ancient scrolls were only giving one perk as a reward instead of the whole tree as intended (Thanks to James Luong)
- Fixes an issue where the noble found during the noble origin could have two instances of the 'noble killer' trait
- Fixed an issue where spider bodyguards & spider eggs were not counting towards favoured enemy perks
- Fixed a few rounding issues caused by prime numbers in favoured enemy perk container which was causing bonuses to be calculated incorrectly over larger bodycounts
- Fixes an issue where embalmed were not being added to the favoured enemy: vampires perk
- Inserts halberdiers, fencers and slingers into the Favoured enemy: noble perk
- Inserts Warlords and Veterans into the favoured enemy bandit perk
- Fixes an issue where the painting tent would not appear if the user did not skip the tent tutorial in pregame options (Note: the painting tent will still not appear if you disable layered armours)
- Adventuring party origin now stipulates that champion spawnrates are increased
- Removes the player being able to gain skeleton corpses with the resurrectionist perk
- 'Motivated' now has a tooltip when active
- Beards and accessories are now always drawn below the helmet layers (Darxo)
- Fixes the well tended bonus saying that the affected brother is content in reserve twice
- It is now possible to CTRL+A in a brothers name/title input field while they are at max length (Darxo)
- Man-mangler orc weapon now has great slash instead of slash as intended
- Fixes a bug where bros marked as being 'in reserve' were pulled into fights when the player was defending (Thanks to Exterminant for this fix)
- Vala's Warden can no longer be charmed
- Fixes an issue where runaway_harem_event would softlock the user and make them unable to progress
- Fixes regent in absentia event not generating the background correctly and makes disowned lady applicable to be converted
- Fixes cultist tattoos from magister, husk and lurker not appearing (Thanks Rainor)
- Sisterhood origin's Vala will no longer spawn with a roster upgrade used by the old system, now starts with shield inscription perk instead
- Legends orc weapons will no longer have a duplicate tooltip about fatigue cost on the item
- Fixes an issue where the healing tent could not be opened if a wound healed before it was treated (Darxo)
- Fixes a bug where wage multiplier for all origins was not being applied when a user reloaded a save (Thanks Magda)
- Fixes the invisible brother bug when hiring new brothers while the fighting line is at capacity (Darxo)
- The setting 'Autorepair Layer' will no longer set layer as 'ToBeRepaired' which have full durability (Darxo)

- Of Flesh and Faith patches;
  - Regent in abstentia now has a dynamic perktree of nobles, which will stop errors when they join. They also now start at levels 1-3 as other nobles do.
  - Oathtakers now have a dynamic perktree which is a slight mix between the crusader and hedge knight trees. They also have slightly more stamina than in vanilla to compensate for heavier legends armours.
  - Oathtakers  & Anatomists origins now have the starting bros get a perk point every 2 levels after 11 as opposed to the legends 4.
  - Anatomist backgrounds now have a dynamic perktree similar to that of historian and surgeon backgrounds.
  - Lindwurm slayer is now slightly higher in daily cost and has a perk tree that is a hybrid of hedge knight and beastslayers. Greatly improved stats. Now has beastslayer terrain bonuses


## 16.1.5 - Soujourn v5
Changes:
- World Generation sliders are unlocked again
- Added new background text into puppet master background good/bad endings (was duplicated from summoner)

Fixes:
- Alp-In-Hole Event should now work correctly
- Named parry daggers will now use named dagger names, not named shield names
- fixes a freeze that happens during a holy war site event
- fixes a rare bug with the shovel specialisation perk
- Several typo fixes

## 16.1.4 - Soujourn v4
Fixes:
- Discovering the Legendary Ancient Mastaba or the Tournament Ground now correctly counts as discovering a legendary location for the purpose of the Retinue
- Revert change to the rotten flesh effect from the last release
- The changed Icon for completing the Camp Training should now persist after loading a savegame
- fixes crashes with the bandit army contract
- fixes a gamefreeze when ending a battle with a greenwood schrat shield in your bag
- fixes missing formatting in alp-in-hole event and in forest-ambush event
- Fixed a typo into FE: southerners contract
- Fixed a typo in demon alp and alp contracts
- Fixed a typo in cabal origin introduction
- corrects a few other typos

## 16.1.3 - Soujourn v3
Changes:
- 'Off-Book Deal' now states its duration of 3 days in the tooltip
- 'Greed' Defensive Bonus is reduced greatly
- 'Greed' Bonus gained from Crowns above 25000 is reduced by 95%

Fixes:
- corrects stamina cost of leather neckguard to -2
- summoned zombies are now gaining the correct 'rotten flesh' effect
- fixes bug with 'collector_wants_trophy_event' event making it unable to procc
- fixes bug preventing the lonewolf 'companion_caravan' event from working
- fixes a bug preventing the 'Bandit Army' contract from working
- fixes the missing formatting in various recent events
- corrects some typos

## 16.1.2 - Conscription
- fixed bug in Conscript Gunner background with adding equipment. (Thanks Druwski)

## 16.1.1 - Bush Knight
- Fixed Hedge Knight bug and event score bug.
- Remove hook on executeEntitySkill and move the Recover skill related code to use function of skill. This is to allow compatibility with MSU because MSU hooks the executeEntitySkill function and Legends was overwriting that.

## 16.1.0 - Sojourn

**Important Changes**
- Map generation options locked to defaults. This is for the sake of stability until the game becomes 4GB Large Address Aware.
- Removed Unlayered armor option. This is for the sake of stability until someone thinks this has a high enough priority to maintain.
- Evoker in Adventuring Party origin replaced with Druid.
- All female hires now gain Resilient for free in the Sisterhood origin.
- A lot of existing Attachments have been rebalanced: buffing several underused attachments and changing others.
- Six former attachments have been made into cloaks while keeping their effects. Their old counterparts can no longer be obtained but you may still have access to them on if you crafted them in an old savegame.
- A more detailed overview of these attachments/cloak changes can be seen on the screenshot below

**General Changes**
- Six former attachments have been made into cloaks while keeping their effects. Their old counterparts can no longer be obtained but you may still have access to them on if you crafted them in an old savegame.
- A more detailed overview of these attachments/cloak changes can be seen on the screenshot below
- Lone wolf relationship effect has been increased in gains but no longer attempts to scale from level
- Adds two new southern backgrounds; the Conscript and Gunner - both can be found in southern cities with towers/military camps.

**New Events**
- Adds in an event that triggers if the player has 3 or fewer brothers that allows them to purchase renown. This event repeats but only triggers with 3 or fewer brothers.
- Adds in 6 new and unique armoursets to the Lone Wolf origin, depending on what weapon type you pick in the first event.
- Adds an event that allows a blacksmith to reforge an orc cleaver.
- Adds an event for a discussion to happen between the noble footsoldier and noble warrior.
- Adds an event for when the player has a brother with a falcon equipped.
- Adds a forest ambush event with multiple outcomes.

**Balance**
Experience Changes
- Bandit Veterans now grant 400 XP (down from 600)
- Serpents now grant 200 XP (up from 175)
- Redback Spider now grants 600 XP (up from 500)
- Rock Unhold now grants 1100 XP (up from 800)
- Stollwurm now grants 2000 XP (up from 1500)
- Greenwood Schrat now grants 1100 XP (up from 1000)
- Bear now grants 500 XP (up from 200)

Hedge Knight Enemies Rebalanced
  • Now always spawn with good armor.
  • Now always spawn with a 2h melee weapon.
  • Can now spawn with famed armor.
  • Will not spawn famed helmets. Appropriate famed helmets need to be added to this list.

- Adds a traveling bard event in to give renown to smaller groups or struggling players
- Converted cultists added to Cabal favoured roster, will now gain full abilities and benefits a normal cultist would get
- Cabal origin now spawn with strange meat instead of bodyparts in their inventory at the start of the game
- Champion versions of Bandit Leader, Bandit Warlords and Gladiators should no longer be able to randomly spawn with named Shovels, Sickles or Daggers
- Orc Young Low can now spawn with bone carver again.
- Low condition layers in Coat of Plates outfit removed.
- Low condition layers in Mail Hauberk outfit removed.
- Pitchfork and Woodaxe Damage perks buffed.
- Removed low-end (tunics, robes) base layers from mid-range armor sets.
- New perk 'Off-Book Deal' replaces 'Bribe' for Peddller-Group. This perk reduces Barter by 1%, increases the available items sold by some towns but also increases their prices.
- Changes 'Convincing Proposal' to granting 1% Barter and 10 Crowns. This also fixes the bug where this perk gave 5% Barter.
- Removes the ability for a drunkard to break a named type item via an event.
- 'Greed' perk reintroduced back into the barter perktree, Greed now scales with the amount of gold in the player's stash which in turn makes a brother with the perk better in combat.
- Gruesome Feast no longer heals permanent injuries. This change prevents you from healing all your brothers permanent injuries with the Nach-Mask
- Reduced durability of the Ijirok helmet from 300 to 160 & decreased fatigue cost from 20 to 10.
- Adds terrain speed to gladiator backgrounds.

**Other Changes**
- You can now change that way how blueprints are shown during a playthrough as opposed to just during world generation
- The mini-icon for 'Nine-Lives' is once again shown on each character who can still survive a fatal hit during this battle
- Tooltips of combined armor/helmets are better formatted and more informative. No longer are the fluff texts of the layers listed here.
- New 'Autorepair Layer' option in the menu settings. Activating this makes it so any layer that you unequip from a piece of armor is automatically set as 'To Be Repaired'

**Fixes**
- Fixes a bug that prevented the new 'berserker event' for the 'Lonewolf origin' from starting
- The perk 'Assured Conquest' now shows the correct icon for its effect instead of the 'Student' Icon
- Fixes an issue where female bower was exempt from crafting a masterwork bow and bower from the masterwork quiver events.
- Fixed Lone Wolf berserker & caravan events.
- Fixed a typo in the crusader sword event which caused a screen not to appear.
- Fixed a typo in the minstrel x troubadour event which caused an error.
- Fixes an ongoing issue with contract garrisons leaving their garrisons before the player arrived - often causing softlocks and poor balancing. This primarily affects the legendary brigand army contract and the 'retrieve cargo' contract that offered up the garrison as a twist. (See: for modders)
- A half-dozen typo fixes in various places.
- Fixes the skin ghoul map figure being just a normal nachzehrer.
- 'Net Casting' now correctly states in the description that it increases the range by two tiles (instead of one)
- 'Net Casting' no longer reduces the AP cost of throwing nets to 3
- 'Net Mastery' now correctly reduces the AP cost of throwing nets to 3
- Fixes a bug that prevented battles with Tower Shield wielding characters from starting
- Fixes a typo that prevented named Parrying Dagger from appearing in Weaponsmiths
- text improvements and typo fixes.

**For Modders**
- All blueprints introduced by legends are now sorted into their own subfolders for better organization. If you hooked into- or replaced those then your mod needs to be adjusted to still work correctly
- All Legends events are now sorted in their own events/legends subfolder. If you hooked in any of those, you need to adjust those hooks
- A new flag has been created, titled 'isContractLocation'. This has been added to 'sendbanditroamers' & 'sendbanditambushers' actions but may be implemented elsewhere in the future. Do what you will with this information.
- The perk 'Adrenalin' is now correctly changed to 'Adrenaline' in the code to align with Vanilla Battle Brothers. If your submod modified this perks Description, Name or added it to custom perk trees then you need to adjust those instances.
- If you are making your own body armor layers you can now use a handful of new existing variables for common stats like 'Resolve', 'Initiative' or 'Threat'. Changing those will automatically apply the respective effects and create tooltips for them. See 'legend_armor_upgrade.nut'

## 16.0.9 - No You Bloody Don't
- Applied fixes from vanilla update where applicable.
- Ancient Dead no longer give 3 bleed with all weapons on Legendary difficulty. We'd rather give them unique, faction specific perks than a blanket bleed.
- Adds an event for Lone Wolf to find a Berserker.
- Max settlements reduced to 27 from 50. Default vanilla value is 19. We feel that 27 settlements is an acceptable maximum increase from vanilla. Higher numbers here tend to cause bugs and crashes, so tightening up this range will help with this.
- Max Land Mass Ratio reduced to 70 from 80. As above, extremes cause crashes and issues.
- Two-Handed Flail now deals 115% damage to armor (up from 110%) to mirror the buffs given to it during OFAF DLC.
- Two-Handed Wooden Flail now correctly has 30% base Armor Penetration as shown in the tooltip (up from 10%).
- Armor Penetration of Two Handed Flail is reduced from 50% to 30%. This is only visual and not a nerf. It always used 30% armor pen for damage calculation purposes.
- Ijirok armor fatigue penalty reduced from -38 -> -25. Durability reduced from 440 -> 350. Health regen increased from +12 -> +15. It is now a more suitable medium armour.
- Ijirok helmet fatigue penalty reduced from -28 -> -20, Durability reduced from 330 -> 300. Health regen decreased from +12 -> +10.
- fix for problems around Nine Lives introduced by last patch and temporarily disables the symbol again which was shown while Nine Lives is available.
- Almost a dozen typo fixes.

## 16.0.8 - An Unexpected Inquisition
**Major Changes**
- Champion enemies no longer get an arbitrary 15% damage boost. We feel that damage changes should come from named weapons or perks.
- All non-avatar starters now get perks every 4 levels like normal brothers. This change, in conjunction with lowering vet levels to 4 instead of 5, serves to eliminate the "necessity" of keeping starter brothers alive while not impacting late game power potential.

**Inquisition Origin**
- Starting Flagellant now gains +10 melee skill instaed of +5 melee defense. Now has guaranteed 2 start talent in melee skill.
- Starting Nun now gets +10 stamina, +10 melee skill, +7 hitpoints and -5 initiative, instead of +10 hitpoints and +5 melee skill. Talents are now 3/2/3 in resolve, melee skilll and melee defense respectively.
- Starting characters no longer start with 1 tier of their perk list unlocked.
- These changes were made to make the starters more late game capable and further slot into their thematic roles. The Flagellant foregoes defense in exchange for a large health pool and strong melee attack. The Nun excels at defense and is a capable attacker, but is slow to act in combat due to the lumbering trait and inherentely lower initiative.

- The perk 'Nine Lives' will now show a symbol above the entity for as long as it has not been procced (similar to Bone Plating)

**Balance**
- 'Broken Net' is now categorised as a 'Crafting Material'
- Infantry Axe - Buffed stamina cost to 14 from 15 to better reflect the Infantry Axe's new role on the battlefield.
- Nerf to well tended - now has a more mild effect and lasts for much longer

**Improvement**
- The perk 'Nine Lives' will now show a symbol above the entity for as long as it has not been procced (similar to Bone Plating)

**Fixes**
- Changes tooltip and function of perk 'Danger Pay' to match exactly as the perk description advertises
- Fixes several crashes caused by the perk 'Danger Pay'.
- Fixes Issue where Veteran Level perks were given out at Level 13, 17, 21, 25, ... instead of 15, 19, 23, 27, ...
- Fixes an issue with the blacksmith event hanging for lone wolf.
- Fixes an issue with the caravan event hanging for lone wolf.
- Lone wolf should now have the correct recruiting rules of 0 upkeep for event joiners (thanks to Midas)

## 16.0.7 - Ber Minot Misti
**Exciting New Feature**
- You now have more options to manipulate layered gear in the inventory. Check the tooltip on layered gear to see the options. (This was already added but not mentioned in patch notes. Thanks Taro!)

**Changes**
- Legend orc weapons fixed and rebalanced. They properly count as orc weapons now for anything that reduces fat cost on skill use. Properly set armor penetration on skills in a few cases (buff). Properly set split shield fatigue cost and rebalanced shield damage on 2h non-axe Legends orc weapons.
- Changed Split Shield to only cost 4 AP on Infantry Axe instead of 6 AP.
- Tweaked stats and given XP of the new peasant enemies.
- Gave Peasant Squire some better armor.
- Gave Barbarian Background terrain modifiers.
- Removes Rabble from locations. Rabble will stop spawning sooner. Thugs will start spawning sooner.
- Named orc flail base stats brought in line with it's non named counterpart (buff).
- Shortbow perks now give full bonuses to named goblin bows as intended.
- The company avatar of the Noble origin is now locked to the starting one.
- Companions re-balanced, relationships is now handled via a different method in Lone Wolf origin.
- Upkeep issue should now be fixed for new hires in Lone wolf origin.
- Adds two new events to Lone wolf to give them a blacksmith or tailor respectively.
- Swordmaster from FE event fixed - swordmaster challenge now only procs when you have a level 11 or higher bro with this perk as intended.
- Outros from crisis events have had their flavour text changed to better reflect the scaling nature of Legend's gameplay loop.
- Value of famed orc flails is increased to 2100 (up from 1300).
- Error during sunken libary fight when flying skulls explode.
- Every accessory now plays a sound when equipped or moved around in the inventory.
- Famed Noble Tunics now roll a durability between 46 - 56 (up from 40 - 50) to make sure its always better than its base version.

**Fixes**
- Fixed exploit that allowed selling of layers for their full buy price.
- Fixed Veteran level perks only being given every 5 levels instead of the new 4.
- Fixed error during the Event 'holywar_crucified_1_event'.
- Fixed the fix of the clothing merchant event.
- Fixed the fix of the gladiator helm bug.
- Fixed cult armor perk having an undefined variable.
- Fixed Peasant Witchhunter's shortsword not being equipped to bag.
- Fixed a bug with a recently added event causing it not to fire in the correct manner.
- Fixed a bug causing the peasant squire enemy not to load.

## 16.0.6 - Poacher's Paradise
- Adjusted brigand spawns yet again. Early game should be more balanced now. Units should show up at appropriate times. Tweaked nomads slightly to favor ranged units less. Let us know how these changes feel.
- Allowed shortbow perks to work with reinforced boondock bow.
- Lone Wolf origin - Barred from receiving roster size ambitions as an option.
- Peasant Poacher, Squire and Witchunter enemies added to brigand parties.
- Peasant Poacher, Squire and Witchunter enemies no longer have 1.5x hp on legendary.
- Warbrand and Rhomphaia greatslash changed to slash. This was way too powerful and not balanced.
- Man Mangler will now have proper armor penetration with Overhead Strike.
- Extends armor piercing bolt changes to the large stack as intended.Manhunter origin
- Whipping your indebted no longers lowers their resolve. Feedback suggested that this penalty was too high. Give more feedback.
- Changed Headhunter tooltip to reflect Legends 1.5 changes.
- Hopefully fixed an error with the clothing merchant event.
- Fixed a bug when receiving a gladiator helm as an arena award.

## 16.0.5 - Fat, Dead and Bloody
**Changes**
- Lumberjack is now tagged as a combat background for origin purposes.
- Trader Commander is now fat as befits a person of greed and gluttony.
- Cabal brothers that raise from the dead should now only raise as zombies, not skeletons as intended.
- Beastslayers origin now should give beastslayers 'natural' order as intended. Additionally, the Vala will get 'natural order' also. Why? Because I can.
- Named parrying daggers may now spawn in weaponsmiths and other locations.
- Lone wolf roster max raised from 10 to 12. Fixed an issue only allowing 3 bros to be hired and not progressing beyond that point. Scenario card amended.
- Reduced cabal origin card fluff so it no longer runs off the screen.

**Fixes**
- Fixes an issue with healer tent occasionally crashing
- Few typos fixed in various events and skills.
- Lone wolf buying donkeys for free fixed.
- Goblin helmets are no longer flipped.
- Attempted to fix the rotation crash again.
- Firefield skill missing isAppliedOnEnter.
- Added missing bleed icon to prepared bleed effect.

## 16.0.4 - Last Knight Standing
**Lone Wolf Scenario**
- Melee and ranged companions have had most of their base stats raised.
- Lone wolf has had a few base stats raised.
- Companions can now occupy any retinue slot, as long as it is unlocked.
- Companions should now have the correct weapon trees (they were the basic trees for the PTR merge, which did not happen in V16).
- Lone wolf should now reduce random hires from events (apprentice, vala, kings guard, etc.) to zero daily wage.

**Changes**
- Hedge knights and knights now have the 'last stand' perk by default.
- Both the above have had their hitpoints greatly increased.

**Fixes**
- Improper file path for armor in new background.

## 16.0.3 - Name Pending <3 Uber
- fix: Increased 2h Flail damage to 45 - 90 as intended.
- fix: Zombie trying too set brush for a sprite it doesn't have.
- fix: Possession not actually applying possessed.
- fix: Stollwurm helm typo.
- fix: Some more crafting item typos.
- fix: Potential error if nearest there are no zombie or bandit locations on the map.
- style: Replace double spaces in character screen paperdoll with tabs.

## 16.0.2 - First Day Hotfixes
- bugfixes

## 16.0.1 - The One That Took Forever
- bugfixes

## 16.0.0 - The One That Took Forever

===**DLC Compatibility**===
    - Anatomists and Oathtakers have been made Legends compatible.
    - OFaF armors have not yet been converted into layers.
    - New events that give non-OFaF armors have been converted to layers.

===**Origins**===
**Trader Origin Reworked**
    - Difficulty reduced from 2 to 1.
    - Trader is now called a merchant, which is an avatar unique to this origin with special skillsets and lower stats than a normal trader.
    - Combat backgrounds cost 25% more to maintain. Every combat background you hire can roll disloyal, greedy, slack, dastard, double tounged or weasel traits randomly on hire.
    - Peddlers cost 25% less to recruit, but 25% more upkeep. Any hire that isn't a combat hire gets the 'peaceful' perk.
    - Donkeys cost 25% less to buy.
    - Cannot hire outlaws.
    - Trader origin has new busts for the merchant avatar.
    - Trader origin now no longer has a penalty to renown gain.
    - Trader global buy and sell price modifiers have been removed.
    - Start with x3 more money than normal (was: x2).

**Lone wolf origin Reworked**
    - No longer starts with a squire. Lone wolf starts alone again.
    - Lone wolf starts with no weapon - they can pick a weapon package when the run starts.
    - Lone wolf now uses its own template, not that of the hedge knight. Has a unique skill tree.
    - Lone wolf cannot recruit normally, they must find like minded friends across the world. These friends cost no upkeep.
    - Starts at professional renown, capped at 10 brothers total. Scaling is two-thirds higher than normal.
    - Lone wolf origin now has the 'relationships' mechanic.

**Manhunters Origin Tweaked**
    - Whip slave skill now costs 2 AP (from 4), fatigue cost reduced to 10 (from 15), max range increased to 4 (from 3).
    - Whipped effect increased in duration to 3 turns (from 2). Base melee skill upped to 12 (from 9), ranged skill to 14 (from 9), Melee/ranged defence increased to 5 (from 0), initiative unchanged (9).
    - Resolve increase removed from whipped effect, now removes 5 resolve base and decreases resolve further based on slave level for every whip.
    - Slaves are 50% cheaper to hire from this origin.

**Beastslayers Origin Reworked**
    - Difficulty dropped from 3 to 2.
    - Ranger backgrounds gain a new baseplate in battle
    - Sell price decreased from 90% to 80%
    - Buy price increased from 110% to 120%
    - Unique trait: Natural Order
        • When battling beasts, gain +10% Melee and Ranged damage, as well as +5 Resolve.
    - New background unique to this origin; Guild Master
        • The guild master is an aging beast slayer who knows how to craft runes. They cannot make runes without the vala unlocking them first, however.
    - Recruiting rules
        • Reduction of cost and upkeep for beastslayer backgrounds by 20%.
        • Other ranger backgrounds have their cost and upkeep reduced by 10%.
        • Vala costs no upkeep.
        • Beasthunters appear more frequently in town rosters.
        • Small chance to find Guild Masters in any settlement
    - *Pending* - Improved versions of current craftables for Beastslayer Origin. Including attachments, trinkets and hopefully consumables/throwables. This is the feature that had thus far been holding up this origin rework. It's coming along. Blame Uber!

**Assorted Origin Changes**
    - Crusader now starts with a Longsword instead of the Crusader Sword. Crusader Sword can now be obtained via an event.
    - Preserver from Cabal origin now gets scythe skills like her two counterparts do.
    - Cabal can no longer find puppets in towns - it is now done via a repeating event.
    - 'Deathy spectre' effect is now back in the Cabal origin.

===**Balance**===
**Perk and Skill Balance**
    - With Throwing Mastery, damage increase at 2 tiles distance has been reduced to 30% instead of 40%.
    - Footwork skill fatigue cost reduced to 20 from 25.
    - Head Hunter no longer loses stacks on misses.
    - 'Violent decomposition' damage threshold raised from 35 to 55 base damage.
    - 'Lacerate' cultist perk now triggers regardless of circumstances.
    - Possession skill now makes the possessed unit immune to charm for the possession duration.

**Weapon Balance**
    - Two Handed Wooden Flail damage increased to 30-60 from 25-60.
    - Two Handed Flail damage increased to 45-90 from 40-80.
    - Orc Flail min damage up to 50 from 40.
    - Cascade skill (Three Headed Flail) fatigue cost reduced to 13 from 15.
    - Pound skill (Two Handed Flails) now ignores an additional 20% of armor on hits to the head with Flail Mastery and 10% without Flail Mastery.
    - Handgonne effectiveness against armor reduced to 90% from 100%.
    - Split and Swing skills now gain +10% to hit (total +5%) from Sword Mastery up from +5% (total +0%).
    - Aimed Shot skill now costs 20 fatigue, down from 25, and costs 7 action points, down from 8.
    - Shield damage multiplier on named weapons increased to 1.5x-2.0x, up from 1.33x-1.8x.
    - Longsword now costs 8 stamina to equip, greatsword costs 10.
    - Two-handed club decreased from 750 cost to 450.
    - Crusader sword rebalanced; stun chance decreased from 30 to 15%, damage increased.

**Northern Sling Rebalance**
    - Default accuracy debuff reduced to -5 from -40.
    - Hit chance modifier per tile of range changed to -4 from 3.
    - Sling Mastery now reduces default accuracy debuff to 0 from -5.
    - Sling Mastery now reduces hit chance modifier per tile of range from -4 to -2.
    - With these changes, the sling will now act more like a traditional ranged weapon, losing accuracy based on distance. However, with Sling Mastery, it becomes the best weapon for range at -2 to hit per tile compared to -3 or -4 for Bow or Crossbow. Add Ballistics and you now have no penalty to hit based on distance. This rebalance should keep the theme and use case of the Northern Sling alive while making it more balanced and realistic of a weapon.

**Barter Modifiers and Tree Rework**
    - Barter array modifiers changed from 0.0, 0.005, 0.01, 0.02, 0.03 to 0.0, 0.003, 0.006, 0.01, 0.013. - divisions of 3 allow us to better control later game barter benefits by spacing the increments.
    - Seductive trait reduced from +0.5% barter to +0.3% barter
    - 'Convincing Proposals' perk now gives 5% to caravan escort payout per head (up from 1%), but no longer influences barter. Adds 10 crowns a day per perk in party.
    - 'Trustworthy Demeanour' perk unchanged.
    - 'Danger Pay' perk now gives the 'motivated' effect to the buffed brother - increasing their damage by 10%, melee and ranged skill by 5% and granting 15% more resolve for 3 turns. Costs 2 AP to perform (from 4).
    - 'Paymaster' perk unchanged.
    - 'Bribe' perk now costs 3 AP to perform (was 4).
    - 'Greed' perk removed.

**Backgrounds**
    - Added new background: Surgeon - Replaces Crucified Crusader background obtainable during the Holy War Crisis.
    - Inquisition Origin New Background: Youngblood - Youngbloods are students who have yet to prove themselves as capable witchhunters. Are recruitable.
    - Hiring and daily cost changes.
        • Brawler: 125 from 120.
        • Deserter: 85 from 100.
        • Disowned Noble: 135 from 60. Daily Cost 17 from 18.
        • Alchemist background type changed to Educated from Female, Combat and Performing.
        • Qiyan background type added Combat in addition to Female and Performing.
        • Druid and Druid Commander now start with a staff.
    - Miller (and female miller) background now count as an Outlaw.

**Enemy Balance**
    - Adjusted Brigand spawns to fix return item contracts being too hard in the early game. Spawns are finicky, so let us know how your experience is now.
    - Kraken now has less health and destroying tentacles inflicts a higher minimum damage to the Kraken as a whole.
    - Ijirok now has slightly more health and slightly better stats.
    - 'Chilled' status effect now lasts for two turns instead of one. It now applies -3 Action Points and -50 Initiative the first turn, and -2 Action Points and -30 Initiative on the second.
    - Orc Warlords now have the Captain perk/effect and the Resilient perk.
    - All ancient dead have gained +10 resolve, buffing their fearsome perk.
    - Pathfinder has been removed from all Ancient Dead.
    - Skeleton gladiators now may spawn in the black monolith fight.
    - The Ijirok now has higher regen and is nimble. Has increased health, melee skill but loses ranged defence. Now grants much more xp when slain.
    - Footman armour outfit can no longer spawn with robes underneath, only gambesons and surcoats.
    - Brigand warlords are now immune to disarm (lmao).
    - Greenwood schrat now has a higher chance to drop ancient greenwood.
    - Kraken now grants much more xp when slain.
    - Rachgeist now more powerful, also gives much more xp than before.
    - Ifrits now have a tiny chance to drop uncut gems on death.
    - Southern assassins can now spawn as champions - they will spawn with named shamshirs, daggers, qatal daggers or a named armour layer. Champions gain the usual +25% direct damage buff and onslaught + escape artist perks in addition to their regular perks.
    - Lindwurm packs now have a lower score threshold - meaning you should see fewer impossible fights against them.
    - Hexen gain the 'wither' ability. Hexen leaders gain 'wither' and 'sleep'.
    - Added a slim chance for rock unholds to spawn in frost unhold groups.

**Armor and Item Balance**
    - Alp Trophy Necklace value increased from 250 to 400.
    - Hexen Trophy Necklace value increased from 250 to 550.
    - When using Berserker Mushrooms, morale checks are no longer triggered on HP loss.
    - Ijirok armour and helmet now improved. Regenerates more health and provides much higher base armour.
    - Emperors armour item improved. both have increased armour. Effect remains the same.
    - Armor of the mountain has been improved - much higher base armour at the cost of fatigue.
    - Skin ghoul armour improved slightly.

**Other Balance**
    - Set the default settlements to 19 (vanilla) instead of 27. This was done in consideration of balance. 19 settlements is what the game was designed around. More settlements than this means more patrols and more caravans, leading to less dangerous roads and travel. Players are of course still free to adjust this according to their own preferences.
    - Changed the relations gain/decay effect of the Negotiator(Meeting Point) to 15%, up from 10%, as they did in Vanilla.
    - Injury heal rates (not healing itself) has been readjusted from 0.0, 0.05, 0.15, 0.25 to 0.0, 0.03, 0.6, 0.10.
    - When being healed at a temple, that brother with get a temporary buff which improves their stats as they recover. This effect will disappear after a few days. This is only obtainable at temples.
    - The 'boss' in the black monolith now always spawns with a named crypt cleaver.
    - A previously unobtainable item may now drop as loot in the black monolith fight.
    - Vala now requires 1 uncut gems per rune to craft.

===**General Improvements**===
    - Added new trait: legend_fear_dark_trait.
    - 'Intensive training' trait will now change appearance when you complete it.
    - The arena should now give you just the layer of the gladiator helmet, not the gladiator helmet as a package. This will stop the event saying you received an aketon cap.
    - Veteran perkpoints after 11 have been changed from every 5 levels to every 4. Starting bros and avatars still get theirs every 2.
    - You will now get 2 stakes for every raw wood in crafting, rather than 1.
    - Improved Slingshot tooltip to mention it can target heads and daze enemies.

===**Events**===
    - There is a new event to meet a merchant on the road, who will sell you a donkey or random vanity headwear items. This event repeats.
    - A strange old man may try to sell you something. Does not repeat.
    - Cabal now has an event to recruit puppets.
    - Crisis join events reworked; if you you are playing solo crusader, solo ranger or noble you'll get a different recruit for your respective event. Eg, a solo crusader starter will not gain another crusader, instead they'll get another background that is semi unique to their story.
    - Assassin from bastard vs. assassin event now starts at level 5 (was: 4).

===**Art**===
    - Man-at-arms now has new background art.
    - New background art for surgeon.
    - New trait art for Nyctophobia.
    - New background art for lone wolf, made by Gilded Wraith.
    - New background art made for berserker.
    - Rotting flesh and fleshless traits have new art.
    - New background art for youngblood.

===**Typos**===
    - Fixed Disowned Lady background using the Farrier description.
    - A few minor typos fixed, many thanks to Dimon.
    - Tweaked a few barter tooltips.
    - Removed the part on 'throw net' about throwing nets requiring Rskill to connect with their target.
    - Tweaked blacksmith background's tooltip.
    - Deathwish trait now has a stipulation regarding the fearsome perk.
    - Clarification given to zweihander, greatsword and longsword items in their descriptions to better describe which of them they are. This has also been applied to their named counterparts for better identification.
    - Fixed a few issues with the druid background with typos.

===**Fixes**===
    - Hopefully fixed a bug where orcs did full weapon damage even when disarmed.
    - Tutorial scenario starter brothers now get a perk point every 2 levels as they should do.
    - Skeleton gladiators should now be unable to flee combat.
    - Fixes an issue with a mistype in the obsidian dagger stat sheet.
    - Natural and frail traits are now mutually exclusive.
    - Assassin from bastard vs. assassin event can no longer be given the 'loyal' trait.
    - A few minor fixes to windup and smackdown.
    - Arena spectators now all have bodies.
    - Mummies can now use the 'gash' skill when equipped with a kopis.
    - Goblins should now not drop invisible helmets on death.
    - Fixes an exploit that can be used in the sunken library fight (Thanks Necro).
    - Player characters can now never roll greedy, loyal or disloyal (as all these traits are pointless).
    - Demon alp AI fixed (maybe?).
    - Fixed a typo in 'backflip' that was causing errors.
    - Wardrum now works as a two handed weapon as intended.
    - Fixed an issue where the witch burning event would always force a brother into the player's roster even if they were at full capacity.

===**Backend**===
    - Note; files below have been moved or outright deleted and replaced. ANY mods using these files WILL crash or cause errors if not updated. We will not be changing vanilla files as they may cause serious conflicts with mods not made for legends.
    - "cultist_darksoul_background" changed to "legend_husk_background".
    - "cultist_lurker_background" changed to "legend_lurker_background".
    - "cultist_magister_background" changed to "legend_magister_background".
    - "legend_donkey" changed to "legend_donkey_background".
    - "legend_great_khopesh" moved from "scripts\items\weapons" to "scripts\items\weapons\ancient".
    - "legend_bastardsword" renamed to "legend_longsword".
    - Added an additional difficulty step 'legendary' to scenarios (case = 4).
    - Made 'legend_fleshless_trait' and replaced 'legend_fleshless' which was an injury type. This change affects legion, deathy spectre and skeleton summons.
    - "pilgrim_background" is now called "legend_pilgrim_background".

===**MISC.**===
    - Mercenaries can now be afraid of the dark.
    - Taverns will now have a variety of random names, instead of just "Tavern".

############################PRE VERSION 17###################################
## Alpha 1

Mod Features:

- Alternate Starts
  - Beggar: Start with nothing but the rags on your back.
  - Noble: Focus on leadership skills.
  - Crusader: Level 6 with good melee stats and equipment. Focus on heavy armor and 2-handers.
  - Hunter: Strong archers with footwork and pathfinder. - Seer: Old and powerful, but sleepy. Focus on control spells.
  - Warlock: Weak character with the ability to raise the dead and debuff enemies. - Berserker: Wildman with great tanking perks.
- Commander Centric Starts - Commander starts with company size of 6. - Commander-only perks that increase the size of roster up to 27. - Extra perk point for every 3rd veteran level. - If the Commander dies, it's game over.
- Unique Perk Trees for different Backgrounds
- Max resources are now tied to the Backgrounds of your mercs - Backgrounds can add different amounts of food, ammo, tools, and stash size. - Check Background icon tooltips for details.
- Certain Backgrounds now improve the map movement speed over different terrains - Bonuses stack. - Having a Messenger in the company improves communications and overall speed across all terrains. - Moving through the mountains? Having some Miners who know the terrain helps. - Hunters, Poachers, and Lumberjacks make a living in the woods, having a few certainly helps the company navigate the thick foilage. - Wildmen, hailing from the lands of the north, know their way around the frozen terrain. - Farmhands, Vagabonds, Caravan Hands, Beast Slayers, Witchhunters, all contribute their knowledge of terrain. - Check Background icon tooltips for details.
- Removed Cart and Wagon ambitions - Utilize Background bonuses to manage stash size.
- Different Backgrounds can now improve both repair and heal rates. - Add a couple extra Apprentices and or Tailors to speed up repair of items. - Add a Monk or two to help injured bros recover.
- Enhanced Spawn lists - Low level spawns added for single character starts. - Increased variety of spawn options in the mid game. - High level spawns added for parties beyond 12 mercs.
  - End game battles now feature hundreds of opponents.
- Increased maximum company size to 27 brothers - No reserves tent, every man in every battle. - Getting 27 bros takes dedication and perk points - only commanders can increase company pool size. - Increased level scaling to support 27 mercs, previously difficulty stopped at 12. Be careful increasing your roster too early.
- Battle Sisters - Increased recruitable character faces from 18 to 30 faces. - Includes female bodies, faces and names (and no more beards!). - Includes correct gender text and events.
- Formations Mod - Save and change all merc positions and equipment
  - Total of 6 formation slots.
  - Each formation can be individually labeled.
- Bigger world - Increased world size. - Increased number of cities. - Added 6 AI faction archetypes: Questing warriors, populist authoritarian, surveilence police state, iron fisted collector, beloved schemers, altruistic marauders.
- Endless war - Reduced crises interval from ~100 days to ~30 days. - Noble houses don't start allied - Greenskins don't start allied - Bandits don't start allied - increased ambushes, can be ambushed closer to settlements
- Alp nerf - Only spawns 1 nightmare per turn.
- Hexen nerf - Only uses one ability per turn.
- More blood
- Tryout Talents
  - Reveals star attributes when trying out a brother in hire screen.
- Increased Event spawn rate by 10%.

Recommended addons:

- More Music - Adds 48 new tracks to the game.
- Dark Reskin - Reworks all graphics.

Beta 08

*Seer starts with a mystic staff that shoots magic missiles. Daze upgraded, gains Chain lightning
*Warlock starts with grizzly scythe that drains life, health and melee buffed
*Ranger gains Nightvision and Composure (stun immunity)
*Berserker, Noble Warlock, and Crusader gain composure
*New low level enemy, the bandit rabble, weaker than thugs.
*New low level weapons: hammer, hoe, scythe, shiv, shovel, sickle, sling, staff, tipstaff, wooden pitchfork and wooden spear. Each spawns near the appropriate industry.
*Low level weapons given to civilians, rabble and zombies. Taught AI how to use slings, though they sling arrows for the moment.
*You can now start with three companions and 18 roster slots, like the base game, but still in legends world.
*Veteran perks come every 2 levels for commanders, and three levels for companions, beserker now gains levels as he should.
*Custom icons for fishwife, washerwoman, baker, milkmaid, housemaid and seamstress
*Deliver goods, Escort Caravan, and Discover location contracts now give an XP reward as well.
*4 new backgrounds (Inventor, Vala, Cannibal, Shieldmaiden).
*Through events, Inventor can add prosthetic body parts that alleviate various permanent injuries.
*Through event, can get new Vala class that is able to inscribed rune weapons with accompanying graphics (event).
*Cannibal can provide free food provision (Ewww!) (provided by a cannibal and/or a cannibalistically corrupted butcher).
*New sounds added for some perks and weapons.
\*Improved tooltips

Beta 9
_Warlock rework
_ Gains ability to summon zombies and skeletons
_ New item types, human carrion and human bones, the 'ammo' for summoning
_ Human carrion & human bones have a medicine upkeep (no wages for these guys, just lots of bandages to keep em' patched up)
_ 3 tiers of zombie summoning - All Tiers have Double Grip and Zombie Bite. - Teir 1 : Low end armor/weapons; Have BattleForged, Fast Adaptation, Footwork - Teir 2 : Medium end armor/weapons; Have BattleForged, Rotation - Teir 3 : High end armor/weapons; Have BattleForged, Reach Advantage, Fearsome
_ 3 tiers of skeleton summoning - All Tiers have Skeleton Racial, Double Grip, Hand-to-Hand, and Pathfinder - Teir 1 : Low end ancient weapons/armor; Mastery Sword, Mastery Spear - Teir 2 : Medium end armor/weapons; Steel Brow, Shield Expert - Teir 3 : High end armor/weapons; Have BattleForged, Reach Advantage, Fearsome
_ Summoning requires a flesh sacrifice. The higher the tier, the higher the flesh sacrifice required.
_ New Perks: Siphon, Extended Aura, Channel Power, Reclamation, Conservation, Possession, Violent Decomposition
*Noble now has 5 retainers
*Ranger Commander begins with two rangers
*Crusader starts with custom armor and weapon and The Apprentice perk.
*Warlock starts with custom armor and weapon and The Apprentice perk.
*Seer starts with custom armor and weapon and The Apprentice perk.
*Updated start icons to reflect new party sizes
*5 new Berserker perks: TrueBeleiver, PoisonImmunity, Battleheart, Muscularity and Nudist
*5 new Crusader perks: SteelBrow, InspiringPresence, Rebound, TrueBeliever, Battleheart; Looses Underdog
*1 new Seer perk: SummonCat
*New custom starting armor for Berserker
*New Blacksmith and ironmonger backgrounds. Both give advantages to tool repair speed and tool consumption.
*Staves now have a range of 2
*Balance pass on all spells altering increasing fatigue and lowering range. ranger is range king
*Changes magic damage scaling to be base off of a flat range plus Initiatvie over 100
*Changes hand to hand to ((initiative + maxhp)/2) - 80)
*Adds magic missile projectile to seer. Needs a staff to be equiped.
*Runed versions of all armours, shields, banners and weapons using standardised naming scheme.
*Added Bone Carver, Bough, Limb Lopper, Man Mangler, Meat Hacker, Skin Flayer Skull Breaker, Spine Smasher and Footman's axe.
*Berserkers and Orc elites get the new weapons.
*Adds Orc elites, truly terrifying beasts, helps make the late game not just swarms
*Adds new orc weapons. Big weapons mostly seen on berserkers and elites
*Fixes heart icon not found
*Removes quivers from slingers
*Fixes alignment on maids aprons and rabble tunics
*New low teir armors for female boyers, female dayteler, femal farmhand, blacksmith, ironmonger
*Improved small arrows, tools, medicine stash images.
*Fixes issues due to faction size limits
*Fixes crash when using the clear formation button
*Nerfs sleep skill - can only sleep your target, ont adjacent ones
*Adds slings and ammo
*Fixes wither crash on undead
*Fixed shovel label
*Took berserker commander head out the general pool since he looks funny with some hairs
*Increased size of Rabble spawns.
*Organized order of skills in toolbar
*Rebalanced starting stats of all commander backgrounds.
\*Fix crash on inventory screen for hexen/firstborn contracts.

Beta 0.9.4
*Magic spell rework
-Each magic spell has it's own base Min/Max damage
-Min/Max damage is increased for every point of initiative over 100
-Ranged magic attacks use Range skill for hitchance
-Melee Magic attacks use Melee skill for hitchance
*Reworkd Warlocks Wither, Rust and Deathtouch spells
*Fixed Warlock Siphon giving health on attacks other than Siphon
*Fixed being able to loot weapons off of Warlock summons
*Berserk start gets 4 attributes with Stars.
*Ranger start removes two start companions (roster slots still available) and give Guided Step perk instead (everyone in battle gets free pathfinder)
\*Medical supplies for Warlock summons will not be used during any contract that provides provisions.

Beta 0.9.5
*Lowers contract difficulty floor, making early game contracts easier
*Raises contract difficulty roof, making late game contracts harder
*Increases player strength scaling, making late game harder
*Makes contract pay scale with player strength, making early game contracts pay less and late game pay more
*Stops rabble spawning mid game, and makes them spawn in higher numbers
*Increase ambush strength on caravans
*Increases rabble hp, initiative and defenses, lowers their xp reward
*Removes most early game weapons from zombies, goblin fighters and thugs
*Warlock zombie summons now alway spawn with full armor health
*Reduced Warlock low tier zombie summon with no weapons chance.
*Poachers can spawn with bows as well as slings now
*Fixed error that would prevent Orc elites from spawning
*Fixed error that prevented scenarios from working
*Fixed tool consumption rate error (was increasing rate instead of decrease). Fixed tooltips to show correct repair time.
*Fixes staves not working at two tiles
*Decreases sling range, increases accuracy slightly
*Makes female nobles skilled in ranged instead of melee, named Lady instead of Sir
*Miasma, chain lightning, firefield, miasma set to ranged
*Miasma and firefield reduced to two rounds from three
*Firefield and chain lightning require a staff
*Triple strike requires a ranged weapon
*Triple strike buffed to 0.5 damage per strike
*Discover location payout increased, decreased time before hint
*Berserker commanders can no longer be converted into cultists

Beta 0.10 Test Build 1

\***\*DISCLAIMER!!!!\*\***
THIS IS A TEST BUILD!
!!Camp screen art work is placeholder (we know it looks like shit) New Art still in work.
!!Camp system is unbalanced! In progress
!!We ask to please not treat this as release, test to help us get v10 released quicker

Camp Documentation:

_Repair Tent_
-Repairs can now only happen while encamped.
-All gear has to be explicitly queued up for repairs (In vanilla, equipped gear was always repaired - not so anymore).
-Select equipment to be repaired using the Repair tent interface. (you can still use inventory + alt-right click to queue stash items for repair)
-Drag gear from stash side to repair side to queue up (equipped gear is included in this view - you do not have to unequip it manually). You can also right click any piece to swap it to the other side.
-Gear is repaired linearly. Left to right, top to bottom in the queue.
-Each hour encamped, durability is added to the queued equipment.
-The amount of durability added per hour is based on how many people have been assigned to repair duty (and their backgrounds also influence how much they can repair per hour).
-1 unit of tools can repair 15 durability.
-Tent upgrade found at weaponsmith

_Workshop Tent_
-Workshop allows converting weapons and armor in your stash into tools for repair.
-Salvage can only happend while encamped.
-Select equipment to be salvaged using the Workshop tent interface. (you can use inventory + alt-right click to queue stash items for salvage)
-Drag gear from stash side to salvage side to queue up (You can not salvage equipped gear). You can also right click any piece to swap it to the other side.
-Gear is salvaged linearly. Left to right, top to bottom in the queue.
-Each hour encamped, durability is subtracted from equipment and converted into tools.
-Once a piece of equipment reaches 0 durability, it is destroyed.
-The amount of durability converted into tools per hour is based on how many people have been assigned to salvage duty (and their backgrounds also influence how much they can salvage per hour).
-15 points of durability equals 1 tool.
-Tent upgrade found at armorsmith or near blast furnaces

_Healing Tent_
-Reserve/Healing tent is where injuries can be treated and brothers can be held in reserves
-Injuries are still healed over time, whether encamped or not
-Injuries will heal quicker while encamped
-When bro is assigned to Reserve/Heal tent, any injury can be added to the Queue.
-The cost of an injuery to be treated is measured in Medicine units
-On average, each bro assigned to the tent contributes 1 Med unit/hour to the queue. Once Injury cost is met, the injury is treated.
-Injuries in the queue are treated linearly. Left to right, top to bottom.
-Bros assigned to the Reserve/Injury tent will not particiapate in player initiated combat. If the player is attacked, everyone is in included in the combat.
-All Bros in the Reserve/Heal tent consume x3 the normal amount of rations.
-Tent Upgrade found near herbalist groves, gatherer huts and wool spinners

_Crafting Tent_
-Crafting tent is the taxidermist on-the-go for the company.
-Crafting requirements for each blueprint are the same as the taxidermist.
-Crafting can only happend while encamped.
-Each hour encamped, crafting 'units' are added to the first item in the Queue. Once the time cost is met, the item will be added to the stash.
-The amount of crafting each hour is based on how many people have been assigned to crafting duty (and their backgrounds also influence how much they can craft per hour).
-Tent upgrade found near tanners, workshops and wool spinners

_Hunting Tent_
-Send people out on a hunting party to collect food and possible spoils from the hunt.
-Each hour spent out hunting increases the amount of food that is collected.
-Depending on the type of food hunted and the amount of time spent out, additional items can be gained from the hunt. - tent upgrade found near hunters cabins, tanners and trappers

_Gathering Tent_
-Send people out to forage for herbs and create salves and concotions for medical supplies.
-Each hour spent out increases the amount of medicine that is collected.
-The longer spent out gathering supplies, the greate chance that additional items might be found!
-Tent upgrade found near gatherers huts, mushroom groves and herbalists groves

_Fletching Tent_
-Assign people to create and manufactor ammo.
-Each hour spent increases the amount of ammo that is created.
-Tent upgrade found in fletchers and near wool spinners

_Patrol Tent_
-Send brothers out on patrol to gain intelligence and get advanced warning of incoming enemies
-Without a patrol, the camp is effectively blind to all outside activity.
-The more brothers assigned, the faster and further you can see.
-Some backgrounds are better suited at patrolling than others.
-Depending on skill of bros on patrol, there is a chance they can discover the direction and distance to an enemy camp.
-Tent upgrade found near wooden or stone watch towers, gaurded checkpoints or militia training camps

_Training Tent_
-Training tent allows the company to train and prepare for combat.
-A successfull training session for a brother results in a 20% XP increase for his next fight
-Success chance scales with brother level and length of time training.
-Lower the level, the higher the chance of success. Longer training time improves chance for everyone.
-There is a very small chance the brother could have a breakthrough training session and permanently improve a skill. Chance improves the longer the training session.
-Tent upgrade found near fortified outposts, gaurded checkpoints, militia training camps or stone watch towers

_Enchanting tent_ - Use Vala perks to unlock craftable runes that can be attached to weapons, armor, helmets - Tent upgrade found near amber collectors, gem mines or wool spinners

_Barber Tent_
-While encamed, get a shave, hair tonic, nip n' tuck, whatever your fancy.

\*Enemy scaling is now tied to the combat difficulty option:
-Normal is BB default
-Easy is modified Normal
-Expert is the curved scaling from previous mod iterations
-Legendary is same as Easy, but all enemies are a lot harder

_"Legendary" combat difficulty adds terrifying perk combinations for all enemy types. (Nimble direwolves, fearless battle forged raiders, Unholds on whole new level of resilient )
_"Legendary" economic difficulty reduces contract payment and sell prices by 20%, increases buy prices by 10%
\*"None" starting funds setting starts you with no resources except food.

*Donkeys and backpacks:
*Recruitable beasts of burden that can massively increase your stash size, but they are very hungry and must be protected in battle. With their own perk trees to increase carrying capacity and defenses.
\*Backpacks can be bought in most towns or crafted in your camp.

Trader commander:
*Begins with 20% barter bonus that can be upgraded through perks.
*Begins with a donkey and skills that increase carrying capacity to allow for large trading missions
*Bribe skill allows you to pay human opponents to make them flee from battle.
*Danger Pay skill lets you pay your mercenaries more to raise their morale in battle.
\*Barter bonus now effects pay scaling of caravan and delivery contracts

Seer:
*Max party size 22
*Gains Scry, Teleport, Levitation, Crippling Strikes, Nine Lives, Executioner, Bullseye, Dodge and Backstabber
*Gains Teacher perk that grants "student" perk to all allies on the field.
*Daze sounds, overlay icons and effect icons updated. fixes sound crash
*Magic missile overlay icon fixed
*Firefield damaged reduced, fixed disabled icon, sounds fixed, updated tool tip and description to mention staff requirement and damage values.
*Entice requires staff, overlay icon and tooltip updated
*stun overlay icon updated
*Revolt overlay icon fixed
*Chain lightning skill icon and overlay icons updated
*Cat bite damage nerfed, cat overlay icon updated, cat icon errors fixed
*Sleep perk icon fixed

Warlock:
*Max party size 18, not including summons
*Gains Brink of Death perk that grants nine lives to all allies
*Gains medical ingredients, medical packages to icnrease medical supply carrying capacity
*Death touch overlay icon and tooltip updated
*Entrall skill icon fixed, overlay icon updated
*Miasma overlay icon fixed
*Rust overlay icon fixed
*Siphon sound, description and overlay icon updated
\*summon zombies, cat and skeletons all have overlay icons updated

Ranger:
*Max party size 24
*Gains ranger armor
*Gains Mark Target, Piercing Shot, Big Game Hunter, Second Wind, ammunition binding and ammunition bundles
*Nightvision changed to 2 tile radius around self
*Guided Steps sound, overlay icon and effect icon updated
*Tripleshot sounds, skill icons and overlay icons updated
*Coordinated volleys sound, overlay icon and effect icon updated
*Evasion fixed, overlay icon updated

Noble:
*Max party size 27
*Each starting companion has weapon specific perks
*Gains noble killer trait
8Gains Prepared for Anything, Efficient Packing, Convincing Barter, Bribe, True believer, Backstabber, Sprint, Student, Berserk, Headhunter and Crippling strikes
*Push forward sound, overlay icon and effect icon updated
\*Hold the line sound, overlay icon and effect icons updated

Berserker:
*Max party size 16
*Gains Infectious Rage that grants Berserker perk to all allies battle
*Gains second wind, regaining half fatigue at 1/3rd health.
*Poison immunity fixed to work vs spiders
\*Steadfast buffed to remove all fatigue on damage, not just multiplier

Crusader:
*Max party size 20
*Gains Strict Sermons perk that grants Fortified mind to all allies in battle
*Gains undead killer trait
*Gains second wind, last stand, reach advantage, overwhelm, throwing mastery, quick hands, crippling strikes, pathfinder and bags and belts
\*Gains tools drawers and tools spares perks

New recruitable backgrounds:
*Adds Nun, Nun robes and nun habit - she helps heal and spawns near wineries, beekeepers, breweries and herbalist groves
*Adds Herbalist and herbalist robes - has sickle skills, reduces med usage and spawns near herbalist groves, gatherer's huts and mushroom groves
\*Adds Taxidermist and taxidermist apron - reduces med usage, helps with camp crafting, spawns near trappers, tanners and pig farms

Changes for recruitable backgrounds:

*Blacksmiths and ironmongers gain perks for blacksmith's hammer
*Butchers and fishwives gain perks for butcher's cleavers
*Farmhands gain perks for pitchforks
*Fishermen and beast hunters gain a net perk
*Gravediggers and graverobbers gain perks for shovels, and an upgradable chance to find bodies after a battle
*Lumberjacks gain perks for wood axes
*Militia gain perks for milita spears
*Miners gain perks for pickaxes
*Minstrels and troubadours gain skill to cast entice and deal more damage while wielding a lute. lute durability buffed, gains bash.
*Peddlers gain perks to increase their barter skill
*Poachers gain perks for shortbows
*Shieldmaiden gain perks for shields
*Shepared gain perks for slings
*Thieves and pickpockets gain perks for knives

Nearly all backgrounds have skills to help around the camp, details in the wiki https://legendmod.fandom.com/wiki/Backgrounds

Other changes:
*Player world figurine changes based on commander
*Increases crises phase length to ~50 days
*Increases caravan speed to encourage playstyles
*Staves apply daze instead of stun, staff bash and staff knockout skills use staff mastery
\*Slings apply blunt force trauma instead of piercing

Bug fixes:
Hexen won't use charm if there is one opponent
Creates chain hook skill, adds to the chain, i hook ability and changes optimum engage range for orc young.
Fixes AI not using staff
Fixes a game freeze when AI couldn't make up its mind
Fixes missing icons for slings, aimed rock and aimed pebble overlay icon, tooltip and sounds updated
fixes some female backgrounds occassionally showing up to hire naked
fixes missing cannibal event iamges
fixes zombies rising without heads
fixes limb lopper being double grippable and having missing icon
fixes infinite training bug for backliners
Makes spiders not inflict poison on characters who are poison immune
Stops recruitment over 27 bros which results in errors
fixes missing icon errors for rabble, cat and orc elites
fixes missing inventory icon for limb lopper
Berserker can no longer be converted into a cultist
Maskes all commanders loyal so they don't abandon themselves
Fixes formations mod stash size exploit
Fixes Food tooltip showing double consumption rate

In progress:
*Orc Behemoth
*Battlesite icons added but not implemented
*Legendary locations designed but not implemented
*Vala Runestones

Beta v10 test 2

fixes crash when staves are used to daze
adds human's weapon skins and background icons
fixes tooltip for sling perk
fixes donkey heads again
fixes teleport perk icon
fixes tooltip on fear of nobles
adds overlay icons and effect icons for Big Game Hunter, Mark Target, donkey kick, scry and piercing shot
Inverts pentagram to save players from meme magic
Restores party start
Buffs solo starts proportional to their max party size.
Updates confusing perk descriptions
Updates start descriptions
On screen stats while encamped WIP!

Beta v10 test 3
*Increase healing rate (heal tent and rest tent both give double bonus to HP restore rate)
*While encamped, all tent activites should give a report on world screen map if applicable.
*Fixed Trustworthy and Convincing Barter perks (now correctly applied)
*Fixed repairing
\*Fixed salvaging

Beta v10 test 4
\*Fix AI Crashes and lock ups

Beta v10 test 5
*Alt + Right click on paperdoll/equipped items in inventory screen to tag them to be repaired.
*Changed scaling on expert and legendary so that each bro you hire adds more difficulty than the last. On expert this means the 26th guy you hire adds as much difficulty as the first seven you hire combined. On legendary this effect is doubled.
*Fixes training tent always giving training perk and salvage tent always giving max tools.
*Ranger Mark Target is now ranged
*Removes duplicate seer perks
*Prepared For Anything, Brink of Death, Strict Sermons, Infectious Rage, Teacher should now work.
*Reworked all background passive resource modifiers for ammo,stash,tools,meds, and all camp related tasks. Check character tooltips in commander tent (and background tooltip when hiring) https://docs.google.com/document/d/16bC2sRNXsizN6Bv4Ip3k3LtvR5Jei3CRpTc6V9g8yq0
*New Vala! Vala is now her own start with her own very unique Perk tree. (Tree is still being worked on and flushed out)
\*New Vala inscribing mechanics. When Vala is with your party, enchant tent will be available in the camp. Use Vala perks to unlock craftable runes that can be attached to weapons, armor, helmets, shields.

Beta v10 test 6
https://drive.google.com/open?id=1UywXYMo6Rz6Fq2cCXZzjzTm91Ax97tLI
**_WILL BREAK test 5 Saves if you have any Vala stuff in it_**
*Crafted runes now have variable stat perks (no longer fixed).
*Fixes runes not being added to stash
*Fixes the crafting and enchanting queues being removed upon loading a save
*Adds new camp background art
*Fixes party sizes for starting heroes.
*Fix Double Grip and Limb Lopper
\*Fixes reported errors selecting new perks

Beta v10 Release Candidate (Feature complete)
https://drive.google.com/open?id=12557T2DziboD_BnmnSZ46nLpkxcQY2PR
*Assign all in the Repair and Salvage tent works with filters now
*After a battle, all equipped gear that is damaged is automatically added to the repair queue.
*Reserve mechanism removed from camp/tent. Reserve is now assigned from the character inventory/stash screen. Upper left near the dismiss bro button.
*Fixes moving camp while paused.
*Fixes item disappearing when runed twice
*Fixes rune variant values not reloading correctly
*Only Weapons and Armor can be salvaged now
*Fix Enchant tent rune blueprint tooltips
*Adds Tent upgrade system - Purchase tents in marketplaces to upgrade camp tent visuals and functionality
*Adds 3 new female hairstyles, fixes the nun's habit
*Camp now only starts with Repairing and Resting - visit settlements to learn and discover additional camping skills.
*Tooltips added for camp tents
*Adds new ambition to find camping skills.
*Alps can now drop Weapon runes as loot.
*Hex can now drop Helmet runes as loot.
*Lindwurms can now drop Armor runes as loot.
*Schrat can now drop Sheild runes as loot.
*Camp repairs and healing will run while on caravan escort missions
*Chant and Trance perks now have (Chant) or (Trance) in their perk name to more clearly let the player know it's a chant or a trance skill.
*Added more default perks to the Vala perk trees.
*New chant (Fury).
*Warden has more tiles it can spawn on, and if it doesn't spawn onCombatStarted it will now try to spawn one every onTurnStart.
*New Shield Rune: Radiance
*New Behemoth Orc added
\*Healing tent change - it is now an active job (it is consistent now with all other tents) Hurt or injured bros do not need to be assigned to healing tent. Healing happens all the time now, no matter where they are. Assigning bros to tent increases healing and allows wounds to be treated.

Beta 10.1
*Fixes Crash loading bad orc sound
*Fixes crash loading orc scenario
*Fixes training camp tooltip disappearing
*Fixes camp activities ambition not completing
\*Adds ReachAdvantage perk for Blacksmith and Ironmonger

Beta 0.10.2 Released on Nexus
*Fixes camp tents not getting results when completed
*Fixes Orc Behemoth not dieing
\*Removes duplicate student perk on noble perk tree

Beta 0.10.3
*Ranger starts with higher ammo.
*Fix player base image resetting after camp.
*Removes loyal and disloyal traits from all commanders
*Fixes Rangers' Piercing Shot not using ammo and useable by something other than bow or xbow.
*Herbalist is slighty more expensive now with slight reduction in melee skill.
*Reduces barter XP bonus gain from caravan missions.
*Fixes nun's habit graphics.
*Reduces time is takes for Vala Rune enchanting.
*Added a new Vala perk: Heightened Senses (Chant)
*Added information about what Malevolent Spirits actually does (active skill tooltip)
*Vala may now target enemies that already have the Malevolent Spirits effect on them, updating it's power
*Fury's effect now scales with the Vala's Resolve and various stats of the affected ally
*Fixed rounding errors in Repair and Workshop camp tents which gave wonky results.
*Fixed Camp training tooltip
*Training tent now has a chance to give permanent stat increases everytime you train (not just when you successfully get XP upgrade). Percentage is directly related to how long you are in camp plus training tent bonus.
*Fixed missing sickle perks icons
\*Legends Crusader, Noble and Ranger can be obtained through crisis events (replaces the vanilla crusader and orc slayer, noble is new event)

*Rebalance legendary combat difficulty skills:
*Legendary unhold loses nimble, colossus and muscularity. Gains last stand. Gains +100% health, heal rate doubled.
*Legendary bog unhold loses nimble, last stand, muscularity. Gains +100% health, heal rate quadrupled.
*Legendary frost unhold loses executioner and nimble. Keeps muscularity. Gains +100% health double healing rate.
*Legendary raiders gain nimble
*Legendary bandits gain backstabber
*Legendary skeletons gain shield expert
*Fixes stun immunity on legendary hexen
*Fixes stun immunity on legendary necrosavants
*Legendary spiders lose overwhelm, their poison does double damage
*Legendary basic direwolves lose overwhelm, all direwolves deal twice as much damage when injured
*Legendary orc young lose battle forged and gain crippling strikes
\*Legndary Bandit and Marksman get nimble

*Credit to LeVillainJoueur for the cool balance ideas:
*Crossbow shots cost 3AP and reload costs 4AP. adds manueverability and berserk synergy to crossbows.
*Makes throwing flasks and nets cost the same as throwing a weapon
*indomitable and stalwart grant immunity from being swallowed
\*Spider poison disables Unhold healing

Beta 0.10.4
*Fix crash when loading save that has an active escort caravan contract.
*Fixes PoisonMastery perk not being enabled in combat.
*Fixes armor not dropping as loot for zombies and skelies.
*Fixes bros in third row not resetting equipment after battle.
*Removed double student perk from Peddler
*Reworks Warlock perk tree to make it a viable solo run.
*Buff warlock's grizly scythe.
*Slightly increase late game difficulty scaling on legendary
*Legendary economic doubles the penalty for failing caravan missions
*Fix for Vala Radiance effect.
\*Fix naked bakers.

Beta 0.10.5
https://drive.google.com/open?id=1kRaoKLt_umetj70uemthad3w67t-fD9v
*Enables heal outside of camp, rate set by economic difficulty 100%, 66%, 33%, 10%
*Enables repair outside of camp rate set by economic difficulty 100%, 66%, 33%, 10%
\*Bro modifiers in camp all now have diminishing returns. No more stacking
Makes easy economic buy and sell values 5% easier on all difficulties except normal.
A new Bandit start, begins with 8 characters and 27 roster slots. begins at war with all civilian settlements, at war with all nobles but one, and friendly with bandits, all camp activities unlocked.
Noble begins with enough reputation to do noble missions, friendly with one noble, at war with another. begins with bags and belts and scouting unlocked.
Warlock is friendly with zombies. Starts with brink of death, which now grants survivor instead of nine lives. gains a roster slot, begins with gathering unlocked
Warlock's scythe now summons the dead, he now has scythe skills
Berserker begins with infectious rage. begins with gathering, hunting and scouting
Crusader begins with strict sermons. Begins with scrapping and training
Ranger begins with fletching, hunting and scouting unlocked
Seer begins with teacher, revolt and entice AP reduced, levitate can now be cast on others. gains a roster slot, begins with gathering and training
Beggar begins at war with all noble factions, begins with scouting
Runes are now all working correctly again.
Two new weapon rune sigils (poison, similar to gobbo poison and bleeding, similar to regular bleed effect).
Added combat log entry for Feeding weapon rune sigil (displays how much fatigue was recovered)
Added Anatomical Studies perk for Inventor required for the prosthetic events to work
Both the Inventor and the one he's making prosthetics for now shows up in all events
The Inventor can now alleviate his own permanent wounds
Vala Heightened Senses fatigue cost standardised
Vala prmonition buffed to max of 33%
Pimp background is now good at barter and scouting
Recruited Female nobles have ammo now.
Added slight damage scaling to the Warden's basic attacks
Removes double student perk from apprentices
Adds reach advantage back to all the backgrounds with custom perks
Recruited Female nobles have ammo now.
Buffs last stand, may be too stronk
Fixes steadfast so it reduces fatigue when being hit, not when hitting.
Fixes situation where extreme barter values had negative effects, by placing an upper cap.
Makes piercing shot more reliable and cheaper
Hand to Hand buffed, always does a minimum damage
Factions can now conquer each other's cities outside a noble war
Increases durability of slings
Fixes Sickle skills
Fixes butcher skills
Fixes AP cost on goblin crossbows
fixes missing inventory images for runed slings
Fixed lute entice ruining other weapons
fixes towns not being enterable when female nobles spawned
difficulty tooltips, start descriptions and sigil tooltips updated

Beta 0.10.6
Slings use sling mastery, available to poachers and shepards
Legendary zombies lose nine lives when resurrected, gain backstabber and their bites infect
Legendary skeletons gain 25% damage reduction and cause a minor bleed on every hit
Ranger's triple strike and piercing bolt have reduced damage vs skeletons
Hexen can't charm loyal characters
Legendary hexen gain magic missile, gnarled staff and the skills to use them
The 'swallow whole' ability can't target one player character.
Nobles don't need to be in civil war to attack other noble houses they don't like, and will attack more frequently.
Settlements are more attackable, Settlement defenders scale with player strength and will display strength
Legendary direwolves gain a buffed version of the vanilla direwolf racial ability that isn't applied in in vanilla, dealing more damage as they get hurt
Fixes inventors double student
Vala gets more xp from warden kills
Vala trances get up to 95% success
Vala threads of fate is twice as strong but can build half as many stacks
Vala's warden benefits from fury chant
Fixes item tooltips to remove decimals due to repair
Fixes situation where upgraded repair tent wouldn't show up in snowy environments
Fixes a lute perk skill causing a crash on load
Fixes entice perk causing a crash on load
Hand to hand has a 5 damage minimum, so you can still slap even if you're weak or tired.
Added main menu logo

Beta 11 test 1
updated to WotN
lone wolf is crusader
militia is noble
raiders is berserker
rangers is rangers
trader is trader
warlock isn't in yet
seer isn't in yet
party isn't in yet
increased variance on speed, opacity and size of clouds, rain, snow and leaves.
increased worlmap camera pan speed
reduced base barter impact and xp on delivery quests, also reduced difficulty of events during the delivery
beast hunter trophy trait effects drop rate of runestones

Beta 11 test 2
updated to 1.3.0.16
fixes legendary difficulties
fixed mod perks not applying
fixes invisble runed DLC weapons - 382 new images
fixes berserker beard clashing with barbarian beard
fixes crash on lone wolf start due to stash size, also gets crusader gear
cultists get a warlock - doesn't have a scythe yet
barter skill is roughly one tenth of previous value to align with DLC trader start

Beta 11 test 3
updated to 1.3.0.17
Fixes DLC backgrounds having the wrong icons
Fixes pretty females having ugly barbarian heads
Warlock has his gear
Bucklers are now stronger against a single opponent, but weaker against more than one.
Adds Parrying dagger, an offhand weapon for debuffing opponents. rare. Found and weaponsmiths.
Adds Estoc, a high tier two handed fencing sword, rare, found at weaponsmiths. Requires B&E
Adds Military goedendag, high tier goedendag. rare, found at weaponsmiths requires B&E.
Adds Two handed club, mid tier two handed mace. found at weaponsmiths. Requires B&E.
Adds reinforced wooden flail, mid tier two handed flail. found at weaponsmiths. Requires B&E
Adds cat 'o nine tails, low tier multihead whip. found at weaponsmiths and mushroom groves, and on cultists and flagelents. Requires WotN
Adds Dem Avalon's new Warden art
fixed a bug with deliver item contract rewards
level cap raised to 99

Beta 11 test 4
Adds Party start
Noble is now a captain for the deserters
Warlock is now a prophet for the cultists
Warlock, Seer, Vala and donkeys are now ok with cultist events
Warlock, Noble, Ranger, Berserker, Trader are all avatars
Milita can scale to 27, but has 20% bonus to strength calculations
Fixed towns being attackable but then trapping you in a load screen
Fixed issue with some battles not loading when taking a buckler or parrying dagger
Fixed issues with some battles not loading when some slings were diring pebbles instead of stones
Fixed warden graphic not showing in all situations
Various start text, backgrounds and tooltips updated

Beta 11 WotN Test 5
Merged the three slings into two slings.
Slings buffed to DLC stats and behaviour
Sling staffs nerfed to 40-55 damage, 8 range, but free ammo.
Adds back map configurtion when starting a new campaign
Fixes necro start armor errors
Fixes crashes when using bucklers
Fixes alp sleep sound file crash
Fixes party size getting reset after a reload
Adds back all vanilla orgin starts
Adds some Legends origin starts (this is still WIP - these all need passes)
Fixes the incorrect pre-wildman campaign warning when reloading a save game
https://drive.google.com/file/d/134GjxkcoswQE7U31I1faFuLv6Tg6d6kT/view?usp=sharing

Beta 11 WotN Test 6
Warlock begins with undead followers, resurrects followers as undead
Berserker begin alone
Noble begins with noble companions, can only recruit nobles or combat backgrounds
Ranger begins with two rangers
Beggar begins alone and hated by a noble house
Sisterhood start begins with seer, vala, shieldmaiden, noblewoman, fletcher and pickpocket. Can only hire women
Fixed not being able to enter cities with shepards in them

Beta 11 WotN Test 7
Worldmap figures fixed for all legends starts
Veteran perk points for starting bros, every 3 levels for milita, every 2 for everyone else
Adds Seer scenario, educated recruits cost less, uneducated recruits cost more.
Cultists and Flaggelants gain Scourging and Flesh Mortification perks for the cat 'o nine tails
Cat 'o nine tails now uses the Flagellate ability with a range of 1, applying three stacks of bleed
Beast Hunters gain 13 new 'Favoured Enemy' perks, allowing them to specialise in hunting specific enemies.
Beast Hunter scenario will now find more beast hunters to hire in large cities.
Barbarians gain Devastating Strikes, Debilitate, Second Wind, Last Stand and Battle Flow. They lose Student, Gifted, Fortified Mind, Bow and Crossbow Specialisations
Raiders have a hard time attracting recruits, anyone who isn't an outlaw costs 50% more. Outlaws will cost 10% less and have a 50% chance of gaining a trait. They have an increased chance of finding thieves, raiders and barbarians for hire. With a small chance of finding killers and assasins for hire.
Outlaw backgrounds are: assassin, barbarian, berserker, brawler, cultist, deserter, disowned noble, female disowned noble, pickpocket, gambler, graverobber, killer on the run, cannibal, necromancer, pimp, poacher, raider, thief, vagabond, wildman
Berserker has an offputing effect on all but the lowborn or outlaws, making them cost 25% more. He inspires combat backgrounds and outlaws, making them cost 10% less. Has an increased chance of finding barbarians for hire in small towns
Crusader will not hire outlaws, but pious recruits will be more numerous, happy to join his cause and 10% cheaper.
Crusader pious recruits are: adventurous noble, apprentice, eunuch, troubadour, flagellant, hedgeknight, historian, blacksmith, inventor, ironmonger, nun, shieldmaiden, squire, minstrel, monk, orc slayer, retired soldier, shepherd, swordmaster and witch hunter
Ranger starts alone, people who want to join the rangers will cost 10% less, others demand 25% more. Increased chance of finding poachers and hunters in small towns, with a 1/1000 chance of finding a ranger for hire.
Ranger recruits are: apprentice, assassin, beast hunter, bowyer, adventurous female noble, fletcher, disowned female noble, houndmaster, hunter, blacksmith, herbalist, inventor, taxidermist, lumberjack, orc slayer, poacher, retired soldier, swordmaster, witch hunter.
Warlock makes pious recruits deeply uncomfortable, with 33% becoming superstitious. Outlaw recruits enjoy the warlock carnage, but it leads 33% to develop paranoia. Increased chance of finding graverobbers in big towns.
Noble starts with a group of gaurds and more coin, hiring nobles and military backgrounds costs 10% less, everyone else costs 10% more. Able to hire noble house soldiers to his cause.
Sisterhood is led by a Vala and loses seer, recruits gain Hold Out. She is are more likely to find women willing to join her cause in towns.
Trading caravan has increased chance of finding donkeys, peddlers and caravan hands, default trading caravan removed.
Beggar will make all new hires sick and unhappy. Has 25% chance of being female
Hunters, Bowyers, Fletchers and female nobles gain Lookout, Sprint, Balistics, Close Combat archer, Double Stike. Lose Battleforged, Brawny, Colossus, Flail, Mace and Hammer specialisations
Poachers gain Lookout, Sprint, Debilitate and Double Strike in addition to their shortbow skills. Lose Battleforged, Brawny, Colossus, Flail, Mace and Hammer specialisations
Fixed poachers start crash
Fixed ranger not scouting locations
Fixed militia start not loading
Fixed Worldgeneration crashes.
Added more variance in the types of settlements created on each map.
Fixed a or so dozen missing perks (from pre DLC)

Beta 11 WotN Test 8
Fixed cat o nine tails not showing in inventory
Fixed perks not applying for Barbarians, Hunters, Bowyers, Fletchers and female nobles
Fixed warlock recruits not ressurecting on death

Beta 11 WotN Test 9
Fixed ranger start not loading due to using poacher size constraints
Fixed parrying dagger ID not being unique
Buckler effect is now 20 defense divided by adjacent enemies.
Fixed save game crashes introduced from previous test builds
Fixed Warlock undead companions going negative health
Crusader gains Adrenalin, and favoured enemy perks for: zombie, skeleton, ghoul vampire
Ranger gains favoured enemy perks for: spider, direwolf, goblin, ork, unhold
Seer gains favoured enemy perk for hexen
Berserker gains Adrenalin, negative status reduced with factions
Deserters, Sellswords and Retired Soldier: Lose student, gifted, fortified mind, dagger specialist. Gains Second wind, Sundering strikes, Composure and Steadfast
Seer gains staff skills, bandage mastery, drums of war, med ingredients and field triage

Beta WotN ll.2
Fixes battle bug with missing hand injury
Fix for Formations loosing items!
When selecting a new Formation for the first time, no longer do you start with a blank/naked set. It'll use the previous formation as the starting template. (Tip, if you rename the formation to "NULL" it'll force this to happen on existing formations)
Fixes Ranger and Lone Wolf origins not starting with Legendary difficulty
Fixes Hex battle crashes on Legendary Difficulty
Fixes a rare crash in battle with the ai_ranged behavior
Fixes Alp perk bug (alps now have underdog)
Adds a minimum contract payout: 100, 50, 30, 10 based on economic difficulty.
New Map Config option: Gucci Citadels - all Citadels will have Training Hall, Armor, Weapons, Fletcher, Barracks, Ore Smeleter, Blast Furnace, and Workshops.
New Map Config option: All trade locations - guarentees that at least of one of every location that produces something is on the map.

Beta 11.3 Released on Nexus
*Updates mod to work with 1.3.0.21
*Fixes all players joining 1v1 champion event battles
*Adds minimum Per Head payment for contracts - Based on economic difficulty (1,5,10,5)
*Fixes Rangers Cascade Shot to use ammo. Each shot is now a separate shot, similiar to quick shot, except with the half damage and shield bonus from this perk.
*Fixes issue where a Runed shield isn't displayed in the inventory.
*Fixes the Nobles' Inspire and Relax perks.
*Fixes incorrect party size for Legend Trader start.
*Reworks commander tent UI. No more drag and drop. Just select a tent, then toggle a bro to be assigned to it. Bros are listed in each tent from best to worst at the job.
*Fixes favored Hexe and Alp perks not being selectable.
*Fixes Levitate skill.
*Fixes a crash when loading a save game with a bro with missing hand injury.
*Fixes a crash with summoning skeletons.
*Fixes crash when using warlock hex skill.
*Fixes the buckler bonus. When using a buckler in combat, grants a +15 Melee and +5 Range bonus if adjacent to at most 1 enemy.

Beta 11.3.1 Released on Nexus
\*Fixes crashes reported from havnig buckler equipped.

Beta 12 - Monster hunt

Hark! The beasts approach!!
In this release we wanted to expand on the ideas of monster hunting and beast slaying introduced in the DLCs.

You begin by selecting a favored enemy beast, indicating you are ready to start down the beast hunting path. This will give you an immediate +5% bonus to damage, melee and ranged attack against your chosen foe.
Now you will need to begin hunting your enemy, for each one you kill, you will become better at fighting them, after killing 100 strength worth of enemies, your bonus grows by +1% damage, melee and ranged. This bonus scales indefinately, the more you kill, the stronger you become.
When you reach a total bonus of +10%, word will spread of your achievements, and heralds will seek you out with brand new contracts to hunt more difficult versions of your chosen foe. These contracts will be exceptionally difficult, but offer huge rewards and unique legendary items.

Redback spiders - Elite spiders that have a poison dealing 10 damage each turn, decreasing by 1 damage per turn over 10 turns. Damage is doubled when in a web. The have increased AP so they can web and bite at the same time, or bite twice in a turn. Increased stats and improved AI.
Drops redback poison, can be used to craft:
Redback spider helm - made from the carapace of a redback spider, grants the web skill
Redback dagger - made from the fangs and poison gland of a redback spider, inflicts redback poison

White Wolves - Elite direwolves with increased AP so they can attack three times in a turn applying overwhelm. Or howl twice increasing their allies resolve by 30 each time. All other stats increased, and more cunning AI. Increased stats over frenzied direwolves.
Drops white wolf pelt that can be used to craft:
white wolf helm - decreased the morale of adjacent enemies by 20
white wolf cloak - decreased the morale of adjacent enemies by 20 and increases armor by 30

Skin Ghouls - Elite nimble ghouls with groteque elongated arms that can reap in an arc over two tiles, applying 5-10 damage, a 5hp bleed and a 25% chance to decapitate or disembowel. Those values are multipled by the ghoul's size so a Tier 3 skin ghoul can hit all of your units within 2 tiles for 15-30 damage, with 15 bleed, a 75% chance to decapitate and a 75% chance to disembowel. Increased stats, improved AI, and footwork.
Drops Skin Ghoul skin that can be used to craft:
Skin Ghoul Helmet - Medium armor that grants the wearer the ability to devour corpses to heal
Skin Ghoul Armor - Medium armor that grants the ability to heal each turn
Skin Ghoul Blood potion - Can be used to heal 10% of your missing health per turn, over 4 turns

Demon Alps - Elite Alps who cast a burning realm with four shadows per turn. They levitate and summon fields of flame filled with tormented souls, combined with a horrifying scream and the ability to feast on corpses. Increased stats and improved AI
50% chance of dropping Demon Alp Skin
Demon Alp Helm - Grants horrific scream
80% chance of dropping a Demon's Third Eye that can be used to craft:
Demon Alp Trophy - Grants +10% experience gain
Normal alp trophies now grant +5% experience gain
50% chance of dropping helm rune stone

Greenwood Schrats - Elite Schrats with an even tougher shield that spawn many more greenwood saplings, who in turn spawn regular saplings. They just keep on multiplying. Increased stats
50% chance of dropping ancient green wood that can be used to craft:
Heartwood shield - regenerates 20% durability each turn in combat
Heartwood sap potion - grants 3 turns of perfect focus
50% chance of dropping a shield rune stone
To hunt them, take the 'Favoured Enemy Schrats' perk, which is available to: beast hunters, ranger, taxidermists, hunters, herbalists and lumberjacks

Adds Rock Unholds - Elite Unholds with thick armor that regenerates in addition to their health regenerating. Increased stats
Drops Rock Unhold Bones and Hide that can be used to craft:
Helm of the Mountain - regenerates durability each turn
Armor of the Mountain - regenerates durability each turn
The contract to hunt these beasts is unlocked by a bro selecting 'Favoured Enemy Unhold' perk, which is available to beast hunters, taxidermists, hunters, ranger, berserker, sheppards and miners.

Adds Stollwurm - Elite wurms that can burrow across the map and regenerate health each turn. Increased stats
Drops stollwurm blood and scales That can be used to craft
Stollwurm scale cloack - Adds 80 durability and immunity to stun
Stollwurm helmet - very durable, gives immunity to knockback and grab, immunity to surround maluses, and 0 fatigue from being hit (stalwart, steadfast and battleheart)
Stollwurm blood - grants 3 turns of indominatable
50% chance of dropping an armor rune stone
The contract to hunt stollwurms is unlocked by a bro selecting 'Favoured Enemy Lindwurm' perk, which is available to beast hunters, rangers, hunters, taxidermists, fishermen and miners.

Adds Hexen Coven Leader - Elite Hexe that can charm for five turns and cast magic missiles
50% chance of dropping Glowing hexen hair that can be used to craft
Hexen Leader charm - Grants +10 Resolve
Gnarled staff - grants Hexe spell to the wielder
Potion of Ichor - Grants +20 Health and Fatigue every turn for eight turns, also applies goblin poison for three turns

**dynamic perks**
Over the past few releases we've been trialling custom perk trees for different backgrounds, and your feedback has been overwhelmingly positive about this idea. While running these trials, we have also been building up a perk library, with the goal of massively increasing the perks available to all mercenaries.
With this release we have gone all out and given every mercenary you hire a unique perk tree. We have assembled a library of over 260 perks, then arranged them into groups of perks that have synergy together.
We then assigned those groups by hand to each background, so that every background had gauranteed access to thematically appropriate perks.
However, those background groups only make up half of each mercenary's tree. The other half is randomly picked from the perk groups, providing variety while retaining the synergies.
Each mercenary gets 6 of the 15 weapon groups, 2 of the five defence groups, and eight from the 13 traits, 8 enemy groups and 6 class groups. This provides millions of possible combinations.

Unarmed skills
Unarmed skill has always been strong in legends, it scales off initiative and hitpoints. Now there are three new perks to give more depth:
New Perk 'Kicking' - Active skill to push back and fatigue enemies
New Perk 'Grappling' - Active skill to stun and fatigue enemies
New Perk 'Unarmed Mastery' -Reduces fatigue and increase armor penetration unarmed attacks
Of course brawlers are gaurantees all three.

Medium armor skills
There is a very strong nimble vs battleforged divide that drives mercenaries to the extremes. We wanted to break this dichotomy and encourage other kinds of armor.
New Perk 'Balance' grants up to 30 bonuse melee and ranged defense if your current body armor is equal to twice your current initiative. The bonus decreases for every point of difference between the two, to a minimum of +5.
New Perk 'Matching Set' grants up to 5 fatigue per round if your helmet and armor values match.
New Perk 'Lithe' - Like nimble, but with the 15 fatigue floor raised to 30, and the damage mititgation reduced.

Bard class
You'll find minstrels and troubadours have some new tricks up their sleeves, having gained Daze and Entice to control the battlefield. They also have
New Perk 'Drums Of War' - active skill to reduce the fatigue of all allies

Stealth skills
Devious backgrounds can get a little sneaky
New Perk 'Camouflage' - Master of concelement and blending in. Can hide from enemies in any terrain until next attack or moving adjacent to enemy. Can't be activated if adjacent to enemy.
New Perk 'Blend In' - Makes enemies 50% less likely to attack you instead of someone else

Healer class
Monks and Nuns have also got some new abilties, with 'Bandage mastery' to stop the bleeding, and 'medical ingrendients' that will help pay for:
New perk 'field triage' - lets you spend 5 medicine to heal 1 hitpoint in battle

Repair class
Blacksmiths and Seamstresses are not to be outdone, in addition to two tool storage perks, they have picked up
New perk 'field repairs' - lets you spend 5 armor parts to repair 1 point of damage in battle

Chef Class
Butchers, bakers and servants can help out too with:
New perk 'field treats' - lets you spend 50 food to bring mercenaries from wavering to steady

Staff Skills
We have had staff mastery for a while, but it was mainly used by the seer. Now we have added two more perks to make staves a more interesting option
New Perk 'Staff Spins' - Any staff hit that would usually daze, also stuns
New Perk 'Staff blocks' - Wielding a staff grants +20 melee defense

**Greatsword skills**
Sword mastery split into sword mastery and greatsword mastery.
Sword mastery - Riposte has no pentalty to hitchance, Slash, Gash and Lunge gain +5% chance to hit
Greatsword Mastery - Split, Swing, Overhead Strike and Great Slash gain +5% chance to hit
Greatswords are Greatsword, Longsword, Warbrand and Rhomphaia
Greatswords have Great Slash Instead of Slash. Great Slash costs 3 more fatigue, but grants +30% armor penetration.
New Perk 'Forceful Swings' grants +10% damage to AOE attacks

**Spear skills**
New Perk 'Spearwaller' grants -25% fatigue usage on spearwall, stacks with spear mastery
New Perk 'Thrust Master' grants +15% damage on the 'Thrust' skill

**Other new skills**
New Perk 'Assured Conquest' - 10% melee skill, melee defense and range dfense when at confident moral.
New perk "smackdown" knockback enemies when you have more health and fatigue than them. added to hammer group
New perk "smashing shields" deal +10% shield damage on any hit, added to axe group
'Sling mastery' adds much more accuracy than before, though slings also begin with less accuracy. Slingstaves also have 'bash'

**Better obituaries**
Integrates Boyski's Entire Better Obituaries mod into Legends, showing each mercenary's background, traits, stats and talents.

**Shield Rework**

Adds paintable tower shields, with 'fortify' skill to shields surrounding allies and 'safegaurd' skill to sacrifice some of your own defence to shield someone else.
Towershields available at armorsmiths or near military attached locations, or will spawn on shieldmaidens and soldiers.
bucklers gain "buckler bash" skill to daze enemies
parrying daggers gain the "engarde" skill to lower enemy defenses

**New events**
Adds barbarbarian vs shieldmaiden event
Adds blacksmith crafts armor event
Adds blacksmith fixes equipment event
Adds butcher vs donkey event

Warlock:
Warlock's deathly spectre reduced from 90% chance to resurrect to 66% chance
Warlock can trigger cultist events

Berserker:
Berserker rage nerfed. lowered to 1 stack per hit from 3 and 3 stacks per kill, from 5. Falloff per turn raised to 2 from 1.
Nudist nerfed. requires no clothes, damage reduction scaling reduced from 40 to 30%.
Berserker gets kick, grapple and unarmed mastery

Crusader:
True believers are no longer effected by allies fleeing or dying.
Crusader gets shield bash, shield push, shield mastery and field repair. Undead enemy perks now scale.
Crusader will find monks as he should

Noble:
Noble non-supporter cost lowered from 50% to 25% to standardise with other starts
Noble gains first triage, tools drawer and field repairs. Favored enemy groups spread out.

Ranger:
Big Game hunter nerfed. Calculation fixed so you correctly gain percentage damage rather than multiplier damage. Effectively 100 times less damage. Can still one hit kill things, but you have to be low on health, as intended.
Ranger hires should trigger in big cities
Ranger gets 'blend in' and 'camouflage' perks to enable sneaky play.
Favored enemy perks spread out
Fixes Second Wind perk from crashing battles
Fixed nightvision to correctly apply

Seer:
Teleport nerfed to 40 fatigue, to match darkflight.
Levitate fixed to only apply for one turn

Sisterhood:
Adds Wildwomen, get the same events as wildmen, all wildling events updated accordingly the wildwomen spawn in the same places, though less likely.
Peddlers and cultists have 10% chance of being women, events updated.
Archery contests can attract female nobles, Disbanded troops situations can attract shieldmaidens
Female background balance pass, this increases the variability of backgrounds, allowing for outliers who are significantly better or worse than the average.
Farmhands and milkmaids, Millers and bakers, Minstrels and troubadors, Servants and housemaids, Tailors and housemaids, Thieves and pickpockets, wildmen and wildwomen, Disowned and adventurous nobles and ladies have wider maximum and minimum rolls for all stats
Adventurous female nobles now have potential to roll the highest ranged skill of any background. They also have a perk to become the best archer in the land.

Deserters:
Deserters have gauranteed skills for spears, dagger, shield and heavy armor. They are fit, large, trained and devious.
Deserters will find more deserters, retired soldiers, disowned nobles, bastards and swordmasters for hire. Their hires have a 60% chance of being cowards
Deserter volunteers will arrive twice as often.

Raiders:
Barbarians have gauranteed skills for greatsword, axes, hammers and light armor. They are large, vicious and sturdy, and have perks for hunting civilians, mercenaries and nobles.
Fixes raider recruits having too many traits
Raider volunteers arrive twice as often

Lone Wolf:
Hedgeknights are gauranteed skills for: Greatsword, polearm, axes, heavy armor. they are Trained, Fit, Vicious and have a perk for becoming the best swordsman in the lands.

Cultists:
Cultists are gauranteed skills for Cleaver, Flail, cat'o'nine tails and medium armor. They are Vicous, Tenacious, Devious, Martyrs
Cultist volunteers and scacrifices happen twice as often.
Cultists have a 10% chance of being women, all of their events updated accordingly

Poachers:
Poachers are gaurantees skills for bow, slings, shortbow, light armor. They are Agile, Fast, Vicious and have skills for hunting beasts.
hunting events happen twice as often.

Militia:
Every background now has gauranteed perk groups and random perk groups.

Trader: Fixes tooltips on bribe, hover on an enemy and then view the tooltip

New start: Random Trio. Three random level 2 backgrounds. Very useful for trying the new perk trees and adding extensive replayability. It is possible to get any combination of any legends background, including three warlocks. Some of these combinations may have unexpected interactions.
New start: Random Solo. Level 4 avatar of a random background.

Beta 12 - Test 3

Fixed graverobbers crashing game when entering towns
Fixed bucklers crashing game when at a distance of -1 tiles (when retreating)
Fixed party start noble having no party size skills
Fixed recruited noble, converted cultists, monk turned flagellent and pacified flagellent having no skills
Fixed broken outlander perks on sellswords
Fixes Smackdown not being selectable
Fixed crash from smackdown missing a function
Fixed missing sword group on adventurous noble, cannibal and ironmonger
Fixes Recover missing from fit group
Fixes Random solo having same description to Random Trio
Fixes Staff skills having duplicate descriptions.
Fixes issue with smashing shields causing attacks to fail
Fixes beggar getting free recruits
Hedgeknight gets hammer group instead of axe group
Crusader gets greatsword perks
Noble start now gives Quick Hands instead of Bags n Belts
Known issue: favored enemy perks don't select.

Test 4:

New Perk "Bloodbath" added to the Cleaver group, gives +5% resolve and fatigue for each bleeding character in the battle
New Perk "Clarity" that gives +1 Action Points
New Perk "Alert" that gives +20% Initiative
New Trait group "Calm", which includes "Perfect Focus", "Clarity" and "Alert"
Hoggart, early access and militia scenarios given more money to match their easy rating
Noble's retinue all given throwing group and start with quick hands
Last Stand buffed. math reworked, buffed to directly add melee and ranged defense instead of using a multiplier. now gives 1 melee and ranged defence for every 5% missing health.
Balance buffed. math reworked, to directly add melee and ranged defense instead of using a multiplier.
Lithe nerfed. To half the bonus of nimble with twice the equipment limit and half the falloff.
Grapple reworked to apply a 'Grappled' effect instead of stun, lasts for two turns, halves max fatigue and reduces fatigue recovery by 20 per turn.
Recover moved to first tier of Fit group
White wolf helm and pelt effect lowered to 15 resolve each
Buckler bash ability order changed to fix the spearwall bash bug
Updates favored enemy perks to provide more indication of the rate of bonus increase.
Fixes favored enemy archer script not found error
Fixes missing image on favored enemy schrat overlay
Fixes caravan gaurds not being included in the the favored enemy caravan perk
Fixes missing entity errors for Favored enemy: archer and caravan
Fixes Random solo scenario getting stuck at 99%
Fixes broken description for Staff Block
Fixes random trio not all having veteran perks
Fixes an issue with smackdown and smashing shields not knowing who their user was
Fixes description error on unarmed mastery
Fixes the last instances of Staff Slings, there should only be Sling staves and slings now
Fixes issue with sling mastery script not found error
Fixed instance of shovel skill not being selectable
Fixes incorrect fatigue values in Grapple tooltip
Militia background has a 10% chance to be female
Adds chance for enemies to be female, applies to: Bandit Poacher, Bandit Rabble, Bandit Marksman, Master Archer, Barbarian Thrall, Barbarian Drummer, Peasants, Weidergangers, Armed Peasants and Milita.
All backgrounds given a gauranteed ranged group

Test 5
Fixes favored enemy perks not working
Fixes Settlement hire roster reverting to vanilla perk tree after loading saves.

Beta 12 Test 6

Fixes crash when Man Mangler weapon is used
Fixes crash with buckler effect
Fixes Smashing Shields Perk
Fixes Smackdown perk.
Fixes Fortify skill.
Fixes favorite enemy kill stats not being saved

https://drive.google.com/open?id=1gf6O8KUa9VEY3XCQDGF8XsIeKcZvwBlj

Beta 12 Test 7
Fixes Matching set perk
Fixes possible crash with Smackdown
Reworks the Tower shield Fortify perk. Fortify grants a +5 Melee and +5 Range defense bonus only to self. Intended to be used when not in a proper shield wall formation (effectively grants shield wall bonus).
Tower shield Safeguarding perk is now +15 / -15 (guarded / guarding)
Fixes Safegaurding perk
Adds craftable cloaks for redback and hexen
AP and HP buff to skin ghouls,
HP and armor buff to white wolf
AP, HP and Armor buff hexe leader, also gains the schrat racial.
Stollwurm gets less HP but more AP.
Costs increased for crafting the new beast items
Costs decreased for crafting bags
Fixes crash when spawning female master archers.
Fixes Clarity Perk.
Fixes whitewolf companion loot.

Beta 12 test 8
Fixes isStacking bug causing un-enterable towns
Stops Smackdown working on enemies immune to knockback, noncombatants, dead or dying enemies, or if it has already pushed someone to that tile.
Fixes spelling on redback dagger.
Removes the kill requirement on the new contracts, you just need the perk now.

Beta 12 test 9

Gives barbarians and iijirock new perks on legendary difficulty
Fixes AI errors with new creatures
Vala won't show up before your bros have a combined level of 10. If she dies, it will be 60 days before another vala can appear.
Fixes Clarity perk adding AP on each save/load
Fixes bug that prevents dynamic trees from reaching their full perk quota.
Contract reputation calculations reverted to vanilla, making early game contracts harder.
Bandit Rabble are more likely to be wearing clothes and hats, have True Believer so they are less likely to flee, new AI more prone to flanking and killing.
A QA pass cross referencing all starting equipment against all starting perk groups
Fixes evasion Perk.

https://drive.google.com/open?id=1TuuLxURW1oZN1LZ1HGKL2SpW2Y8jT3at

Beta 12 test 10
Adds description of guaranteed perks for each background (hover over character background on hire screen)
Tryout recuits now also reveals the perk tree for that recruit.
Early game contract difficulty scaling restored, though vanilla contract payout scaling remains.
Towershield nerfed to +25 melee and ranged defense for -30 stamina at 1000 gold, so it offers the same defense and stamina cost of holding two shields, at twice the price.
White Direwolf gains inspiring presence, fast adaption, backstabber, fearsome, battleheart, true believer and a new perk "terrifying visage" that reduces the resolve of any adjacent enemy by 15. On legendary difficulty it gains Battle forged, last stand and second wind. AI changed to flank more and chase down fleeing units. This means it won't run and will fight until the last, its pack won't run easy either, but your team will, and then they are hunted.
Redback spiders gain nimble, rotation, recovery, underdog and overwhelm. Fixed redback spider bite to correctly apply redback poison. On legendary they gain battle forged, crippling strikes and inspiring presence. Their bite now stuns for a turn, this is stopped by poison immunity, but not by stun immunity. Their AI is now more defensive, and will prioritises easy to hit targets so they can apply poison stacks more easily.
Antidote now works on redback spider poison
Redback scenario changed to one redback and six spiders to reflect difficulty, scenario now has antidote
Sling perks reordered
Rabble are each considered harder, and give more xp. This reflects their new behaviours. They are still about half a thug, instead of a quarter.
Skeletons gain damage reduction against Cascade strike, Piercing shot, magic missile and siphon
Hand to hand can no longer do negative damage, tooltip is more accurate, and won't show up on donkeys. Brawlers and Berserkers do +25% damage
Donkey Kick can no longer do negative damage
Changes Evasion perk to not require a free offhand.
Fixes the fall damage calculation on smackdown
Fixes Hidden/Camoflouge Perk.
Fixes Specialist Staff skill perk.
Fixes Sling Mastery perk (accuracy with distance just kept increases)
Fixes Rock Unhold not repairing armor each turn

https://drive.google.com/open?id=19effkSAgxnxc6uGOdMDZkz_F7BxAbJFy

Beta12 Test 11
*The new legendary contracts will spawn correctly after getting the perk, and with new contracts banners
*Fixes to legendary contracts not completing, spelling, grammar, new text, lowers payouts, reduces chance and size of upfront payments.
*Adds Forest wraith's Bastard Sword, Battle Glaive, Glaive, Militia Glaive, Swordstaff, Mage swordstaff, named bastard sword, named Glaive, named swordstaff.
*The new weapons can be found in weaponsmiths and on bandits, mercenaries, militia and nobles.
*Goblin spear and named goblin spears buffed.
*Rabble lose True Believer, instead gaining Coerced, that gives them true believer and a resolve buff whenever there is a bandit on the field, they lose resolve when there are no bandits. Rabble no longer spawn without bandits.
*Adds 'Freedom of Movement' perk that gives damage reduction as your oppontent tires. Added to Light Armor tree
*Chains can flail and lash at a range of 3, but with -10 chance to hit
*Lithe damage reduction reduced significantly
*Last stand becomes "Gain 1 Melee and ranged defense for each 1% of missing health below 50% health."
*Second wind becomes "Fully refresh your fatigue when falling below 50% health"
*Clarity now only works if you don't have berserk
*Adds Inspiring presence to inspirational tree, instead of assured conquest
*Fast tree gains anticipation but loses dodge, light armor tree loses anticipation.
*Composure and stalwart swap places in sturdy tree
*Rebound becomes T7 perk
*Shield bash becomes T2 perk
*Fixes crash when fighting master archers
*Fixes Matching set perk
*Fixes enemies with greatswords not having a single target attack
*Fixes missing berserker tattoo brush
*Fixes character screen crash on hexen escort battles.
\*Fixes party start having 0 resources

Beta 12 Test 12
Adds new perk "Onslaught" that provides a 50% chance to apply daze on any attack where your initiative and fatigue are higher than your opponent's. added to the mace group
Adds new perk "Back to Basics" that provides fleeing characters a chance to rally when hit, equal to half their resolve. Added to Trained Group in place of Hold Out
Smackdown changed to 50% chance to knockback when your hitpoints and fatigue are higher than your opponent
Glaives now have unique skill icons for each ability
Staff bash and staff daze now have unique skill icons for each staff
Chains swap out Lash for Thresh
Berserker gains Back to Basics, Alert, Smackdown, Feint, Onslaught and Freedom of Movement
Berserker in party start gets unarmed skills
Crusader gains Back to Basics, Feint, Smackdown and Onslaught
Noble gains Back to Basics, Feint, Clarity, Onslaught, Lithe, Matching Set and Balance
Ranger gains Back to Basics, Alert, Feint, Onslaught, Lithe, Matching Set, Balance and Freedom of Movement
Seer gains Alert and Clarity, magic missile does about 20% less damage
Warlock gains Bloodbath, True Believer, Debilitate, Staff mastery, staff spins, staff block, Lithe, Blend in, Clarity, Balance, Camoflouge, Field Triage, Favoured enemies Civilian, Ghoul, Hexen and Alps.
Warlock loses Colossus, Dodge, Anticipation, Rotation, Brawny, Overwhelm, Hex, Reach Advantage, Underdog, Footwork, Pathfinder, Underdog, QuickHands, Composure, Rally the troops, Last stand
Warlock hood now grants +20 hitpoints and increases your morale each time you get hit
Warlock cloak now grants +20 hitpoints and grants +10% melee skills, melee defense and ranged defense when at confident morale.
Warlock hood and cloak are now craftable using ingredients from alps and hexen
Warlock no longer begins with warlock cloak and hood.
Undead minions heal at 10% the usual rate and are effected by injuries, though not until the end of the battle, they gain 10% experience instead of 33%, they are no longer upset by sacrifices
Deathly spectre returned to 90% chance from 66%
Gruesome feast is now t7, miasma is t7, insect swarm is t6
Close Combat Archer is now T7
Fixes "Bloodbath" not showing up in the cleaver group
Fixes Gravesman skill not granting knock out
Fixes buckler bash being used as attack of opportunity.
Fixes gravediggers and graverobbers not having Ressurectionist
Fixes enemies not using glaives and swordstaves
Fixes Herbalists having woodaxe skills
Fixes Clarity not loading, and breaking saves with it taken
Fixes error with Coerce
Fixes error with Back to basics not knowing who its user was
Fixes error with Bloodbath outside combat
Fixes error with Deathly Spectre not having an icon

Beta 12 Release 13

*Fixed perk trees disappearing when bro background is converted to another. When a bro converts to another background he will keep his current tree, and the guarenteed perks from the new background will be added. All spent perks and points will be reset as well.
*Fixed Hexe cloak typo
*Fix for buckler crashes
*Fixed up the unknown and known perk icons when hiring.
*Adds 4 star contracts.
*Fixes pay scale on legendary beast contracts.
*Adds back minimum strength levels for legendary beast contracts to spawn.
*Each Favorite enemey perk now adds a 1% chance for every 10 kills from that group for an enemy in a party to become a champion/miniboss.
*Swordstaffs are toned down
*Swordstaffs moved from spears to staves.

https://drive.google.com/open?id=1vEchdPD9M5hEMhcrIEyBbV9yXW21DCgL

Beta 12 Release 14

*Fix typo in Favorite enemy tooltip
*Fix crashes when AI equips glaives and spearstaff
*Fix last of the known buckler crashes.
*Fix Camping Tent windows disappearing after reloading a save.
*Adds names to the new legend beast blueprint items in the taxidermist.
*Adjust the tryout icons to remove overflow.

Beta 12.1

*Fixes Ranger nightvision perk.
*Fixes player world map base image resetting after camping.
*Fixes spelling errors in typos
*Fixes cat'o'ninetails flaggelate tooltip range
*Fixes cat'o'nine not having disarm
*Adds new skill icons for flaggelate and ninetails disarm
*Stops spiders sometimes becoming champions and fights not loading as a result
*Fixes party start characters being both loyal and disloyal
*Fixes Assured conquest perk.
*Fixes Balance perk.

Beta 12.2 Released on Nexus
*Fixes onslaught perk
*Fixes named warlock cloak and hood crash.
*Fixes crash from trying to load female sounds.
*Fixes low mercenary spawning with glaive.
*Updates Balance perk: Halve the falloff from initiative. This means less swings from 5 to 30.
*Fixes Field Triage perk.
*Fixes Field Treats perk.
*Fixes Field Repairs perk.
*Fixes crash when equipping shovel.
*Fixes incorrect images and names for the longsword.
*Necro commander starts with Dark Cowl now (so he can craft the upgrade).
*Updates Recover Perk: Gain 5.5% fatigue reduction for each action point available. Recover can not be used if another skill is used that turn.

Beta 12.2.1 Released on Nexus
\*Fixes Recover perk not recovering any fatigue.

Beta 12.3
*Fix a possible crash in Onslaught Perk.
*Fix incorrect male sounds on female enemies.
*Update Lithe description.
*Fix necro hood and cloak giving continuous HP on reloads.
*Fixes a crash when killing a Wolf (From gobbo wolf rider) when having the Fav Wolf perk.
*Fixes legend beast contracts being spammed.
*Adds legend skin ghoul contracts.
*Fixes missing runed towershield images.
*Fixes tooltip errors with the inventors prosthetic appendages.
*Fixes not being able to take the staff mastery perk.
*Adds new perk: MindOverBody: Reduce fatigue cost of actions based on resolve.
*Balance Perk changes: Bonus is applied to damage reduction as well as defense.
*Sling staff gets +1 min and max range, +5 min and max damage. Now has -40 base accuracy, then gains +5 accuracy per tile
*Sling loses -5 max damage, +1 minimum range and -10 base accuracy
\*Military Goedendag gains Cudgel in place of Knock Out

Beta 12.3.1
*Muscularity damage nerfed from 20% of HP to 10% of HP
*Full Force damage nerfed from 10% of body armor to 5% of body armor
*Devastating strikes nerfed from +20% damage to +10% damage
*Fixes sling staves using their base accuracy as their accuracy per tile
\*Fixes swordstaves failing to load

Beta 12.4
*Random character stat distributions are now weighted towards the perks in the random tree. IOW, characters should now have better attributes that compliment their unique perks in the tree.
*Gamblers lose Vicious perk group and gain Calm perk group, Herbalists lose organised and gain Calm, Monks and Nunes lose favoured enemy undead, and gain Calm. tailors and seamstresses lose Fast and gain Calm, Washerwomen lose indestructible and gain Calm. (this may result in broken saves)
*Updates descriptions for vanilla starts to show what has changed in legends.
*Fixes Freedom of Movement, Onslaught and Smackdown all triggering when user has more fatigue, instead of less. Should now need to be less exhausted than your enemy for them to work.

Beta 12.4 test 2
Adds a basic statistical normal distribution to attribute calculations to create more "normal" people while still allowing more extreme outliers.
Increases the number of gauranteed weapon groups to 8
Grapple inflicts twice the fatigue
Kick and Hand to Hand cost and additional 10 fatigue
Unarmed skills can now show up in the general weapon pool
Fixes "Attribute not found" error
Rebalanced gauranteed perks for each background to account for dynamic stats.
Barbarian gains trained, beast hunters gain devious and agile. beggar swaps agile for calm. butchers gain calm. caravan hands gain Organised. Cripples swap vicious for intelligent. Eunuchs gain calm. adventerous ladies swap fast for agile, gain vicious. widows swap agile for organised. Fishwives gain calm. Disowned ladies swap intelligent for vicious. Bakers gain calm. Troubadours swap agile for fast, gain calm. housemaids gain calm. seamstresses gain intelligent. Pickpockets swap knife skills for crossbow, lost agile, gain calm and martyr. Gravediggers swap indestructible for organised. Graverobbers swap fast for large. Historians swap agile for inspirational. Houndmasters swap agile for indestructible. . Killers gain Large. Blackmiths gain organised. Cannibals gain calm and martyr. Herbalised gain organised and agile. Inventors gain calm and indestructible. Ironmongers gain fast and properly gain repair. Noble warriors swap vicious for sturdy. Noble soldiers swap vicious for fast and fit for sturdy. Nuns gain martyr. shieldmaidens swap agile for fast. taxidermists gain fast. Militia gain sturdy. Miners gain trained. minstrels gain fit. Orc slayers gain inspirational. Peddlers gain calm and intelligent. Poachers swap fit for vicious, gain devious. Raiders swap devious for fit and large. rat catchers swap vicious for martyr and agile for calm. refugees swap agile for indestructible. Sellswords gain sturdy. Servants gain calm and intelligent. Shepherds gain calm. Swordmasters gain sturdy, tailors swap intelligent for fast and vicious. Thieves gain martyr. Vagabonds swap devious, vicious and agile for organised, fast and fit. Wildmen gain indestructible. Wild women swap devious for vicious, swap sturdy for large and gain indestructible. Witchhunters gain inspirational and intelligent.
Hunters gain devious, kings guard gain Large, Messengers swap large for organised, militia swap sturdy for vicious and indestructible for agile to match their vanilla stats. Miners swap fit for indestructible to match vanilla stats. Monks gain organised. Retired soldiers lose vicious and large, gain organised, inspirational and fit.
noble slingers defense buffed slightly
Blacksmith nerfed back in line with other backgrounds.
Shieldmaiden ranged skill and initiative nerfed
Herbalist gets new titles and chance to be female
Donkeys have a chance to be female

Beta 12.4 test 3
Shifts average stats down slightly so that dynamic stats have exactly 0 net impact
Fixes crash from onslaught
Redback spider bite nerfed by -10 min and max damage, -20% armor damage, -20% direct damage and -20% chance to disembowel.
Parrying dagger correctly effects Melee defense instead of melee skill
Parrying dagger has 36 condition instead of 24
Split shield only does 10% damage to parrying dagger
pickpockets gain knife skills
Weak Berserker gains addrenalin
donkey ladies fixed
refugees can now be female
Many events to have female text and participants:
*Female refugees and nuns can now help in the Children's crusade
*Female refugees and bloodthirsty, brutish and violent females can take part in the civilwar refugee event
*Female refugees, widows and housemaids can take part in the hedgeknight vs refugee event
*Female refugees, seamstresses and pickpockets can take part in the wear and tear event
*Female refugees can take part in the minstrel/troubadour regails refugee event
*Female refugees can take part in the refugee vs raider event
*Female refugees and widows can feel bad for the thief in the thief caught event
*Female refugees can take part in the Walker's bond event
*Nuns, warlocks, seers and supersticious females can now take part in the Bad Curse event
*Nuns can take part in the Cultist vs old Gods event
*Nuns, herbalists and seers can take part in the even to cure Ailing
*Nuns, Inventor, seer and dumb females can take part in the Education event, cooldown decreased on the event to once a month
*Nuns, herbalists, rangers and valas can take part in the giant tree in forest event
*Nuns, female cultists, inventors, seers, noble slingers and rangers can take part in the "how far is the sun" event
*Nuns, troubadours and seamstresses can take part in the pimp vs harlot eventt
*Nuns can take part in the Relgious peasants event
*Nuns can take part in the "supposed witch" event, which now has a chance to give you a free female recruit, with a small chance for a Seer.
*Nuns, brutish women and bloodthirsty women can take part in "Troublemakers bully peasant" event
*Disowned ladies and female militia can be trained by the brawler in the "Brawler teaches" event
*Female friendly event text for "combat drill", "More action", "More men", "Wounds heals","Rookie gets hurt" and "all naked" even
Now possible to encounter female enemy bounty hunters, cultists, mercenaries, militia and wildwomen
Well supplied situation grants +50% rare items instead of default +15%
Beast hunter scenario starts with crafting tent
Lone wolf starts with training tent
poachers start with hunting tent
Fixes enemies not knowing how to use chains
Vala inscribe perk text updated to explain why you would want rocks

12.4 Test 3.1
fixes mislabeled direwolf tree
Sisterhood start now has food, and begins with gathering tent
fixes error in donkey backround

Beta 12.4 Test 4
*fixes legend crafted items not having unique names
*Fixes legend crafted items not adding armor values
*perk attribute groups have tertiary attributes to ensure equal maximums for each attribute
*Apprentice swaps agile for trained, bowyers swap intelligent for calm, adventurous ladies swap vicious for fast, housemaids swap fit for intelligent, hedge knights gain large, hunters swap fit for vicious, blacksmiths swap organised for indestructible, cannibals swap calm for large, monks swap organised for indestructible, poachers swap fit for calm, swordmasters swap fit for large.
*Eunuchs can not be charmed by hexe or hexe coven leadership
*Adds new perk Escape Artist to Beast Hunters. Grants immunity to webs and nets.

Beta 12.4.1
Adds an Asssassin commander start, focused on stealth and damage
Camouflage no longer disapears at the end of turn, only disapearing when you attack or stand next to someone
Debilitate and Marked target now lasts three turns
Escape artist now makes Break Free always succeed and be cheaper, rather than being immune to root
Brawlers hand to hand bonus reduced from +250% damage back to the intended +25%
Berserker, Crusader, Seer and Ranger begin at level 3 to make up for the harder early game.
Crusader and Ranger have a 25% chance of being female
Fixes tooltip error from Freedom of Movement
Fixes Pitchfork skills not working, they now effect wooden pitchforks as well
Fixes named crossbows being invisible in the inventory
Adds upgraded images for Large pack from LaikoSoM
Fixes missing image for dazed effect

Beta 12.4.2 released on Nexus
*Fixes Break free perk crash
*Fixes assassin scenario
\*Fixes burning witch event

Beta 12.4.3 Released on Nexus
\*Fixes Break free chance tooltip and error in combat log.

Beta 12.5 Test 1
Perk descriptions updated to show perk groups, making the dynamic perks system more transparent
Adds Skin Ghoul contracts
Mind over body now has falloff. 100 resolve halves your fatigue, 150 resolve thirds your fatigue, 200 resolve would quarter your fatigue.
Polearm group fixed to give Executioner instead of Slaughterer
All class weapon perks have standardised bonuses and apply to others weapons of that type.
Butcher's Strikes from 10-15 to 4-12 damage. 25% of this perk applies to other One handed cleavers except whips
Butcher's Fillet from 15 to 12 melee skill to 25% of this perk applies to other One handed cleavers except whips
Blacksmith's Heavy Hammer from 5-15 to 4-12 damage. 25% of this perk applies to other One Handed Hammers
Blacksmith's Technique from 15 skill and 50% armor damage to 12 skill and 40% armor damage. 25% of this perk applies to other One Handed Hammers
Knife Fighting from 5-15 damage to 4-12 damage. 25% of this perk applies to other daggers
Prisoner's Rush from 15 skill and 50% direct damage to 12 skill and 40% direct damage. 25% of this perk applies to other daggers
Militia Training from 5-10 damage to 4-12 damage. 25% of this skill applies to other one handed spears
Militia Practice from 15 skill to 12 skill. 25% applies to other One handed spears
Flesh Mortification from 5-15 to 4-12 damage. 25% applies to other whips
Scourging from 15 to 12 skill. 25% applies to other whips
Miner's Strikes from 5-10 damage to 4-12 damage. 25% applies to Two handed hammers
Ore Hunter from 15 to 12 skill. 25% applies to Two Handed Hammers
Stable Shoveler from 10-20 damage to 4-12 damage. Also applies to Wooden Pitchfork, Hoe, Scyth and Wooden Flail. 25% applies to other Polearms
Hay Bailing from 15 skill to 12 skill. Also applies to Wooden Pitchfork, Hoe, Scyth and Wooden Flail. 25% applies to other Polearms
Small Game from 10-20 to 4-12 damage. Also applies to Goblin Bows and Wonky Bows. 25% applies to other bows
Poacher's arm from 15 skill to 12 skill. Also applies to Goblin Bows and Wonky Bows. 25% applies to other bows
Dig Deep from 10-20 to 4-12 damage. 25% applies to two handed maces
Gravesman from 15 skill to 12. 25% applies to two handed maces
Timber! 10-20 damage to 4-12 damage. Applies to Saws. 25% applies to other Axes
Woodsman's Cuts from 15 skill to 12. Applies to Saws. 25% applies to other Axes
Lumberjacks can now spawn with a saw
Gatherer's Cuts from 15-25 damage to 4-12 damage. Applies to Goblin Notched Blade. 25% applies to One Handed Sword
Harvest Twist from 15 skill to 12 skill. Applies to Goblin Notched Blade. 25% applies to One Handed Sword
Heavy Rocks from 10-30 damage to 4-12 damage.
Slingers Spins from now correctly gives 12 Ranged skill

Beta 12.6
Merges in 1.3.0.24 update
Fixes White Wolf not properly terrifying its opponents
Daze, Horrify and Revolt are ranged
Glaive damage reduced from 55 to 45

12.7 Test 1
Warlock no longer has cultist events.
When warlock resurects people, they look undead.
On legendary combat difficulty, bandits get different skills depending on their weapon. Thugs and Rabble lose nimble, again lithe.
Vala recruitment changed, must be in the wilderness, and have combined mercenary levels above 30.
Adds a Drum weapon, minstrels and troubadors have a chance of spawning with one
Drums of war lowered to restore 5 fatigue to everyone on the field, requires a drum or lute equiped to use.
Balance increased to a maximum of 40 melee defense, ranged defense and armor damage reduction.
Inspiring presence no longer gauranteed to set everyone at confident morale, the chance it fail is equal to the resolve of each bro, with 1/10th of that chance to set them at wavering instead.
Mind over body increased to 75 resolve minimum, scales correctly for each point above.
Debilitate lowered to -25% damage, to make up for being three turns.
Perfect focus raised to 2.5x, to stave off some insane combos.
Close combat archer lowered to +25% damage, because +50% is crazy.
Battle Flow lowered to 10% of fatigue restored on kill (perk description was already wrong, it was 15% not 25%)
Onslaught lowered to 25% chance.
Smackdown lowered to 25% chance.
Rebound only works when above 90% fatigue.
Full force reworked to be: gain min and max damage equal to 10% of the combined fatigue modifier from your body, head, main hand and off hand.
Fixes Sleep Perk crashing if you had already selected it before the previous patch, now has a range of 2 like the alps.
Fixes piercing bolt not working.
Piercing Shot now takes 9 AP. If target is hit, back target will also be hit but with a 50% reduction in damage.
Piercing Bolt now takes 4 AP. Ife target is hit, back target will also be hit but with a 50% reduction in damage.
Field Triage will not heal more than 20 health, or use more than 10 medicine in a single action. Cost reduced to 4AP
Field Repairs will not repair more than 20 durability or use more than 4 tools in a single action.
Field treats cost lowered to 20 food.
Fixes log error when stollwurm tails move.
Fixes skinghouls going grey when swallowing whole .
Stollwurm twice as healthy and 25% more AP.
Redback spiders 20% more numerous.
Perk description updated for field triage and field repairs.
Fixes Camouflage Perk not correctly hidding player from enemy.
Fixes crash from when tracking green schrat kills.
Fixes a crash playing skin ghoul sound effects.
Fixes contracts not correctly calculating the square root effect for barter modifications.
Fixes runed glaives being invisible in the inventory.
Fixes missing images for named crossbows.
Fixes redback dagger not applying poison.
Militia skill residual bonus apply to glaives.
Staff block gains a residual bonus with sword staves.
Staff Mastery perk description updated to clarify that it helps regular staff skills.
Buckler bash fatigue cost increased by 5%
Buckler fixed to gain defense against 2 and 3 opponents at decreased rates.
Man mangler description updated to show fatigue.
Noble captain no longer complains about pay, because his daily wage is now 25.
Fixes Favored perk enemy champion spawning rates. Each kill should now increases the chances of champions spawning.
Favoured enemy perks no longer show up in groups of three. Most backgrounds have two or less:
*Barbarian loses mercenary
*Beast hunters gain unhold
*Caravan hands lose barbarian
*troubadour loses mercenary and caravans
*pickpocket loses caravans
*hunter loses ghouls, gains schrat
*Killers loses caravan
*Cannibals lose mercenary and noble
*Herbalists lose alps
*Nuns lose weidegangers
*Shieldmaidens lose bandits
*Taxidermists lose spider, gain unhold and alp
*Miners lose goblins
*monks lose skeleton
*Fishermen gain lindwurm
*Diwowned nobles gain nobles
*deserters gain bandit and nobles
*Peddler loses barbarians
*Pimp loses caravans
*Poacher loses ghoul, gains goblins
*Gravedigger gains ghoul and weideganger
*Graverobber gains Ghoul and skeleton
*Raider loses nobles
*shephard losts ghouls, spiders and lindwurms
*Thief loses caravans
*wildman and wildwoman lose unhold
\*Witchunter loses weideganger, skeleton and schrat

12.7 Test 2
Debug start option hidden to make room for the other start options
Start option added for "no magic". This means:
"No magic" Vala will never show up and runestone drops are 10x rarer. Vala commander does not have Warden.
"No magic" Seer only has non-magic attacks, losing magic missile, teleport and chain lightning
"No magic" Warlock only has summons, losing siphon, darkflight, insect swarm and miasma
Start option added for "gender equality", This means:
With this option off, there are still women, but in roles and numbers that reflect historical biases.
"gender equal" commanders have a 50% chance to be female or male.
*Adventurous noble is now Adventurous Noble Swordsman, gender equality gives 50% chance to be Adventurous noble swordswoman
*Adventruous Lady is now Adventurous Noble Archer, gender equality gives 50% chance to be male
\*Gender Equality setting also grants 50/50 gender chance for Noble commander, Ranger commander, Trader commander, Assassins, Barbarians, Bowyer, Poacher, Deserter, Cultist, Farmhand, Widow(er), Fletcher, milkmaid(man), hedgeknight, killer on the run, herbalist, militia, peddler, refugee and sellsword.
Events made gender neutral: Apprentice learns, archery stunt, cat on tree, hedge knight vs raider, hedgeknight vs hedgeknight, jousting tournay, kids and dead merchant, killer vs others, lawmen after criminal, sellsword gets better deal, sellsword vs raider, shooting context, corpses in forest, kid blacksmith, adopt a warhound, barbarian tells a story, wild dog sounds, forest lover, poacher vs thief, civilwar deserter, deserter in forest,
Another 10 female names added
Another 57 Knight names added
72 Lady titles added
Behemoth health from 500 to 800, defenses from -15 to 5
Vala gains Mind over Body and Perfect Focus
Berserker Rage stacks degrade at 2 per turn instead of 1. Hitting no longer grants 1 stack, being hit now grants 1 stack. Kills still grant 3 stacks
Perfect Focus restored to 2x fatigue
Paints can now be crafted from dyes
Mountain armor from 48 to 42 stamina, repair buffed to 10%
Mountain helm from 32 to 24 stamina repair buffed to 10%
Adds new FavoriteEnemyBandit 4 skull contract - Hunt down a bandit army (Contributions by syku333)
Extends tooltips for blacksmith, cannibal, donkey, herbalist, taxidermist and housemaid to make it clearer what they do. Will take time to expand this out.
Fixes melee defense rolling 3 higher than it should on trained backgrounds
Tier 1 resource contributions give a token amount
Donkeys can no longer be addicts, drunkards or greedy
Steadfast now reduces the fatigue impact of both being hit or being missed, by 90%
Parrying dagger now passively applies parry correctly, descriptions for the item and engarde updated to be accurate
Spelling error fixed in Chain Thresh
Fixes descriptions for mark target
Fixes error when skin ghouls swallow
Fixes mind over body tooltip

12.7 Test 3
Fixes missing heads for apprentice, noble and assassin from previous build
Fishwives renamed to fishmongers, can now be corrupted by a cannibal
Events made gender neutral: apprentice learns, swordmaster teaches, alp in a hole, dog in swamp, youngling alp, gambler vs other, minstrel outsmarts gambler, player plays dice, spooky forest, cripple pep talk, cripple vs injury, mason vs theif, kings gaurd 1 and 2.
Gender equal also effects butcher, fishmongers, ironmongers, gamblers, cripples, squires, king's guard lumberjacks, beast hunters, noble warriors, noble soldiers, noble slingers, thieves, millers and bakers
Noble slingers, soldiers and warriors in noble start have each been given buffed stats and no longer have fixed stars. They also cost a lot more in wages
Noble start has 3x starting crowns instead of 2x, to cover the increased wages
Gambling event raised from 25 crowns to 100
Fixes tooltip for matching set, now shows your current bonus
Adds "steady hands" trait for +5 ranged skill
Fixes peddlers and trader not providing very much barter
Fixes crash in previous test build when fighting any beast that drops rune stones

12.7 Test 4
Fixes error when hexen leader was shot or decapitated
Fixes cloaks blocking out the item they are on
Spider, Redback and Rune poison will block unhold regeneration, added as a loading screen tip
lets enemies use buckler bash.
Legendary bandit rabble are now each given a profession and a set of skills
Legendary thugs gain nimble again, to make it harder to kill them and scatter the rabble
bakers can start with a wooden stick
Knife skills effect the Shiv
Fixes female background characters issues (headless, etc...)
Fixes Test 2 save files not loading
Fixes not being able to enter towns on deserter scenario
Fixes steady hands trait icon
Fixes crash on skin ghoul eating bro and dieing.
Fixes Legend ghoul skin armor.
Fixes "Free Her!" choice of which event
Fixes rune drop loot tables

12.7 Test 5
Adds Greatsword mastery to default perk tree for when dynamic perk trees are disabled
Fixes Man Mangler not effecting Reach Advantage
Fixes a number of spelling errors in perk descriptions
Fixes a crash from piercing bolt
Fixes a crash from skin armor
Hexe Leader cloak correctly applies bonuses (thanks syku333)
Rebound correctly kicks in at 90% (thanks syku333)
Backgrounds no longer show the same values
Fixes error with staff spins
Legendary Bandit Rabble now each have a profession with skills and equipment to match their background. thugs regain nimble
Bakers often start with a wooden stick
Knife skills apply to shiv
Enemy AI now knows how to use buckler bash
Increases rune drop rate for demon alps to reflect their difficulty
Fixes not being able to enter a town on deserter origin.

12.7 Test 6
Fixed daemon alps crash
Fixes cascade skill icon
Fixes piercing bolt skill

Beta 12.7.1 Released on Nexus
*Merges in 1.3.0.25
*New legendary contract added for barbarians (thanks skyu).
*Bandit army spawns tweaked.
*Berserk rage stacks rebalanced.
*Nudist nerfed (correctly this time).
*Legendary contract timeout increased from one week to one month .
*Fixes crash when decapitating or shooting hexen coven leaders.
*Web skill gains a tooltip.
*Fixes ironmonger description.
*Tweaks to Bandit Army Legendary contract:
-Wont spawn in citadels anymore
-Requirement to spawn increased and payout decreased

- Bandit Rabble wont break game if they have buckler equipped
- Improved MindOverBody tooltip
- Corrected typos in legendary contracts descriptions
- Updated description for perks: Favoured Enemy - Barbarian, Favoured Enemy - Bandit
- Updated description to Rage perk and Rage tooltip in combat
- Updated Last Stand perk to give bonus melee and ranged defense all the time not just when attacked
- Fixed Danger Pay perk for Trader Commander
- Vala recruitment event changed - distance corrected, have to be in the north part of map and not far from settlements that are connected to roads.
  *Changed Bastard vs Assassin event - chance to trigger increased to 2.5x but cannot happen if party already have an assassin
  *Legend Party Start:
  -Replaced Warlock with Assassin
  -Assassin gets custom perk tree like Assassin Commander
  *Added extended Player is Rich event:
  -Can happen only when company has over 30k crowns and more then two backgrounds with custom perk trees (excluding Vala and character with trait.player).
  *Added Trader background (non commander version) possible to get in random trio/party starts
  *Unified perk trees for regular and commander Vala
  -Non-commander Vala gains Alert, Backstabber, Mind over Body, Perfect Focus and Field Triage
  -Vala cannot be male anymore even with Gender Equality on
  *Fixed Student perk not being given to Seer and Seer Commander
  *Added more possible titles to Seer background
  *Fixed white war wolf pet
  *Fixed Noble player character demanding more pay in event
  *Corrected various typos
  *Updated for Wildman causes Havoc event for case of Berserker and Trader present in company
  *Updated wages for Trader background
  *Added Trader recruitment event. Requirements are:
  -50k crowns ambition complete
  -At least 30k crowns in company possesion
  -On the road and daytime
  *Added Favored Enemy Swordmasters perk releted event to fight 1v1 duel with swordmaster/hedge_knight/bandit_leader
  *Added hatchet and longaxe to both woodcutter specialist perks
  *Offhand skills damage won't scale to mainhand damage range anymore

  12.7.1 - 13.0.0.1 Dynamic Spawns Test

*This is the first major feature of v13 - Testing dynamic spawnlists.
*This replaces every handcrafted vanilla spawnlist with a new system that uses a psuedo random generator to select units for enemy groups.
*What this means is that there is no longer an enemy party level cap. They will scale in strength and numbers infintely.
*This test build is compatible with exsting 12.7 saves.

https://drive.google.com/open?id=1_uEmwX8o-tlMDW5-Yp1kxdAqBbIvtLvo

12.7.1 - 13.0.0.1 Dynamic Spawns Test 2

\*Fixed locations not spawning.

https://drive.google.com/open?id=1_uEmwX8o-tlMDW5-Yp1kxdAqBbIvtLvo

12.7.1 - 13.0.0.1 Dynamic Spawns Test 3
*Updated to latest 12.7.1 release
*Beastmasters + unholds won't spawn early game.

https://drive.google.com/open?id=1Sn3rQND5XvXoHBdxZy9n35ZLM5ypIdGT

12.7.1 - 13.0.0.1 Dynamic Spawns Test 4
\*Fixed typo preventing a particular type of Bandit group to spawn

13.0.0.1 Test 1 Dynamic Spawns + New Enemies
*Legendary contracts now require more resources to spawn after each appears
*Added Events to possible tame Wolfs or even a White Direwolf
\*Added the four legend named weapons to the named melee weapons pool

- Bastard swords, Estocs, Glaives, and Swordstaffs all have named versions now
  \*Assassin Commander start reworked
- Max roster of 21 bros with all corresponding perks
- Everybody gets Backstabber perk in this start
  *Fixed orc weapons tooltip not informing about additional fatigue cost
  *Fixed Man Mangler's weapon shield damage
  *Fixed the orc weapon Skin Flayer not using extra fatigue per attack
  *Fixed various typos in descriptions/tooltips
  *Fixed Glaive Slash not properly using spear specialization
  *Fixed Greenwood Schrat's Shield self-repair feature
  *Removed roster upgrade perk from non-commander Seer background
  *Fixed Spear weapon group not giving Thrust Master perk
  *Updated Trader background description
  *Changed guaranteed trait for Assassin and Assassin Commander from Deathwish to Quick
  *Fixed Poacher start to properly use your starting bro's names
  *Fixed Hexe Legendary Contract spawning multiple times in same settlement
  *Fixed Gash, Grapple and Lunge skills tooltips
  *Fixed Slings related skills to get bonuses from Sling Mastery perk
  *Fixed Shield Bash perk missing 10 fatigue reduction to Knock Back skill and tooltip about damage
  *Fixed En Garde skill to have set damage values, uninfluenced by main hand stats
  *Fixed some inconsistencies with the Repair Tent on Beginner or Veteran economic difficulties
  *Fixed Adventurous Noble background to properly choose the appropriate name for female characters
  *Fixed a crash that could occur when a Vala is swallowed whole while chanting
  *Added a cooldown description for the Legendary Redback Helmet's Web skill
  *Fixed a bug where camouflage wasn't properly being removed at the end of battle
  *Fixed a bug where the perk Muscularity wasn´t applied properly to Donkey Kick, Hand to Hand, Knock Back, and Kick. this is a buff.
  *Fixed estoc orientation
  *Fixd poor weapon conditions on Warlock Zombie and Skeleton summons (weapons should not fall apart after one or two hits anymore)
  \*Removed Player strength minimums from Crisis. This means Solo and small party runs will start crises after normal periods of time.

\*Dynamic Spawn changes:
-Reduced overall ratio of archer units for human enemy factions
-Increased minium strength levels for spawning HedgeKnights, Swordmasters, Leaders and Master Archers (shouldn't show up earlier game anymore)
-Minium strength thresholds have an expiration date based on combat difficulty now (this allows solo runs and small party group runs to now experience late game enemies once the date threshold is met)
-Beginner = 120 days
-Normal = 90 days,
-Expert = 60 days,
-Legendary = 30 days

*Adds 4 new Female heads
*Adds 2 new Male heads
\*Adds 5 new Female hair styles

\*Adds 3 new Enemies
-Höllenhunds - Demon hounds found with the undead. Aggressive and fast. They will seek out the strongest playes. Beware their bite, it saps the strength from even the mightiest.
-Winselmutters - The dead mothers of fallen heroes who have never been able to find rest in death. Not only can their scream turn the most resolute warrior running, it has been known to inflict damage upon those she sets her sights on.
-Vampire Lords - You thought normal vampires were hard to kill? Stronger,tougher and now they come with giant two handed cleavers, and they just don't seem to want to die either!

https://drive.google.com/open?id=1EewK6n_eTIOibjsigK91Gbq7GEm83J_V

13.0.0.1 Test 2 Dynamic Spawns + New Enemies

- Legendary Ranger's Nightvision skill now applies to themself as well
- Fixed a crash that could occur when reapplying poison to a weapon that already has poison
- Fixes crash with loading orc camps.

  13.0.0.1 Test 3 Dynamic Spawns + New Enemies

- Fixes crash with skin flayer weapon.
- Redback poison now displays damage correctly in Legendary difficulty
- Repair tent calculations simplified, now adding bros is always beneficial
- Female player characters now have the right sound effects
- Bandits have once again learned how to disguise themselves as Direwolves
- Fixed warlock hood description to match tooltip
- Adds Necrosavant Lords to the Favored Enemy: Necrosavant perk
- Added minimum resource limits fir UndeadArmy spawns
- Reduced the Melee and Range defense of White dire wolves.
- Fixes crash with Undead Priests
- New Höllenhunds area effect. Any player within 1 Tile suffers 50% Reduction in iniative. Any player within 2 Tiles suffers 25% reduction in iniative.
- New Höllenhunds drop loot. Bones - used for crafting
- New Winselmutters drop loot - Winselmutter essence - used for crafting.
- New Winselmutter Craftable Trophy - Increased Initiative and Fatigue recovery.

  13.0.0.5 Armor Layer Test Build
  *ARMOR LAYERS!
  *Warning - This is the first public test build. It is still considered experimental and still WIP for balance issues and some stability issues.
  \*Requires a new campaign.
  6 Tiers of composable armor layers:
  -Chain
  -Plate
  -Tabard
  -Cloak
  -Attachment
  -Rune

* For the first phase of armor layers we are not adding any new mechanics to armor. It is still just durability and stamina. But now those values are vastly more customizable. As well as the bling bling of the armor set looks.

- Adds in x3 new Named Barbarian Armors.
  -Bronze armor
  -Plated fur
  -Skull and chain
- Adds x1 new named legendary armor
  -Named sellsword plate
- Adds a new craftable recipe for Lindwurm scale armor.
- Adds dozens of colour variants for tunics, sackcloths and leather jackets

- Dynamic Spwans:
  -Leader and high end units will be less likely to spawn in multiples earlier in the game.
  -Adjusted spawn thresholds for many of the mid and late tier enemies to help ease the early game.

- Nerfed WhiteDirewolf Armor/MDef/Fatigue ... They will still be very very offensive in nature, but once hits start landing they should be easier to kill now.
- Fixed Danger Pay tooltip, and typo in Bribe tooltip
- Fixed missing Student perk after Davkul Cultists origin conversion event
- Fixed Peasant Militia max roster size
- Fixed Vala's Warden not being immune to Charm
- Fixed Immunity to poison not providing protection versus Redback Spider Poison
- Fixed Redback Spider applying poison regardless of direct damage dealt
- Sprint effect now has a description and a matching icon
- Fixed missing icons for runed named great khopesh's
- Fixed Knock Back not working with Shield Bash perk; Muscularity should now apply properly
- Fixed Escort Barbarian Prisoner (Legendary) contract error when recruiting prisoner
- Fixed Perfect Focus affecting skills with 0 AP cost, corrected tooltip and description
- Nerfed Barter values gain from backgrounds alone
- Reduced the Helmet Perk tree group into Light(+Lookout) and Heavy(+SteelBrow) trees for dynamic trees system.
- Tweaked the guarenteed perk groups for HedgeKnights(+Mace, +Hammer, +Sturdy, +Indestructible), Swordmasters(-XBow, -Heavy, +Light, +Cleaver, +Throwing, +Dagger), Barbarian (+Fit, +Mace, +Cleaver), BeastHunter (+Calm, +Medium, -Heavy), Hunters (+Fit), ShieldMaidens(+Large, +Indestructible), Sellswords (+Fit), Witchhunters (+Calm)
- Attribute stars are no longer purely random. It is still RNG, but it is now weighted towards the skills/perks/attributes that background has rolled - so if the background has a proportionally higher MD than other attributes, it's more likely MD will have a star.

https://drive.google.com/open?id=1m-2I9x6pSo-kv-Z_50C0ZJ74mUCLL3VK

13.0.0.6 Armor Layer Test Build Patch 1

- Fix issue where layers could not be unassigned.
- Fix seer start not having the correct armor.
- Fix missing leather jacket images.

https://drive.google.com/open?id=1PDhZG8zWlnRbcqUcfkS_hRw6nT5NYsn1

13.0.0.7 Armor Layer Test Build Patch 2

- Fixed solo berserker origin from not starting.
- Fixed not being able to enter settlements with stables.
- Fixed not repairing all attached armor layers.
- Fixed not showing damage percentage for layers.
- Fixed footmen without armor.
- Updated more texts and names for gender equality.
- Fixed tatoo warning for female cultists.

  13.0.0.8 Armor Layer Test Build Patch 3

- Fixes the occaisional crash when entering towns.
- Fixes repairing of armor with attached layers.
- Fixes crash with ancient dead fights.
- Cloaks should now have a higher chance of showing up in towns with wool spinner locations.

  13.0.0.9 Armor Layer Test Build Patch 4

- Fix crash in barbarian prison contract.
- Females have warpaint and tatoo graphics now.
- Increased drop rate of armor (enemy armor is dropped already in layer format - you must manually equip and remove the layers)
- Fix helmets with zero sell price.
- Tabards should now have a higher chance of showing up in towns with wool spinner locations and armorsmiths.
- Fixes armor layer spawning for warlock spawned zombies and skeletons.
- Fixed a potential crash when playing AI female sounds.
- FIXED female sounds resetting on reload! (only applies to newly created females after this patch)

https://drive.google.com/open?id=1WMxpxCXbba7f00vqMXhM_IYmrVU7H47P

13.0.0.10 Balance Patch

- Rebalances Dynamic Stats - Reduces intensity of effect, reduces differences between backgrounds.
- Increases stash and ammo carrying capacity for all backgrounds
- Nerfs barter, now has a falloff. Fixes bug where barter was effecting delivery quests 10x too much
- Fixed black monolith battle not loading.
- Fixed Piercing bolt perk.
- Fixed lute being double grippable.
- Cleaned up all layered armor graphics (fixed alignments and art quality)
- Fixes worldmap icons being too large for banshee, hollenhound, vampie lord and werebear
- Fixes rune drop when fighting stollwurms
- Fixes error in swordmaster fav enemy event
- Fixes possible crash with alp teleports
- Fixed horses spawning with human heads

- New higher tier scaling enemies
- Veterans (upgrades to Raiders)
- Warlord (upgrades to Leaders ; guarenteed multiple famed items!)

* After (Easy 120, Normal 90, Hard 60, Legendary 30) days, Bandit Leaders, Bandit Warlords, Militia Captains, Noble Sergeants and Orc warlords will increase ALL of their stats every 15 days and Bandit Veterans will increase MS, RS, HP every 15 days.

- Vampire Lords now have bloodbath and slaughter perks.

- New Mid tier peasant enemies:
- Peasant Butcher - Applies bleed and deals extra damage to bleeding targets
- Peasant Blacksmith - deals estra damage to armor
- Peasant Farmhand - reach advantage
- Peasant Minstrel - drums of war and life
- Peasant Monk - high resolve, rallies the peasants
- Peasant Poacher - ranged unit with increased accuracy
  These can show up as civilians, bandits or militia

- Cultists:

* Flesh Mortification - damage increased by 5-10% of your resolve while using cat'o'nine tails. Half this effect applies to other whips
* Scourging - melee skill increased by 10% of your resolve while using cat'o'nine tails. Half this effect applies to other whips
* Dedication - New perk - melee and ranged defense increased by 10% of your resolve while wearing a cultist hood
* Penance - New perk - Increase your resolve by 10% of your missing health, while wearing cultist robes, sackcloth or leather wraps
* Evisceration - New perk - prepare your next attack to inflict a bleed that does 2 damage per round over five rounds.
* Lacerate - New perk - Gain a chance to inflict bleed, equal to your missing health as a percentage
  Cultist enemies gain ninetails, chains, flails and the cultist perks

-Peddlers

- barter skill now has falloff for buying and selling, equal to the square root of your barter skill.
- Fixed deliver item contract paying out 10 times too much from barter bonus

* Butchers and fishmongers:

- Also gains evisceration
- Exsanguination - New perk - prepare your next attack to inflict a bleed that does 5 damage per round over two rounds
- Slaughter - New Perk - Gain 20% damage increase against bleeding enemies.

* Herbalist / Vala:

- Camp gathering no longer grants happy powder and miracle drugs. When most backgrounds gather they just gain mysterious herbs, small medicine and roots and berries.
- When apothecaries or vala gather they can find Medicine, Poison, Antidote, Berserker Mushrooms and a new Apothecary Mushroom that is the inverse of berserker mushrooms
- The chance to find these rare items is increased by the combined level of all apothecaries and valas gathering.
- Gatherer - New perk - Your level is counted again when determining gather rates for rare items. When taken on non-apothecaries, they count as apothecaries for the drop rate.
- Potion Brewer - New perk - Allows potions to be discovered while gathering. If you have at least 10 levels of Apothecary, and a brewer, you can find lionheart, ironwill, recovery and cat potions while gathering.
- If you have over 60 levels of apothecaries, and over 20 levels of brewers, you have a chance of finding potions of knowledge and oblivion.
- The gather time required to find one of these items is 1-100 hours of camping, minus your combined total Apothecary levels.

* Assassin:
  Recruits now get camouflage

- Camouflage - Now has visual effects to show when its working
- Untouchable - New Perk - Gain 40 melee and ranged defense while camouflaged
- Assassinate - Damage doubled while camouflaged
- Gains: BagsAndBelts, Pathfinder, Bullseye, Holdout, Backstabber, Prepare to bleed, push the advantage, slaughter, underdog
- Loses: Student, Onslaught, Gifted, favoured enemy barbarian, battleheart, rebound, mind over body, battleflow

* Bakers, Butchers, Fishmongers, Housemaid and Servants

- Hunting now gives fresh meat and fresh fruit instead of strange meat.
- The rate of secondary rewards when hunting is now tied to the levels of all chef classes currently hunting.
- Meal Preperation - New Skill - Unlocks new secondary food rewards when hunting, including new items for porridge, pudding and pie. These will also appear in towns with wheat fields.
- Alcohol Brewing - New Skill - Unlocks new secondary alcohol rewards when hunting, beer, wine and mead.

* Minstrels:

- Drums of war - Reduced to 1 fatigue reduction per turn, but stacks.
- Drums of life - new perk - 1 healing per turn to all units, stacks
- Entice buffed to range 9
- Gained revolt
  Drums and lutes can now be found in markets. It is possible to find a named golden lute.

* Others

- Inspiring presence - Chance to set each ally at confident is now 1/3rd of your resolve. there is a 2% chance of backfire at 50 resolve, falling to 0% at 150 resolve.
- Bloodbath - Added as Tier 6 skill in cleaver tree
- PushTheAdvantage - New perk in the staff tree - When attacking a sleeping or stunned enemy, gain 20 melee and ranged skill, along with a +20% chance to hit the head.

Horses:
Horses no longer spawn with human heads.

- Charge - New Perk - Move up to four spaces to engage an enemy
- Pirouette - New Perk - disengage from an enemy and move up to three squares away.
- Longeing - New Perk - Gain portion of the horse's resolve in battle
- Liberty - New Perk - gain portion of rider's resolve
- Desensitization - New Perk - Gain portion of rider's mattack
- Bitting - New Perk - Gain portion of rider's mdef
- Piaffe - New Perk - gain a portion of horses reolve
- Collection - New Perk - gain portion of horse's fatigue
- Impulsion - New Perk - gain portion of horses initiative
- Lead change - New Perk - Movement costs 25% less fatigue
- Flying change - New Perk - gain AP
- Tempi change - New Perk - Increased Rdef
- Passage - New Perk - Better movement in rough terrain
- Parthian shot - New Perk - Increased Rattack 25%
- Leg control - New Perk - Increased rattack 25%
- Hippology - New Perk - Increased hitpoints 25%

  13.0.0.11 balance test 2

Fixes camping not showing progress
Fixes errors from hunter tent not finding fresh fruit, fresh meat, meal perk and brewer perk.
Fixes error from bandit rabble racial skill
Hand to hand now has a falloff above 50 damage to nerf orc punches. Also uses half as much fatigue. Brawler, fist mastery and muscularity bonuses apply after the scaling
Scaling enemies now appears later (200/150/100/50 days by difficulty), and scale slower (1 stat every 20 days)
Bribe nerfed. Scales more strongly based on each enemy's xp reward. A bandit thug now costs about 500 crowns instead of 225, and a bandit leader costs 2500 instead of 600
Danger pay nerfed. Scales more strongly based on the units daily rate. a unit that costs 10 per day will cost 100, a unit that costs 30 per day will cost 900.
Three headed flail hits for 50% of its damage, instead of 1/3rd
Syku's additions:
*Berserker start has a small chance of finding other berserkers for hire
*Assassin hires only get a worse mood if they aren't lowborn or outlaws, instead of all the time.
*Fixes overhead strike tooltip to correctly descript +5% chance
Forest Wrath's additions:
*Adds Halberd, Military Voulge, Pole Flail, Peasant flail, Voulge, named Halberd and Named Voulge. These are available from weapons smiths.
*Flail is now called a chain mace, two handed flail is now called a two handed chain mace, two handed wooden flail is now called a Two handed heavy flail
Cultist ninetails skill effects flails as well as whips.
Pitchfork skills effects voulges and halberds
Von Krolock's additions:
*Updates graphics on several of the new male and female heads.

13.0.0.12 balance test 3
Fixes crashes when facing rabble, peasent butcher or peasant minstrel
Fixes erros from missing graphics for pole flail, peasant flail, named volgue, named lute
Reinforced flail is now a named flail
Buffs named halberd slightly

13.0.0.13 balance test 4
Fixes AI crashes when evaluating new weapon skills
Fixes crash when entering some towns with weaponsmiths
blacksmith hammer durability buffed
Adds Huge quivers with 20 capacity, very expensive. Rarely found in fletchers, more common when there is an attached fletcher's hut.
Re-aligns some of the new heads
Removes scaling from Militia Captain, Noble Segeant, Bandit Leader and Orc Warlord.
Militia Voulge fixed to range 2
Cat'o'nine tails can now be used to flog friend or foe
Cultist start begins with two cat'o'nine tails
Fixed Bandit veterans and warlords havign no names
New Enemies:

- Noble Halberdiers - higher tier billmen, with the new Voulges and Halberds
- Noble Slingers - Higher tier arbelsters with slingstaves and sling perks
- Noble Fencers - Higher tier flanking units using estocs and fencing swords

  13.0.0.14 balance test 4
  Fixes error could not find 113 and 114
  Fixes errors in fencer and slinger
  Fixes crash when fighting peasant butcher
  Fixes named halberd not showing up in battle
  Fixes hedge knights not getting plate armor
  Camouflage now costs 8AP, the dark curse has also been eased
  attempts to fix "break free skill"
  reduces chance each recruit has a random class or favoured enemy
  Increases the number of recruits in towns by 25%
  Peddlers gain Danger Pay perk as intended
  Woodaxe skills correctly identify the woodaxe
  Fixed fletcher death message gender incompatibility
  Most worldmap and town tooltips updated to be gender neutral

  13.0.0.15 Legendary Difficulty Rework

Legendary difficulty enemy changes:

- Bandit Rabble - lost Lithe, gain dodge and backstabber. Keeps fearless. AI more aggressive
- Bandit Thugs - lost Nimble, gain dodge, relentless and underdog, keep backstabber and fearless. AI more aggressive
- Bandit Raider - lost Nimble, gain dodge, relentless, backstabber and underdog. Keep battleforged and fearless. AI more aggressive
- Bandit Poacher and Marksman - lost Nimble, gain Lone wolf, keep ballistics, close combat archer and crippling strikes and fearless
- Bandit Leader - lost Nimble and inspiring presence, Gain rally the troops, dodge, relentless, backstabber and underdog. Keeps composure, battleforged, inspiring presence and fearless. AI more aggressive
- Bandit Veteran - Lost nimble, gains lithe, dodge, relentless, backstabber and underdog. Keeps fullforce, steelbrow and fearless. AI more aggressive
- Bandit Warlord - Lost Nimble, gains lithe, rally the troops, full force, dodge, relentless, backstabber and underdog. Keeps composure and fearless. AI more aggressive
- Noble Footman - Lost nimble, gains shield bash, born with a board, push it, steelbrow, back to basics, feint and smashing shields. Keeps full force and fearless. AI more aggressive
- Noble Arbelester - Lost Nimble, back to basics, feint, lone wolf, close combat archer, ballistics. keeps crippling stricks and fearless. AI more aggressive
- Noble Billman - List nimble, gains executioner, steel brow, full force, feint and back to basics. Keeps berserk and fearless. AI more aggressive
- Noble Greatsword - Lost +50% HP, gains underdog, greatsword mastery, forceful swing, feint, back to basics. Keeps bloody harvest and full force. AI more aggressive
- Noble Sergeant - Gains rally the troops, composure feint, back to basics and full force. Keeps last stand, battle forged and fearless AI more aggressive
- Noble Standard bearer - Gains Push Forward and Hold the Line, AI updated to use these skills
- Hedge Knight - Loses +50% HP. Gains Steelbrow, underdog, last stand shield bash, born with a board, push it, back to basics, feint and smashing shields. Keeps bloody harvest and fearless
- Knight - Loses +100% HP. Gains forceful swing, bloody harvest, Steelbrow, underdog, last stand shield bash, born with a board, push it, back to basics, feint and smashing shields. Keeps composure and fearless
- Master archer - gains lone wolf and pathfinder. keeps ballistics, close combat archer, berserk and fearless
- Swordmaster - gains feint, pathfinder, head hunter, return favor, keeps battle forged, fearless and composure
- Militia - gains Militia practice, spear mastery, shield expert, spearwaller and thrust master. AI more aggressive
- Militia Captain - loses +100% HP and nimble. Gains composure, rotation, shield bash, born with a board, push it, steelbrow, back to basics, full force and smashing shields. AI more aggressive
- Militia Ranged - gains Small game, Poachers arm, pathfinder, lone wolf, crippling strikes and fearless
- Militia veterans - lose nimble. gain Militia practice, spear mastery, shield expert, spearwaller and thrust master, rotation, shield bash, born with a board, push it, back to basics, and smashing shield. AI more aggressive
- Caravan gaurd - gains shield bash, underdog, born with a board, push it, hold out, rotation, alert, crippling strikes and fearless
- Caravan hand - gains shield bash, underdog, pathfinder, alert, crippling strikes, fearless
- Bounty hunter - gains pathfinder, trophy hunter, big game hunter, head hunter, back to basics, push the advantage, net mastery, onslaught. Keeps battle forged, backstabber and fearless. AI more aggressive
- Bounty hunter ranged - gains pathfinder, trophy hunter, big game hunter, head hunter, back to basics, push the advantage, onslaught. keeps nimble, crippling strikes and fearless. AI more aggressive
- Mercenary - loses nimble, gains colossus, rebound, stalwart, clarity, footwork, underdog, steadfast, berserk. keeps steel brow and fearless. AI more aggressive
- Mercenary ranged - gains pathfinder, lone wolf, lookout and berserk. keeps ballistics, close combat archer and fearless. AI more aggressive
- Wildmen - gains unarmed mastery, kick and grapple. AI updated to use these skills.
- Lindwurm and Stollwurms - lose nimble, gain +50% health, +5 AP, pathfinder, composure and killing frenzy
- Necrosavant - gains bloodbath - AI made more agressive and brutal
- Schrat and greenwood schrat - AI knows how to shield bash, gets all the shield skills
- Gheist - gains footwork, rotation, anctipation, dodge, levitation and teleport
- Banshee - gains the same as gheist, plus nightmare touch
- Alp - gains dodge, overwhelm, return favor, fortidied mind. keeps levitation and anticipation
- Donkeys - gain muscularity and improved AI
- military donkeys - gain muscularity, steadfast and stalwart

Non-legendary difficulty changes

- Militia weapons changes to spears and glaives, chance for wooden shield.
- Militia and militia veterans gain Militia Training and shield bash
- Militia who fight on your side will have the same skills as the militia you fight against
- Donkeys will now flee, retreat and defend themselves
- Rations consumed in reserve reduced from x3 to x2
- New Perk - Peaceful. Become content in reserve, consume half rations in reserve, occassionally improve mood while in reserve
- Peaceful added to the Organised perk group, so most non-combat backgrounds get it in their tree
- Drums of life now heals 2 hp per turn, only applies to allies within 3 tiles
- Drums of war now restores 2 fatigue per turn, only applies to allies within 3 tiles
- Fixes missing drums of war black and white icon
- Nets and Reinforced Nets now use ammo rather than being destroyed, prices increased to match
- Net Mastery increases ammunition and range of nets
- New Enemy - Bandit Outrider - trial of first horse mounted enemy.
- Horses slightly less broken - still pretty broken.
- Adds cultscidon's armor naming - combined armor layers now show all the layers in the name
- Fixes crash when entering battles vs nobles
- Fixes "index 7 not found", "13 not found" and "14 not found"

  13.0.0.16 - summoning and pacifism

Ranger has new beast handling perks:

- Summon Hound
- Summon Wolf
- Summon Falcon
- Summon Bear
  New Enemy - Bear - Loads of hitpoints, bites like a wolf, claws like a skin ghoul, shows up along side packs of wolves. Drops bear skins (placeholder sounds)
  Inventors gain the new perk: Summon Catapult
  New Enemey - Catapult - Does 100-200 damage from 12 tiles away. Can barely move. No melee at all. Shows up very rarely in late game noble parties
  New Perk - Pacifist - Character only counts for half a character when calculating difficulty. Character will grow unhappy if deployed in more than half of your company's battles. Also Content in reserve. Added to Organised tree
  Peaceful perk now only sets food usage to 0.5 while in reserve, als makes the character content in reserve. Perk icon updated. moved into the calm tree
  Classes with the net perk group gain:
- New Perk - Net Casting - Increases the range of nets by 1
- New Perk - Net Repair - Increases the ammunition of nets by 1
  Cat bite buffed from 15-35 damange to 20-40 damage
  Fixes missing orientation errors for bandit warlord, veteran and outrider
  Fixes crash facing bandit warlord
  Fixes banshee enemy circle images being slightly too big
  Fixes caravan hand cripping error
  Fixes farmhand pitchfork error
  Fixes outrider errors for "bandit" "goblin" and "rooted"
  Fixes not found error for outriders
  Fixes donkey error for muscularity
  Fixes crash from militia using ancient spear
  Fixes missing image and incorrect skills on the pole flail
  Fixes error from militia glaive
  Fixes magic missile disapearing intermittently on seer

  13.0.0.17
  Fixes wolf not being summonable
  Fixes healertree error
  Fixes bandit outrider freezing on kill by adding a bandit horse
  Bandit outrider AI upgraded
  Fixes throwing nets going invisible in your inventory once being upgraded
  Fixes catapult socket error, flipping errors, sound error, and sprite status errors
  Fixes construct catapult max range error
  Catapult gets catapult sounds, immune to knockback, grab, stun, root, injuries, bleeding, poison and night.
  fixes magic missile being selected but not appearing selected
  Fixes bear not dying due to not being able to find its severed head

  13.0.0.18 - legendary scaling
  Legendary difficulty - player strength calc now counts gear and stash at a rate of 1 strength per 1000 worth. Cash counted at 1 strength per 750 crowns. This means things get harder if you're floating lots of cash.
  Added 28 new cloak colors
  Summoned bear's health, resolve, stamina and melee skill nerfed by 25%
  Cat gets nine lives
  Bears graphics updated to be less blurry and better to scale
  Fixed tame wolves not having correct stats
  Fixes bear spawning backwards when spawned by Ranger
  Fixes Polearm Mastery not being correctly applied to Peasant Farmhands
  Fixes Lithe not being correctly applied to Bandit Veterans
  Fixes Horse not spawning after killing Bandit Outrider
  Fixes Horse spawning backwards after killing Outrider
  Fixes Horse indices not found
  Fixes Horse Trait's error applying Movement and Fatigue costs
  Fixes Catapult not spawning due to init

  13.0.0.19 - legendary scaling v2

* Legendary difficulty:

- Cash, Stash and other items no longer effect scaling
- Mainhand, Offhand, Body and Head equipped items effect scaling, at a rate of 4000g value to 1 strength.
- level based scaling set to legend veteran level
- Location based scaling:
  ** Enemies now have additional scaling based on distance from civilisation
  ** Only kicks in further than 14 tiles from the nearest town
  ** Rate is a multiplier equal to (distance / 14)
  ** Beasts already had this kind of scaling, their rate is now distance / 7
- Greenskin Crises increases strength of orcs by 20% instead of 10%
- Undead Crises increases strength of undead by 20% instead of 10%
- Noble war increases strength of bandits and barbarians by 20% instead of 10%

* Non-legendary changes:
  *Berserker rage perk and tooltip updated
  *Fixed Coordinating volleys effect image error
  *Bears get 50 body and head armor
  *Fixed crash facing outriders
  \*Fixed horse movement error

  13.0.0.20 - Armor balance test
  Rebalanced all armor layer stats (thanks to wacken)
  Changed many enemy armors to reflect the new armor tiers
  Extended spawn restrictions on elite bandit troops so they appear later
  New Enemy - Ancient Gladiator - ranged skeleton unit, with a new ancient gladiator armor and helm
  New Origin - Risen Legion - 12 skeletons well equipped in restored armor, 66% chance to resurect on death, all towns hate you, can't hire from towns.
  Added restored legionaire armor and helm - Ancient Legionaires have 1% chance to wear each. Recipes added to restore legionaire armor.
  Added four frogmouth helms, including two named helms. Can spawn on knights, named variants on knight champions.
  Added heavy full plate, can spawn on knights
  Added named painted heavy full plate layer - 1% chance to spawn on knights. First named layer
  added dark tunic layers - zombies often wear them
  Fixed incorrect or missing enemy orientation icons showing for some recent enemies
  Fixed some enemies being named incorrectly
  Fixed issue misc with gather building

  13.0.0.21 We are Legion

* Warlock and Risen legion revived party members correctly look and act undead
* Undead now have permanent injuries with tooltips that describe their condition

- Skeletons have -50% HP, +90% damage reduction vs bows, +66% vs slings snd stakes, +50% against stabbing
- Zombies lose -3AP, but gain the Zombie Bite ability that infects on legendary difficulty

* Risen legion will mostly now each have backgrounds that align with their weapons, still a small chance at different backgrounds.
* Risen Legion is now disliked by human towns, gets along with other undead. Relations won't normalise
* Risen Legion has most camp activities unlocked and upgraded from the start, also starts with cool music
* Fixed legion and beggar world icons
* Fixed error from restored helm crafting recipe
* Fixes incorrectly labeled enemies

  13.0.0.22 - Armor Rebalance and Recruit Scaling (not save ccompatible)

Armor Layer Rebalance:

1. Vanilla enemies should roughly retain their armor ranges and loot value
2. Players should end up with roughly the same amount armor per price and fatigue as vanilla
3. There should be light, medium and heavy options in each layer
4. Layering a higher layer over a lower layer should give similar values to the higher layer's vanilla stats.

- Reputation based Recruit Scaling:
  \*Some backgrounds will come with higher levels if your moral reputation is very low or high.

* The scaling is based on your moral reputation and average level of your company
* Monks, Nuns, Flagellants, Witch hunters will be available for hire at Saintly reputation.
* Squires available at Chivalrous
* Sellswords and peddlers available at Neutral repuation
* Poachers, vagabonds, cultists and thieves available at Cruel
* Asassins, Killers and Raiders come at Dreaded reputation.
  Legendary difficulty: All recruits can now come with higher levels in the late game. Stacks with above bonuses.

- 50 New Layer Recolours:

* 24 Thick tunics
* 10 rusted armors
* 5 noble armors,
* 2 dark thick tunics
* 5 regular tunics
* 4 ancient cloth layers (drops from ancient dead)
* 5 restored ancient cloth (Legion begins with these)
  \*Several armor layers, beards and heads altered to fit in better

- Warlock gains bleed and whip skills, thrall zombies and skeletons get extra perks and abilities. On legendary zombies can infect and skeletons get executioner.
  Fixes skeletons having health reduction applied twice
  Fixes warlock zombie bite error
  Fixes zombies not dying
  Fixes knights not loading
  Fixes bears not dying
  Fixes undead settlement defender error
  Fixes gatherer building not spawning items correctly
  Removed Outriders from the spawn pool while working out their bugs
  Peasant classes appear earlier in peasant groups
  Skeleton Gladiators now spawn properly
  Legendary barbarians no longer have Nimble, instead getting Alert, Balance, Relentless, Onslaught and Overwhelm
  Legendary party strength scaling cares more about party size.

  13.0.0.23 Tasty treats
  New Perk - "Camp Cook" unlocks the creation of food items in the crafting tent.

* New item - "Cooking Spices" created from salt with roots and berries, used for crafting other foods.
* It is possible to create: dried fruit, cured venison, smoked ham, porridge, pudding, pie and cured rations
* Alcohol brewing perk now unlocks the crafting of beer and wine
* Graphics, text and stats updated for craftable foods
  Altered Chef, Healer and Repair trees so their perks come earlier.
  Fixes missing battle orientation icons for slinger, fencer and halberdier
  Fixes hunting tent error
  Fixes enemies in thick tunics not dying when shot by arrows
  Fixes rusty mail not found error
  Fixes spelling errors in some backgrounds
  Fixes bandit veterans not loading

  13.0.0.24 Stitches and Fixes
  Fixes backwards compatibility with saves prior to 13.0.0.22
  Fixes armor upgrades not granting durability
  Fixes crash when loading loading saves
  Fixes display and functional issues with patched mail
  Fixes robe not found error
  Fixes over-saturation and lightness in some cloaks
  Fixes invisible armor on bandits
  Fixes invisble noble mail
  Fixes the last of the undying thugs
  Cloaks split into Common, Heavy and Noble
  *Common cloaks available at markets, cheap, heavy, not much protection or resolve
  *Heavy cloaks available at armorsmiths. expensive, heavy, higher protection, standard resolve
  *Noble cloaks are rarely available at armorsmiths, or commonly if there is an attached dyer. Very expensive, lightweight, good resolve
  *Cloaks are now craftable if you have a Seamstress or Tailor in your party

  13.0.0.25 Dynamic spawn balance

**Dynamic Spawn Balance**
Elite monsters appear much less frequently and in lower numbers: Stollwurms, Rock Unholds. Redback spiders, Demon Alps, Greenwood schrats, Coven leaders
Noble sergeants, halberdiers, fencers, slingers and catapults appears later in the game
Bandit leaders, raiders, veterans, hedge knights, swordmasters and warlords appear later in the game and in smaller numbers
Barbarian marauders and champions appear slightly later and in lower numbers
High end skeletons, zombies, vampires, banshees and hounds appear later and in lower numbers
High end orcs and goblins appear later and in lower numbers

**Legendary combat balance**
*Rock unholds lose nimble, gain Full Force, Smackdown, Bloody Harvest and time based scaling
*Greenwood Schrats lose nimble but gain HP and scale over time
*All Schrats are spikey, they gain the Lacerate perk that gives a chance to inflict bleeding based on their missing HP
*Coven leaders lose nimble, -50 init, -75 ranged skill and -70 stamina. They gain levitation, keep schrat racials, inspiring presence and time based scaling.
*Orc Elites gain +50%hp. fearless, full force and time based scaling
*Vampire lords, redback spiders, skin ghouls, stollwurms and white direwolves all gain time based scaling
*Peasant Farmhands lose nimble, gain stalwart, steadfast, relentless and footwork
*Peasant Butchers lose nimble. Gains lacerate and slaughter
*Peasant Miners lost nimbe. Gains stalwart, indomitable, recovery and onslaught
*Peasant Minstrels lose nimble, gain dodge, anticipation and relentless
*Peasant Monks lose nimble, gain inspire, hold out, fortified mind and onslaught
*Peasant Poachers lose nimble, gains ballistics and crippling strikes
\*Peasant Woodsmen lose nimble, gain bloody harvest, forceful swing, footwork and recovery

**Fixes**
Fixes thick tunics wearers not dying when shot
Fixes stray invisble noble mail
Fixes Perks not being refunded correctly past level 11 for student, gifted and potion of oblivion (Salty)
Fixed mail patch applying too much durability (Mwah)
Optimists and pessemists are no longer irrational (Wuxiang)
Icon updated for fear/hate nobles (Wuxiang)
Fixed Commanders having excess loyal trait (Wuxiang)
Talent star distribution more likely to align with stats (Wuxiang)
Fixed bug in the talen star distribution that resulted in some characters not getting three stars
Coven leaders lose schrat racial ability and inspiring presence. Gains teleport and improved AI.
Rally the troops has a chance to remove charm. %chance is the averag resolve of the rallier and rallied.
Charm won't effect player characters

13.0.0.26

**Fixes**
Full sets of armor should no longer break from a single hit

Fixes tailors not crafting cloaks
Cloaks are more common in marketplaces
Fixes error with fleshless setting a brush on summoned skeletons
Fixes enemies not dying in battles with summoned catapults
Catapults are now an item that must be crafted, crafting is unlocked by taking the perk.
Fixes battle not loading vs fallen heroes
Fixes loading layers from previous versions with impossible armor values (mwah)
Uproot skill now doesn't target greenwood schrats by accident (Mwah)
Fixes peasant miner not getting proper mastery (Mwah)
Fixes Legend Butcher AI Agent not existing (Mwah)
(Should) fix greenskin contract settlement selection process error (Mwah)
Peasant miner correctly initializes values before use when armor layer system is off (Mwah)
(Should) fix Rally the Troops crash

**Enemy armor balance changes**
Padded Surcoat durability decreased to 55 and price increased to 150
Gambeson price increased to 250
Cuirass given correct fatigue
Bandit thugs no longer have padded surcoats, more likely to have thick tunics
Bandit raiders much more likely to have padded surcoats and patched mail, less likely to have gambesons simple mail shirts and short mail
Bandit leaders more likely to have simple mail shirts and leather scale, less likely to have hauberks and heavy lamellar
armored weidergangers less likely to have padded surcoat, reinforced mail and padded leather, more likely to have dark tunics, rusty mail and leather jackets
Fallen heros less likely to have sackcloths, moer likely to have surcoats, reinforced rotten mail, rotten plates and rotten scale
Militia no longer have surcoats or sackcloths, more likely to have thick tunics
Militia veterans no longer have gambesons, more likely to have rusty mail and padded leather
Militia captains more likely to have mail shirts and leather scale
Noble footmen more likely to have padded surcoats, mail shirts and leather lamellar
Fencers more likely to have padded surcoat, simple mail shirts and noble leather armor
Halberdiers more likely to have gambeson, Sleeveless hauberk, heavy leather lamellar
Hedgeknights have better armor, cost more, but may have more variable perks

13.0.0.27 Flinging Fixes
Armor layers take damage correctly (Mwah mah mia)
Fixes freeze when loading old saves with impossible armor values (wuxiang)
Cleans up redundant perks on commanders (wuxiang)
Bears now have bear sounds (Von Krolock)
Fixes an error with enemies not dying due to not finding their morale brush
Fixes 'prepare to graze' not applying
Fixes bleed and graze icons looking like poison
Fixes crash from rally the troops
Fixes fight not loading error when facing armored weidergangers
Fixes gladiator not loading
Lacerate can now apply stacks of graze
tweaks peasant armors

**Catapults:**
*No longer move by themselves
*Have fixed AI and fire correctly
*Have increased accuracy
*Fixes log errors finding status brushes

**Legion:**
*Added a recruitment event with the same rules as the cultist recruitment event
*No longer get the asks for food event
*Updated world icon to legionaire instead of gladiator
*Fixes fleshless injury errors

13.0.0.28 - Scaling Options
New Menu Options:
*Item scaling - split from legendary, controls if your equipped items contribute to difficulty.
*Location scaling - split from legendary, controls if enemies are stronger further from civilisation
*Camp Unlock - Allows bypassing the camp unlock process and ambition
*Recruit scaling - split from legendary. controls if recruits scale up as you advance
*Scenario select screen made alphabetical
*Start option tooltips updated

Undead:
*Skeletons XP gain rate increased from 10% to 33% normal rate
*Fixed Skeleton HP to be 50% as per tooltip, was at 60%
*Zombies XP rate increased from 10% to 25% normal rate
*Zombies gain +20% hitpoints
*Legion gains two new recruitment events, one near a mass grave and another near a buried castle.
*Legion will no longer get events about food variety, people getting fat, or fat getting fit, no complaining about walking, no injuries from walking and no sickness

Jugglers:
*Jugglers can start with staves, chains and two handed flails, in addition to their usual throwing weapons.
*Can also start with additional throwing weapons in their bag
*Gain skills for maces and staves, added to their skills for throwing and flails.
*Can spawn with noble tunics, leather jackets and a small chance for noble jackets
*Gain 5 melee skill
*Lose tenacious and trained, gain fit and calm

Other changes:
Healing tent heal rate halved
Hunting tent rate halved
Fixes error applying and removing armor upgrades for stollwurm, lindwurm and light padding (Salty)
Fixes error with bandit leaders trying to get named weapons (Wuxiang and Mwah)
Drums of War raised to +4 fatigue to everyone in 3 tiles
Drums of Life raised to +3 health to everyone in 3 tiles
Unarmed mastery removes the melee skill reduction on hand to hand fighting
Stollwurm gets muscularity
Inventor no longer has the catapult skill
Mail shirt fatigue shifted
Bandit raiders get slightly less armor
Item scaling adjusted so that 10,000 crowns is equal to 1 recruit
Added Orc named Axe (Salty) and Named Flail (Karl)

13.0.0.29 bugfixes

Militia can now get aprons as previously intended (Mwah)
Bribe skill should properly round down to avoid weird gold fractions (Mwah)
Fixes nets not being able to reach 4 ammo even with both net perks (Mwah)
Fixes nets dropping on the ground immediately after use, regardless of the ammo (Mwah)
Fixes nets not getting 4 range hen having mastery (Mwah)
Fixes "Throw Net" skill working off of throwing master and not net masteries (Mwah)
Fixes too much about nets but they should work properly now (Mwah)
Fixes Legion recruits not getting the right skills (Wuxiang)
White wolf helm and mantle fear reduced, cost of the helm increased to two pelts.
Fixes catapults not dying properly (Mwah)
Fixes origin mass grave event currentTile error (Mwah)
Should fix noble slingers not shooting their rocks (Mwah)
Fixes hollenhounds teleporting before taking the second part of damage from split_man (Mwah)
Fixes recruit scaling only happening on legendary and not when config is checked (Mwah)
Changes to how recruit scaling is handled (Mwah)
Fixes Alcohol Brewing perk screwing up when taken (Mwah)
Pacifist actually lowers bro level in calculations (Mwah)

13.0.0.29a Trading
Fixes errors in previous build (Mwah mah mia!) (Also caused by him)

Trader scenario changes:
*No longer a Trader player character, instead has 1 peddler and 1 caravan hand who regains vanilla talent stars and scimitar.
*All non combat backgrounds they hire are granted the Pacifist perk so they are content in reserve and contribute less to scaling
*Combat backgrounds are not given pacifist, but charge twice as much to defend you.
*Peddlers and Donkeys cost 10% less to hire.
\*They begin with twice the money of other scenarios

New Contract - Coin Delivery (experimental). Deliver a large amount of crowns and gain half the ammount on completion.
Pacifists now dislike being in more than 1/3 fights.
Fixes pacifist scaling not applying correctly
Base Cost of hiring peddler increased from 60 to 600, their daily wage also doubles. They gain Crossbow skills instead of Slings
Donkeys gain a number of perks, Bags and Belts, Alert, Relentless, Peaceful, Pacifist and Blend In. Skills reordered to allow full peaceful builds or full combat builds.
Hedgeknights regain indestructible, martyr and trained, also swap hammer for flail.
Hedgeknights, Squires, Assassins, barbarians, bastards, adventurous nobles, and wildlings have their hiring costs increased due to having great stats due to dynamic perks. full balance to come, these were just big outliers
Stables no longer generate

13.0.0.29c Hound masters
Fixes error from the coin delivery contract
Fixes background costs and perks not being applied in the trader start
Hound masters:
*New Perk - Dog Breeder - Unlocks the ability to breed dogs in the crafting tent. Requires 2 dogs and 2 fresh meat and some gold to make 3 dogs.
*New Perk - Dog Whisperer - Any dog you unleash gains Colossus, Fortified Mind and Underdog
Big game hunter uses your max health instead of your current health, still uses enemy's current health.
Fixes durability on white wolf pelt upgrade

13.0.0.30 Named Armor Layors
Adds Named variants of various armor layers (cloth, chain, plate, tabard, and cloaks) (This is still WIP - more named variants are in the works)
Should fix Legendary armors not getting Rune slots (Mwah)
Changes how we handle resolve checks on character deaths [Same as before but now can have extra modifiers] (Mwah)
Should fix the catapult skill showing up without actually having a catapult available (Mwah)
Fixes named pole/ranged-flails not having 2 range attacks like intended (Mwah)
Updates scenario menu texts to not have weird spaces and missing periods (Mwah)
Famed voulge gets min/max (1/2 tile) range indicator, like other reach weapons (Mwah)
Origin Buried Castle Event fix (Mwah)
Fixes warhound_item error (Mwah)
Fixes bear not getting berserk perk and screwing it up [Not the ranger bear] (Mwah)
Fixes bear sometimes having null item drop (Mwah)
Should fix reinforced throwing net not re-ammoing (Mwah)
Makes sure sisterood always has ladies even when gender equalty is set on (Mwah)
Risen legion now stays permanently hostile to noble houses and friendly to undead (Mwah)
Small change to background handling of normalization of relations (Mwah)
Fixes perks not applying as follows: (Mwah)
Alp : Push the Advantage
Peasant Woodsman & Miners : Recover
Swordmaster : Composure (Legendary only)
Noble Greatsword : Forceful Swing
Fixes catapult not dying properly due to dropping wrong item (Mwah)
Updates net mastery perk description (Mwah)
Fixes miniboss hedge knights when they spawn with legend armor (Mwah)
Fixes Peasant Minstrel not spawning with golden lute because of crash (Mwah is crying he lost his)
Fixes undead army action screwing up (Mwah)
Named warbrand now has great slash just like normal warbrand (Mwah)
Fixes error with some undead armies not setting out to raid attached locations, because they couldn't find where they were coming from
Big game hunter goes back to using current health.
Resizes frogmouth helms to not be so oversized.
Fixes apothecary levels check for camp gathering.
Adds a new Crusader themed tabard (from Balzaphon).
Workshop building now [shouldn't] throw errors when stuff is null (Mwah)
Fixes lacerate not being given (Mwah)

https://drive.google.com/open?id=1m64jzGnlDHpROKUe_XqoWTL1c8N_WcZl

13.0.0.30b
Fix compatiblity issue with v29 (you can now load v29 saves into 30)
fixes catapult skill that is causing crashes (Mwah)

13.0.0.31
Fixes recover skill being disabled when activating but not using another skill.
Adds a new option that counts deaths by bleeding as kills for the person who dealt the cut.
New perk - Dog Handling - spend a random food item to make an enemy dog flee. Given to houndmasters
New Perk - Heightened Reflexes - gain half your ranged defense as melee defense. Added to crossbow tree
New Perk - Wind Reader - gain half your ranged defense as ranged skill. Added to bow tree
Field Treats now uses a random food item, rather than 20 meds.
Hedge Knights and swordmasters now appear later in bandit parties
Updates two of the new male heads to look better (Von Krolock)
Fixes named gambeson, heavy lamellar and scale coat (Spuds)
Legendary beasts, necrosavants, barbarian champions and master archers spawn much later
Higher level goblins, barbarians and bandits spawn slightly later
20 new tips of the day added to explain background abilities
Fixes hexe leader cloak blueprint.
Fixes Catapult Skill (Mwah).
Fixes Lacerate perk not working with prepare graze and prepare bleed.
Sisterhood start now has all females.
Named and runed halo glows added to the paperdoll and inventory armor sets.
Fixes error in bad curse event.
Fixes salavage camp using more tools as people are added.

Net Balancing:
Nets cost 150 again, take 75 ammunition to repair
Reinforced nets cost 400 again, cost 150 ammunition to repair
Net ammunition is no longer increased by perks
Net Repair perk now unlocks an expensive net crafting recipe

Smackdown is now an active instead of a passive. You prepare your next attack to push back. Does nothing if the attack misses or does too little damage. No random element and no imapct from health or fatigue
Fixes second wind to correctly halve your fatigue when used. Only triggers once per battle
Matching set allows up to 400 combined armor, but uses current armor.
Summon Bear perk now adds a pet bear to your stash when taken
Puncture no longer has a -15 chance to hit modifier. The modifer is now equal to their remaining fatigue %. Fresh targets are much harder to dagger down.

Fixes fights freezing when fighting bandit leaders, bandit warlords, knights, militia captains and swordmasters, due to their fancy cloaks not loading
Fixes layer alignment issues on nun's robes and leather jackets in the inventory
Fixes cloaks and food being craftable without materials
Huge quivers don't show up unless their is a fletchers hut attached location
Huge quivers can now be crafted using a rock unhold hide, if you have a fletcher in your party
Pies, Pudding, Porridge and Rations can now be equipped and eaten in battle to restore health and fatigue.

13.0.0.32
**Camouflage:**
*Fixes Camouflage going permanent under some circumstances
*Camoflage now makes your character invisible instead of darkened
*Fixes Camouflage making characters completely shadowed
*Fixes Camouflage not effecting weapons, accessories, upgrades and surcoats
*Updates Camouflage tooltip to reflect the three turn limit
*Untouchable perk now extends your camouflage by one turn

**Nets:**

- Nets no longer have ammunition
- Throwing a net has a chance to miss based on ranged attack
- If you miss, you'll get your net back at the end of the fight
- If you hit, you have a 50% chance of getting back a broken net
- If you have the net repair perk, you can repair the net in the crafting tent with a broken net and a cloth roll
- The repair perk still also lets you craft a brand new net for two cloth rolls

**Healers**

- Med packages perk now gives 30 medicine storage instead of 10
- Med Ingredients perk no gives 10 medicine storage instead of 20, it now unlocks two recipes
- Bandage recipe - one cloth roll and one roots and berries, for eight bandages
- Small medicine recipe - one bandage and one roots and berries, for 20 medicine

**Fixes**
Fixes puncture hit chance. Hitchance will increase now as target gets fatigued. A 100% fatigued enemy will have 0 penality. 0% Fatigued enemy will have 100% penaly. Puncture hitchance penality is now reduced by 50% with Dagger mastery. (wuxiang)
Fixes Sisterhood starting with men (wuxiang)
Fixes white wolf not getting Battle Flow on legendary
Fixes crash from some named items not having an owner to be named after
Fixes second wind crash (wuxiang)
Fixes crash with Unhold fling skill.(wuxiang)
Fixes crash with Unhold sweep skill.(wuxiang)
Fixes errors with reload save from sisterhood scenario.(wuxiang)
Resolves crash on leaving camp after healing an injury without an icon
Catapults no longer spawn, inventor can no longer build catapults and inventors no longer have crazy damage.
Fixes lacerate perk (Mwah MrBrewed)
Fixes named armor sometimes screwing up fights (Mwah)
Fixes second wind perk (Mwah)
Should fix Bear agent (Mwah)
Should fix restored ancient helm crafting recipe (Mwah)
Fixes the one single plate armor that doesn't set its armor type (Mwah)
Freedom of movement correctly reduces damage instead of increasing it (salty)
great slash tooltip updated (salty)
Runes are no longer destroyed when you scrap a runed item (salty)

Fixes crash with Unhold fling skill.(wuxiang)
Fixes crash with Unhold sweep skill.(wuxiang)
Fixes errors with reload save from sisterhood scenario.(wuxiang)
Fixes puncture hit chance. Hitchance will increase now as target gets fatigued. A 100% fatigued enemy will have 0 penality. 0% Fatigued enemy will have 100% penaly. Puncture hitchance penality is now reduced by 50% with Dagger mastery. (wuxiang)
Fixes Sisterhood starting with men (wuxiang)
Fixes white wolf not getting Battle Flow on legendary
Fixes crash from some named items not having an owner to be named after
Fixes second wind crash (wuxiang)

13.0.0.33 Blueprints and Booze
**Blueprints:**
Adds a new campaign option to reveal all crafting recipies.
Adds UI filters for taxidermist and camp crafting recipe list.

**Alcohol**
Mead, Wine and Beer are now all drinkable in battle

- Mead Warmth - gives +3% resolve and attacks, -6% defenses -12% initiative for 9 turns. 10% chance of hangover
- Wine Tipsy - gives +6% resolve and attacks, -12% defenses and -24% initiative for 6 turns. 20% chance of hangover
- Beer Buzz - gives +9% resolve and attacks, -18% defenses and -36% initiative for 3 turns. 30% chance of hangover
  Drinking gets progressively worse
  *One drink applies one of these effects.
  *Two drinks and im drunk.
  *Three drunks and I'm sick
  *Fouor drinkies concussesed
  *How many have i had now? Five? My insides hurt.
  *More drink, me not count good now.

**Fixes**
Update redback dagger puncture to work with new puncture mechanics.
Should fix bleed effect properly killing things and giving kill credit now (Rule & Mwah)
Fixes ranged lash skill (Mwah)
Fixes large mountains fort causing errors on game creation (Mwah)
Fixes greenskin contract stuff (Mwah)
Fixes small medicine blueprint not initializing (Mwah)
Rally can remove Sleeping effect now.

**Nets**
Net casting now doubles the chance of nets hitting
Reinforced nets always give back a broken net

- one cloth roll crafts into two nets
- two broken nets craft into one net
  New perk icons for escape artist, net casting and net repair

Wind Reader Now only turns a third of your ranged defense into ranged skill. Minimum dropped to 3 from 5
Heightened Reflexes now turns half your Ranged Defense into Initiative instead of Melee Defense. Minimum dropped to 3 from 5
Close combat archer now uses your ranged defense as your percentage damage boost on ranged attacks when enemies are within two tiles
Medical Ingredients Perk allows you to craft a bandage out of a linen tunic and roots and berries

13.0.0.34 Nom Noms

**Food**
Stack sizes for all foods have been rebalanced, basic foods provide less, cooked foods provide more
All foods can be added to bags and eaten in combat:

- Provides the remaining stack size as health, over ten turns,
- Costs the remaining stack size in fatigue, over ten turns
- Will make you satiated for the rest of the combat
- If you eat again when satiated, you become stuffed. This gives you 1 health per turn at a cost of 4 fatigue per turn
- If you eat again when stuffed, you gain the sickness injury
- If you eat again when sick and stuffed, you gain the fat trait
- Items added to your bags won't be eaten by the company, so you can now control what gets eaten
- Puddings provide a large bonus againt morale checks, and a small happiness bonus
- Pies and provide a small bonus against morale checks, a small happiness bonus and a fatigue bonus
- Beer and Mead switch strengths, with beer being weak effect for a long time and mead being a strong effect for a short time.

**Noble start:**
Warrior can get padded surcoat or thick tunic instead of a tunic, and an aketon cap and infanty axe.
Slinger is now Arbelester, starts with light crossbow, hunters hat, higher ranged and melee abilities than a hunter, but lower health, fatigue and initiative
Soldier is now a Footman, starts with a wooden shield, thick tunic, aketon cap and a chance for a leather jacket
All of them start with a tabard

**Named armor balance**
Most armor durability has been reduced by about 20%, for top roll named items the reductions are:
Attachment 80 > 40
Chain 140 > 110
Cloak 30 > 15
Cloth 110 > 70
Plate 240 > 170
Tabard 5 > 5
Total 605 > 410
This will be felt across all armors and all human enemies.
Prices significantly increased for high tier attachments, chain and cloaks
Hexe leader cloak resolve increase reduced from 25% to 10%, gained the same stats as a noble cloak
Redback cloak damage reduction reduced from 50% to 25%, gained the same stats as a noble cloak

**Fixes**
Peasant Blacksmiths and Poachers get specialist masteries properly now (Mwah)
Peasant Witchhunter gets shortsword properly now (Mwah)
Sickle damage & Skill perks now correctly locate "shortsword" and not "short sword" (Mwah)
Bleeding fix again but for the rune (Mwah)
Orc Behemoth and Elites now get second wind properly (Mwah)
Orc Warlords Champions will now arm themselves with their named 2h Axes & Flails (Salty)
The "Freeing Orc Prisoners" contract can now correctly award named orc named items. Addded the named 2h weapons here aswell. (Salty)
Fixed the Hexes Charm skill to not work on Player Characters or those with the Loyal trait. (Salty)
Fixes nacho swallowing crashes.
Fixes correct brush for hexe and demon banshee trophies.
Change white wolf pelt back to attachement layer.
Improve GUI scroll speeds.
Fixes the stash sort for armor layors.

13.0.0.34a
Halved cooldown on legion recruits
Hexe leader cloak buffed to +15% resolve
Fixed crashes from wind reader

13.0.0.34b
Fixed crash when actor dies from other effects.
Fixed crash when bleeding is applied to taste the pain perk.
Rework on Eat Rations Action:
Progression: satiatied -> Stuffed -> OverAte (become sick) -> Become McFatty (gain fat trait)
Heal and Fatigue reduction for 10 turns. Each turn rate equals total rations amount / 10.
Each progression adds that amounts rations to the total amount and resets the turn clock to 10 turns.
Once in Stuffed state, Rate effect is doubled.
Fixed incorrect plate_cuirass durability.
Fixes reload crossbow bolt errors.
Fixes bad blueprint causing crafting screens to not work.
Fixes Runed player banners.

**New KeyBinding: Toggle Reserve Status**
While in character screen, press "S" to toggle reserve status
PSA: the "A" and "D" keys on the character screen cycle through the bros.

https://drive.google.com/open?id=19eUTQMARiH3mRLl5e97g6NPAWPacFjvm

13.0.0 RC 2
\*Fixed save/reload exploit to make contracts easier.
You can no longer sleep Geist, Winselmutters, or Hollenhunds with the Sleep skill. Ghosts never sleep (Mwah)
Updates armor pen values for legend staffs and peasant tier weapons.
Adds armor layer version of heraldic armor.
Disabled catapult blueprint.
Fixes invisible runed versions of orc shields and weapons.
Fixes values on named gambeson.
Catch and print errors with invalid blueprint.
Fixes crash when apply poision effects a second time.

<<<<<<< HEAD

13.0.0. RC 3

Nets now drop at your feet if they miss, so you can pick them up and throw again
Daze no longer autohits. Now rolls your ranged attack against an enemy's resolve. Chance doubled if you have the Taunt perk. Does not work if target is immune to stun
Daze and net can both reach 100% chance to hit if you have enough skill, instead of the usual 95% limit.
Minstrels gain ranged defense, skill and resolve at the cost of their melee skill, defense and hitpoints
Troubadours gain the same, with less hp and melee defense, and more initaitve and fatigue
Values corrected for leather scale, light scale, scale and lamelar harness
Nicer terrain for the new tactical battles

**Armor balance**
*Tightened tollerances on armor variance from the normalised fatigue to durability ratio. There are still outliers, just not as extreme
*Strong cloth layers have more fatigue
*Midrange plate armors have their fatigue costs lowered
*Top range plate armors have more durability
*Top tier barbarian armors are much stronger
*Top tier zombie armors are stronger
*Named items can not achieve such extreme durability to weight ratios
*Cloaks weigh more
\*Scale armors re-ordered so that metal scales are more effective than leather scales
Barbarian champions have a chain and dark tunic layer to bring their total armor closer to vanilla

13.2.0
Fixes Rally Perk not rallying the troops
Fixes runed verisons of ancient tower shields not showing.
Fixes crashed taxidermist/crafting tent.
Fixes Named cloak durability being too low.
Fixes crash when nacho swallows bro who has caused a bleed on someone (and bleed kills option is enabled).
Fixes Barbarian thralls not spawning
Improves graphics for several towershields, so they are darker and grittier.
Improves graphics for a few armors with layered armors off
Fixed up some stray pixels on shivs
Scale coat fatigue reduced from 25 to 22
named leather jacket fatigue range from 3-5 to 2-4
Mail shirt fatigue from -6 to -7

**Legion:**

- Legion scenario overview and intro text updated
- During the undead crisis you can no longer recruit a crusader, but when you find an old man, he turns out to be a skeleton warlock
- Legion can now recruit outside the Black Monolith, or attack it to gain the emporers countenance
- Frequency of recruitment on the road decreased, but frequency at buried castles and mass graves increased
- Skeletons no longer take temporary flesh wounds in combat
- Prevents some fights vs undead that can cause a crash
- Recruits from events will now be skeletons, this includes deserter, wildling, cannibal, vala, apprentice, melon thief, pimp, laborers, cultist, vagabond, kings guard, ranger, noble and burned witch.
- Fixes starting skeletons not resurrecting after battles
- Spear specialisation effect Ancient Spears as well as Militia spears

  13.2.1 **Punching Vampires**

<<<<<<< HEAD
**Necrosavant Hunter**
Necrosavant lords have 25% chance to be Ladies, when this happens they gain terrifying visage.
New Weapon - Wooden stake, very cheap, 5 durability, does 10-15 damage, but against necrosavants it does 90-100 damage. Counts as a dagger
Dagger mastery reduces the fatigue and action points of using a wooden stake
Goblin impaler crossbow's "Shoot Stake" ability also does bonus damage against necrosavants.
Witch Hunters now spawn with a wooden stake instead of a dagger, the lose polearm mastery and gain dagger mastery.
Wooden Stakes can be found in towns with a trapper or lumber camp.

**Unarmed**
New Perk - Choke - Like a cross between hand to hand and puncture. Available when unarmed, deals damaged based on hp and init. hit chance based on targets fatigue. Gains to hit bonuses against disabled targets. Added to Unarmed tree
Grapple buffed to applying -20 fatigue reduction and -50% max fatigue for 3 turns. Can only be used while unarmed
Fixed kick gaining a to hit bonus from shield mastery instead of unarmed mastery

**Fixes**
Bandit poachers spawn less frequently and in lower numbers
Puncture now gains +10% chance to hit if the target is dazed or parried, +25% if stunned or netted and +50% if grappled or sleeping. These stack with themselves and dagger mastery.
Fixes crash when a bleeding nachzerer dies while having swallowed the person who caused the bleed, and bleed kills tracking option is turned on
Should fix another crash when a person affected by a vala chant gets eaten by a nacho
Log shows more detail around rotations to help us diagnose rotation crashes
Fixes white wolf not attacking
Fixes crash from a named cloth not having an owner
Heightened reflexes correctly applies 50% instead of 30%
Cooking spices can now be bought in market places
Legion recruitment uses correct picture and text fixed
Tooltip fixed on nudist perk
Peasant flail ingame image fixed
Skeleton Gladiators no longer flee battle
Summoned Zombies no longer get 3AP
Blonde berserker beard is closer in colour to other beards
Reduces hunting speed in camp
Sling staves use staff bash, and color updated for bonus to hit per tile.
Infantry axe can be found in towns with a fortified outpost or lumber camp

13.2.2 Stealthy trades

**Barter rework trial:**
Barter falloff removed, it was giving incorrect and confusing values
What you see on the tooltip is now exactly what you get.
All barter values significantly reduced
Peddlers hiring costs significantly increased.
Peddler stats significantly reduced.

**Camouflage**
Camouflage extended by 1 turn to match tooltip, fatigue cost increased to 40.
Enemies are 50% less likely to target you with ranged attacks while camouflaged.
Untouchable extends camouflage by 2 turns
Blend in buffed to make enemies 66% less likely to attack you.

**Rune nerf**
All runes roll values reduced by 25%-33% typically dropping the max roll from 12 to 9
New weapon rune added - Unbreaking. restores 2-9 durability on kill. Only available from killing Demon Alps
Demon alps are guaranteed to drop an unbreaking rune, even with magic turned off.

**Changes**
Greenwood Schrat guaranteed to drop ancient greenwood
Greenwood shield buffed to 72 based durability, it is now a named item with randomised stats
Redback spider bites buffed by 10 damage
Legendary beasts spawn much later and in lower numbers
Noble gains Mind Over Body
Noble starting units all have tabards and shields painted to match the town you're fleeing
Berserker and Assassin gain Choke
Ranger gains Heightened Reflexes and Wind Reader
Recruited rangers gain animal summoning
Warbear stats buffed: 2x health, +40 melee skill and melee defense, +40 resolve, +100 stamina
White wolf event restricted to ranger, still possible to recruit with others through the quest
Lithe fatigue limit increased to 40
Hunting speed buffed by 50%
Named cloaks are less common on enemies, with more heavy and noble cloaks instead.
Sling staves gain the lower bonus from staff spins
Grapple now requires the offhand free instead of the mainhand

**Fixes**
Puncture hopefully fixed
Fix for another aspect of the nacho bleeding bug
More logging to help us diagnose the rotation bug
fixes weird durability values on rich cloaks
Fix for demon hound aura bug
Fixes missing inventory images for runed towershields
Towershields can now spawn in all 37 banner variants
Tabards are craftable if you have a tailor or seamstress
Cloaks now require dye to craft in addtion to cloth
Fixed gambesons appearing as padded surcoats, more gambeson variants show up more regularly.
Fixes error when the legion strips the flesh off new recruits

13.2.3 - Greedy Quartermaster

**Peddler rework:**
New Perk - Greed - gain 7.5% barter bonus, but halve the barter bonus from all other sources in your company. Added to Barter group
New Perk - Paymaster - reduce the upkeep of every mercenary in your company by your barter bonus. Added to Barter group
Barter perk tree rearranged, Danger Pay moved to t6 to make way for greed.
Peddler daily cost reduced from 50 to 25
Peddler stats: hp and rskill raised 5 points on average, defenses raised ten points
Peddlers can spawn with a light crossbow

**Changes**
New Perk - Quartermaster - reduce the food usage of every mercenary in your company by 1. Only once per company. Added to Chef group
Power rune now rolls two independent values, total damage and max damage
Lithe now uses the same falloff as Nimble and will not stack with Battleforged
Cultists stats: greater variability for all stats, -5 min and +5 max to all stats. To reflect varied histories.
Chain buffed: durability 32 to 48, fatigue -6 to -12 damage 5-30 to 15-45. To makes its interesting playstyle more useful.
Peasant farmhands can get thicker leather jackets
XP increased for bandit veterans, bandit lords, orc elites, orc warlords, knights and swordmasters
On legendary combat difficulty, zombie bite will resurrect felled enemies like a warlock scythe
Legion can now recruit high tier combat backgrounds once per week at the black monolith
Reinforced nets have a 50% chance to be returned unbroken
Drums of war is now War Chant
Drums of life is now Song of Life

**Fixes**
Fixes tabard blueprint error causing some items to become uncraftable
Fixes food not healing
Updates many perk tooltips to show the perk group.
Fixes ambition errors by disabling armor upgrade ambition if legends armor enabled, until we can fix it.
Choke and Grapple can both be used with either hand free
Fixed non-updated text on certain perks. Should now reflect current effect (Salty)
Fixed Nudist to 40% HP damage, had read the math wrong before & set it to 50% (Salty)
Added a weight check on swordsmasters armor, should no longer use too heavy armor. (Salty)
Fixed a bug preventing spider bodyguards from contributing to the perk "Favoured Enemy: Spider" progression (Freykin and SilentSlave)
Fixed several typos in descriptions (Freykin)
Hollenhound bones and banshee essence use the correct icons (Von Krolock)
Necromancers drop layered armor if layered armor is turned on
Noble troops wear their appropriate noble tabard layer
Zombie bite no longer disappears after saving and loading
Legendary gheists no longer teleport to their deaths

13.2.4 Peace and Profit

**Mind over body:**

- calculation changed to be more useful at lower resolve levels, but less useful at higher levels.
- Starts at 60 instead of 75, but the bonus has falloff.
- from 0% to 8% at 70 resolve
- from 0% to 11% at 75
- from 7% to 14% at 80
- from 17% to 19% at 90
- from 25% to 23% at 100
- from 40% to 31% at 125
- from 50% to 37% at 150
- from 60% to 40% at 200

**Clarity**

- Now depends on your state of mind.
- Disabled if you are: berserk, dazed, drunk, hungover, taunted, staggered, horrified, concussed or fleeing.
- Doubled if you're under the effect of cognition enhancing potions: Iron Will, Lionheart, Cat, Hexen Ichor or Recovery Potions

**Peaceful**
Peaceful Now lets characters gain XP while in reserve
This is in addition to making them content in reserve, and removing the additional food usage in reserve

**Pacifist**
Every day at noon pacifists will reflect on their time with the company
If they have killed more than once per week, their mood will worsen
This is in addition to making them content in reserve and only adding half scaling

**Trading Caravan**
Cost of combat backgrounds reduced to 125% from 200%
Cost of peddlers and donkeys reduced to 75% from 90%

**Deliver Crowns contract**

- has new image to make it clearer what job you're taking
- allows you to spend up to your total pay for the job before punishing you.
- only impacts your reputation with the town, doesn't spawn enemies

**Other changes**

Several hundred new names and titles added for characters and enemies (Slick liquid)
Goblin city will scale with time, after 400,300,200,100 days by difficulty, at a rate of +20% per hundred days

**Fixes**
Fixed Mountain helm and armor not having named randomisation
Fixes lag in marketplaces
Fixes crash from bleed inducers not knowing if they're on the map
Fixes peddlers getting ammo but not crossbows
Fixes error when necromancer armor didn't initiate
Fixes error when zombie bite wasn't being applied
Fixes error when a gatherer finds an antidote and crashes camp
Fixes incorrect camouflage tooltip
Fixes the ability to get so drunk it crashes the game

13.2.5 Well Slung

Slingstaff
Carrying heavy stones around is not easy, and flinging them is tiring.

- fatigue modifier increased to -20 from -12,
- sling heavy stone fatigue cost increased from 25 to 50
- durability reduced from 100 to 40 to match staff
- uses slingstaff bash instead of staff bash, does half damage

**Game text:** (slick liquid)
*20 new ship names
*36 new merc company names
*33 new noble house names
*23 new names for oceans
*35 new names for fields
*20 new names for swamps
*14 new names for hills
*18 new names for woods
*9 new names for frozen forests
*2 new names for autumn forests
*33 new names for mountains
*23 new names for frozen wastelands
*23 new names for barbarian lands
*16 new names for scrublands

\*Changes\*\*
Enemies more likely to hit with puncture
Slaughterer effectiveness reduced by 1/3rd
Hammer and pickaxe perk groups get sundering strikes instead of bruiser to avoid duplication
Dismissal now costs the same as a tryout
Reverts to vanilla crisis strength requirement, no longer begins at war.

**Fixes**
Fixes settlement's lagging due to excess greed
Fixes another bleed crash by making bleed attributions only apply to the player.
Fixes backwards compatibility with nexus build due to mountain gear
Bleed no longer gets attributed unless the attacker is player controlled
Bleed doesn't check for devoured and placed on map unless the attribution is being set.
Fixes the broken rune errors
Fixes banshees teleporting to their death
Fixes choke description
Fixes error in Lindwurm stats (wuxiang)

13.2.5b Unslung hero

Reverts the slingstaff changes
fixes the bleed crashes (wuxiang)
Puncture and choke reworked to have a higher lowest hit chance (wuxiang)
Noble leather durability buffed from 65 to 75 (wuxiang)
Named cloaks lowered from 25k to 10k (wuxiang)
Halberd condition increased from 72 to 85 (wuxiang)
Fixed smoked ham being uncookable (wuxiang)

13.3.2 Slow and steady (experimental)

Reverts to vanilla AI timings, slowing down turn times. May fix:

- invisible unholds
- rotation crashes
- next turn order freezes
- Miscellaneous strange freezes

Fatigue costs reduced across 24 plate armors
Adds back in brain damage allowing cultist conversion (salty)
Freedom of movement tooltip updated (salty)
Fixes demon hound crashs (wuxiang)
Fixes tabard tooltips (wuxiang)
Fixes decimal points in danger pay (wuxiang)
Wooden pitchfork gets +5 damage
prepare bleed lasts slightly longer
Fixes double strike
Fixes lindwurm, mountain and skin armors requiring layered and non-layered components at the same time

13.3.3 Fast Friends (experimental)
Incorporates many community contributions

**Faster**
Includes Adam's Faster mod - resolves AI conflicts and duplication
Incorporates LeVilainJoueur's Invisible Unhold fix for Faster

**Community Armor rework**
Implements most of the changes from the popular BlueyD and Balzaphon submods
\*Keep armor values in the vanilla ballpark until multi-unique combos are available

- Different efficiency (armor:fatigue) ratios at different prices
- Prices should generally go way down (too easy to farm money; layers not buyable right now)
- Named layers should be worth wearing if found, and occasionally worth purchasing
- Worn, rotten, or rusty gear should generally kind of suck compared to the base armor
- Barbarian armor should be low cost and low effectiveness too
- Ancient armor should be low efficiency and medium cost

**Community Perk balance suggestions**
Implements many perk suggestions from ToxAsh, Belial, Balzphon and others.

- Back to basics - also increases camp training by 10%
- Crippling strikes - also grants 10% damage vs undead
- Executioner - also grants +10% damage to stunned, netted or sleeping enemies
- Muscularity - maximum of 50 damage
- Lone wolf - triggers at 2 tiles
- Lookout - also grants 10% to scouting in camp
- Onslaught - now gives 50% chance to apply new Effect Baffeled, which is a weaker daze
- Push the advantage - also applies to grappled, staggered, net and dazed
- Return favor - applied both stun and staggered, AP reduced to 3
- Efficient stacking - Grants 8 slots and +4% fatigue
- Skillful packing - grants 12 slots and +6% fatigue
- Spearwaller - also increases spearwall damage by 25%
- Net repairer - also grants +25% chance to hit with a net
- Freedom of movement - has a 5% minimum and 95% maximum damage reduction
- True believer - also grants optimist trait
- Last stand - grants 1 melee and ranged defense for every 2% below 66%HP
- Tools drawers - Now grants +10 tools and -4% tool consumption
- Spare tools - Now grants +20 tools -6% tool consumption
- Staff spins - now applies both stun and stagger
- Second wind - now also removes stun, stagger, daze, sleep and charm when it restores your fatigue
- Heightened reflexes - increased from 50% to 100% of ranged defense becomes iniative
- Thrust master - also applies to prong and staff thrust, and reduces the range penalty from throwing spears
- Balance - Now grant up to 25% defense reroll chance

**Other changes**
AI won't try to puncture enemies with full fatigue
Dismissal only costs money on legendary economic difficulty
Summon Bear is now Bear Taming - unlocks an event to tame bears in the woods
Fletchers can no longer trigger the masterwork bow event
Fletechers can now trigger an event to craft a Huge Quiver
Zombies lose Last Stand on legendary combat difficulty
Barbarians gain Last Stand on legendary combat difficulty
Bandit veterans always have hats
Miners give +33% XP and have -33 %HP
Fencers, bandit veterans and bandit warlords count for favourite enemy swordmaster
Fencers, halberdiers and slingers count for favourite enemy noble
Slinger counts for favourite enemy archer
Bandit veteran and bandit warlord count for favourite enemy bandit
Butcher, blacksmith, monk, farmhand, minstrel, poacher, miner, squire and witch hunter count for favourite enemy caravan
Legendary creatures will contribute towards head count in Big Game Hunt contracts

**Fixes**
Fixes error in cultist origin vs old gods event (wuxiang)
Fixes errors in legendary armor bluprints (wuxiang)
Cat uses cat names (wuxiang)
Choke uses unarmed mastery instead of dagger mastery (wuxiang)
Fixes error stopping gather buildings giving the goodies (D00D's bro and wuxiang)
Fixes naked fishwives and cannibals (wuxiang)
Fixes danger pay decimal point issue (wuxiang)
Updates tabard tooltip (wuxiang)

13.3.3b

Fixes error in scout building leading to failed camp
Fixes tooltip on Efficient Packing
Buffs aprons and barbarian gear.
Fixes double strike

13.3.4 Faithful Shield

**Faith**
New Perk - Holy Flame - Choose a tile to bless for two turns. Allies ending their turn on this tile are Sanctified, becoming immune to injuries for two turns. Undead ending their turn on this tile become Consecrated, losing immunity to injuries and will not resurrect. Cultists ending their turn here will burn for 10-20 damage.
New Perk - Prayer of Hope - Adjacent allies gain 10% of their resolve as hitpoints at the end of their turn. Adjacent undead begin Disintegrating at 10 damage per turn. Does not effect cultists.
New Perk - Prayer of Faith - Adjacent allies gain 10% of their resolve as melee and ranged defense. Adjacent undead become Baffled. Does not effect cultists.
Faith perk group given to: Monks, Nuns, Flagellants, Witchhunters and Crusaders
Crusader origin has a higher chance to find monks, nuns, flagellants, witch hunters and crusader recruits.

**Shields Up!**

- Adam's Shield's up mod has been integrated as perks, this resolves mod conflicts.
- Well trained human enemies will now begin the battle with their shields up.
- Changed perk - Born with a board - This character begins each fight by shield walling before the turn starts.
- New Perk - Shields up - Everyone in your company begins each fight by shield walling if able. Only available on Noble commander

**Noble**

- Changed perk - Holding the line - no longer effects ranged defense, only melee defense
- New perk - Incoming! - Provides +10 ranged defense to all allies within 4 tiles. Only available on Noble Commander
- Noble origin has a chance to find other nobles willing to join the cause.

**Other changes**

- Warlocks and necromancers can spawn as females with new female necromancer heads (von Krolock)
- All commanders except vala have their stats nerfed by about 5 points across all skills. Each can still roll the same maximum in their key skills, but it will be rarer.
- Adds 16 colour variants for named leather armors
- Adds 11 colour variants for named tabards
- Vengeance buffed to +30% damage
- Healer group given to Maid
- Nerfs aprons and barbarian gear
- Buffs surcoats and robes
- True believer now also removes irrational and makes pessimists irrational
- reduces greater evil start to 110 strength so its more feasible for single characters
- New background icons for warlock, vala and cannibal (von Krolock)
- Adds a dozen new Tip of the Day entries (Lemyfish, Starcatcher, Balzaphon, Larry Croft)

**Fixes**
*Fixes Rotation (Rule 303)
*Fixes warbear recruitment event showing up without a trainer, fixes text and adds event image
*Fixes Smackdown not working in some circumstances
*Fixes Firefield using correct icon and sounds
*Fixes stables icon being too big
*Fixes estocs going invisible when runed
*Fixes crash from undead_frozen_pond_event (Rule 303)
*Fixes error with shoot stake skill. (Rule 303)
*Fixes an invalid injury on skeletons.(Rule 303)
*Fixes legend vala recruitment on legions origin start. (Rule 303)
*Fixes Bandit Leaders (very rarely) spawning with named ranged weapons (mwah)
*Fixes named 2h flails showing as ranged 2h flails (mwah)
*Tones slaughterer down again (mwah (sorry about slaughterer))
*Fixes double strike perk tree description (mwah)
*Fixes bleed in undead/skeleton fights (mwah)
*Fixes incorrect MoB tooltip, it does stack with masteries
*Fixes skill order for parry puncture and engarde (BlueyD)
*Fixes towns getting friendly with the legion
\*Fixes Legion recruitment

13.3.4.2 Cheery Bash

**Bards**
New Perk - Cheer On spend 3AP to grant an ally 1AP. Each ally can only be Cheered on once per turn. Only usable with lute or drum equipped. Stacks with other things that effect AP. Given to bards and troubadours at level 1.
Song of Life and War chant ranged increased to 8 tiles.
Fixes bard skills not working with a named lute

**Shields**
Shield Bash now gives -10% fatigue cost to Fortify and Buckler Bash in addition to knock back
Push It now gives -25% fatigue cost t0 Fortify and Buckler Bash in addition to knock back
Born with a Board added to the shield tree, lets you begin each combat by shieldwalling

**Noble**
Noble's four tactical skills can now be gained from just two perks
Hold the Line now grants a choice of bonus melee or ranged defense skill
Push forward now grants a choice of bonus melee or ranged attack
Noble loses Incoming and Coordinated volleys perks
Noble from event gains lithe, clarity and matching set

**Other Changes**
Recruitable crusaders are now much cheaper to hire and spawn more often. They now spawn with shields, blunt one handed weapons, heavy layered armors, tabard and cloak all painted in crusader colours.
Added a crusader cloak and crusader tabard for recruitable crusaders
Enemy noble footmen gain stalwart on legendary
Ranger gains Incoming to provide ranged defense to allies
Militia origin gives "hate nobles" trait to all recruits

**Fixes**
<<<<<<< HEAD
Fixes zombie bit error on warlock start
Fixes invisible necromancers that can't be killed (wuxiang)
Fixes peasant squire not getting duelist (mwah)
Fixes instance with wooden stake crashing (wuxiang)
Temp fix for hand to hand crash when punching donkeys (wuxiang)
fixes for more legion recruitment events (wuxiang)
Fixes white border around shields up perk icon
Fixes over a dozen spelling errors in descriptions, events and tooltips
Fixes vala becoming undead outside legion runs (wuxiang)

13.3.4.3

Padded surcoat from -5 55 to -6 55
Cheer on fatigue cost reduced to 15
White wolf bite AP cost and fatigue cost increased, armor damage decreased.
Restoring Ancient Breastplate now works. (Salty)
Fixed Balance's Perk desccription, it still gives armor dmg reduction (Salty)
Adventurous nobles spawn again (wuxiang)
Porridge effect works correctly (wuxiang)
Recruitable Crusader gets stars correctly (wuxiang)

Offhand Puncture nolonger uses main hand dmg (Salty)
Cultist Sacrifice now has 50% chance to rank up the cultist again (Salty)
Buckler Bash should nolonger cost 1 fat with mastery (Salty)
Fix for my Oblivion Potion fix, nolonger doubles perkpoins and gifted doesn't grant free points (Salty)
Adventurous nobles spawn again (wuxiang)
Porridge effect works correctly (wuxiang)
Recruitable Crusader gets stars correctly (wuxiang)
Removed incorect -10% to hit from Staffsling's Sling Stone that only was in the tooltip (Salty)
Peasant Butcher now get's correct stats. Nolonger tries to be a normal peasant (Salty)
Lunge now works off 1h Sword spec, error from when the perks were split. Thanks Vladonis (Salty)

14.0.0.1 Morals and Magic

**Morals**
Your company has always had a moral alignment, now every recruit also has a moral alignment.

- Each background has a moral range they are comfortable with.
- Mercenaries get unhappy if you're too immoral or moral for them
- Higher level recruits are available if your moral stance align with theirs
- 16 more events now have moral changes, so your choices have more effect on your moral standing.

**Relationships**
Each mercenary now has relationships with each other mercenary
The alignment of each mercenary effects their relationships when they first meet
These relationships can change during 18 events depending on your choices
Relationships range from -50 to +50, with each mercenary gaining or losing the following stats based on their relationships with their allies on each of the 6 surrounding tiles.
-40 -5% fatigue
-30 -5 melee defense
-20 -5 ranged defense
-10 -5 morale
+10 +5 morale
+20 +5 ranged defense
+30 +5 melee defense
+40 +5% fatigue

**Magic**
Adds 12 new magic backgrounds that spawn when magic is enabled.

- Transmuter - has seer teleport and levitation - spawns near workshops
- Spiritualist - has vala spirit skills - spawns near amber collectors
- Runesmith - has vala rune skills - spawns near gem mines
- Evoker - has seer damage spells - spawns near blast furnaces
- Necrosavant - has warlock vampire skills - spawns near wineries
- Illusionist - has seer debuff spells - spawns near herbalist groves
- Entrancer - has vala trances - spawns near gatherers huts
- Enchanter - has vala chants - spawns near wool spinners
- Diviner - has scry, entice and revolt - spawns near harbors
- Weidermancer - has warlock zombie skills - spawns near peat pits
- Skelemancer - has warlock skeleton skills - spawns near leather tanner
- Necromancer - has the necromancer's buggy raise dead skill
  Adds 10 wizard robe skins and 19 wizard hat skins, Gnarled staff buffed to t3 available near woodcutters huts.

Other commander skills are also more widely available when magic is enabled

- Master archer - has ranger attack skills - spawns near fortified outposts
- Non-commander berserker uses dynamic perks with a new berserker skill group - spawns near mushroom groves
- Non-commander noble uses dynamic perks with a new captain skill group
- Historian and Retired soldier gain Noble's captain skill group

**Horses**
Re-enables Horses for testing, the weapon skills are still broken.

**Legendary beasts**
Legendary beasts are now in their own spawn groups, and tend to stay to one type of terrain. This means rather than encountering stollwurms among every late game lindwurm group, you'll find them in their own packs in their own terrain.

**The Inquisition**
New Origin - Inquisition, a veteran Witch hunter is accompanied by a crusader, a flagellant and a battle nun on a holy quest.

- Begins with high Moral standing.
- Holy recruits are cheaper and more plentiful, unholy recruits are more expensive.
- All recruits gain Mind over Body.
- Holy flame now also applies burn, bleed and zombie poison to undead
- Holy flame now also applies prayer of life and prayer of faith to allies
- Holy flame now costs 7AP
- There is now a higher tier witch hunter helm that grants immunity to the dark (TODO currently a bit squashed )
- Wooden stake and Spiked Impaler now do +100 damage to vampires, descriptions updated
- Penance now grants 50% of missing health as resolve while wearing cultist robes, sackloth, leather wraps or hide.
- Penance and dedication descriptions rewritten to apply to both cultists and flagellants
- Flagellants no longer spawn with tunics, but can have hide armor

**The Troupe**
New Origin - The Troupe. An illusionist accompanied by a troubadour, minstrel and juggler.

- Busking - each member of the troupe generates 10 crowns per day
- Exposure - Performing artists are more likely to show up and are cheaper to hire
- Acrobatics - Grants the new Leap perk to all recruits

New Juggler class perk group

- Leap - allows jumping two tiles at a great fatigue cost
- Tumble - halves the fatigue and AP cos of leap, footwork and lunge
- Hair splitter - grants +30% chance to hit the head
  juggler bonus to hit head raised to +10%
  juggler's hat grants +10% chance to hit the head

**Rain**
Rain now applies -1 vision and -10% to attack and defense,
This can be migitated by wearing a heavy cloak.
Rain does not effect ghosts, wurms, iijirock or kraken.

**Perk Changes**
Spearwaller buffed to 50% fatigue reduction and 25% AP reduction
Return Favor buffed to 75% chance to apply
Bloodbath changed to bonus percent equal to percent of characters bleeding in combat
Smackdown also applies baffled
Smashing shields buffed to 100% shield damage
Staff block buffed to 16 melee and ranged defense, swordstaves gain 50% of the bonus
Feint now applies 'Parried' to an enemy, lowering their defenses by 10
Sprint cost to use reduce to 2 AP and 10 Fat, fatigue cost reduced to +50% per tile.
Perfect Focus reduced to +75% fatigue cost instead of double
True believer now also increases resolve by 5% for each fleeing character on the field
Blend in increased to 90% reduction in AI attraction
Evasion reduced to 2AP and 10 fat to use.
Second wind now also applies the recovery potion effect, granting +10 fatigue recovery for four turns.
Vengeance now doubles the damage of the next attack
Last stand now also grants immunity from the effects of fresh injuries when below 33% health
Efficient packing gives flat +6 fat, skillfull stacking gives a flat +9 fat, instead of percentage bonuses.
Resilient now also grants +6 hitpoints

**integrated noble helm and tabard crafting submod**
thanks rue

**Situations**
More situations now affect recruit pools

- archery contest has a chance for master archers with magic enabled
- beseiged, conquered, razed and raided all add beggars, widows, cripples and gravediggers
- disbanded troops now adds noble warriors, soldiers and arbelesters. If magic is enabled there are nobles, master archers and crusaders
- full nets adds fishermen and fishwives
- good harvest adds farmhands, millers, bakers and herbalists
- Hunting season adds hunters, poachers, taxidermists, butchers and houndmasters
- lost at sea adds widows and fishwives
- mine cave in and rich veins adds ironmongers and blacksmiths and miners
- mustering troops adds retired soldiers, cripples, deserters and widows
- preparing feasts adds butchers, servants, housemaids and enuchs
- rebuilding effort adds lumberjacks, masons and daytalers
- Safe roads adds caravan hands, donkeys, sellswords, peddlers, messengers, historians, vagabonds and adventurous nobles
- seasonal fair adds jugglers, minstrels and troubadours
- sickness adds cripples, beggars, widows, nuns, monks and herbalists
- Witch burnings have a chance of widows, when there is magic enabled there can be evokers, spiritualists, diviners, nuns and entrancers

**Bug fixes and minor tunes**
Militia scenario has random backgrounds added to half the starting characters to increase replayability.
You can now camp during caravan contracts
Offhand Puncture no longer uses main hand dmg (Salty)
Cultist Sacrifice now has 50% chance to rank up the cultist again, not 100% (Salty)
Buckler Bash should no longer cost 1 fat with mastery (Salty)
Fix for Oblivion Potion fix, no longer doubles perkpoints and gifted doesn't grant free points (Salty)
Orc Behemoth now isn't puny anymore. Now correctly get's it's own stats. (Salty, thanks to Motanul)
Berserker mapicon is now fixed to the unique icon (Salty, thanks to Leonion)
Matching set now correctly works up to combined armor, not 350 (Salty)
Entice should now remove the skill correctly when the perk is removed (Salty)
Throw net now uses same attack calculation as throwing a javelin
Adds armor piercing and broad head arrows to fletchers
Random solo party size raised to 27
Vala no longer adds uncut gems when taking inscription perks
Adventurous nobles are correctly spawned
Fix incorrect perk trees of rangers
True believer now changes pessimist and irrational to optimist.
Fix double strike and vengeance no effect problem
Fix porridge not working properly
Fix 0 cost damaged torso with layered armor turned off
Peasant Squire gets "duelist" not "duelist" (mwah)
Spelling errors (mwah)
Master archer spawns with layered armor when u have layers on (Mwah)
Rotting Flesh AP fix (mwah)
Gender neutralizes the "The most powerful opponent they vanquished was" text (mwah)
Slaughterer is actually fixed (mwah)
Fishermen don't increase the cost of taking boats to different towns (mwah)
Slingstaff now gets slingstaff bash, not staff bash :: Half dmg compared to staff bash & 13 Fat -> 25 Fat (mwah)
Bandit Warlords can't get ranged fameds they won't use (mwah)
Typo fixes (thank YOU, the user who reports them)
Gatherer drops ironwill potion properly now (mwah)
Bleed rune doesnt crash when person gets swallowed (mwah)
Fixes lacerate calculation to activate (mwah)
Fixes knock out staying after removing the shovel with the Gravesman perk (mwah)
Updates PC Trait to mention that player character's can't be charmed (mwah)
Hedge Knight Armor "fix" (mwah) //Should be actually fixed rn itjust gives old legend_armor not new layered_armor
Ninetails Attack Accuracy & Damage perks now correctly gives whips that aren't the Ninetails half the bonus instead of 2x the bonus (mwah)
Revolt fix range tooltip (said 2 is 6) (mwah)
Adds webbed to push the advantage perk because t probably should (mwah)
fixes female sounds reverting to male sounds (mwah)
whitewolves give 50% more xp
fixed spelling errors in some layer IDs
Berserker intro event has better image
female peasants can now wear layered peasant dress in 11 colours, these dresses can be bought near dye makers

14.0.0.6a bugfixes

fixes towns freezing when spawning people with nets
Fixes blast furnaces trying to spawn something that doesn't exist
fixes juggler hats having no values
fixes troupe intro
fixes inquisition not starting with perks
Fixes alignmentMin/Max calls not returning values
Lowers the chance of random backgrounds having magic skills from 10% to 0.2%
fixes unfinished event randomly firing and freezing events
fixes some features of the previous build not being present in the reverted version

14.0.0.7 Dancing Druids

**Druids**

- There is a new druidic magic school:
  ** Wolf Form - transform into a wolf with increased movement, wolf claws and wolf bite
  ** Bear form - transform into a bear with increased health, bear claws and bear bite
  ** Schrat Form - transform into a shcrat with a regrowing shield, spawning saplings and uproot
  ** True form - extend the length of your transformations
  ** Summon Storm - The first cast calls down soft rain, boosting your ranged defense. The second cast creates a heavier storm and boosts your resolve.
  ** Call Lightning - Requires rain to cast, grants a 10% chance to unleash lightning on each unit within 4 tiles.
  ** Roots - the same spell as goblin shamans
  ** They also gain healing prayer and song of life, which can now work with empty hands.
- druids gain all the tame x events
- druids can be found near gatherers hut with magic enabled
- Named Runic Sickle added, can be bought from weaponsmiths near gatherers, heerbalist groves and mushroom groves. Gains full effect from sickle skills
  Rain effect reduced to -1 vision -10 ranged skill and +10 ranged defense
  Chain lighting costs -20 fatigue and -1AP when it is raining
  Roots costs -10 fatigue and -1ap when its raining

  **The druid scenario**

- Wild form: All recruits gain either the Wolf Form, Bear Form or Schrat Form abilities
- Loner: Only hires wildlings, herbalists, barbarians, conjurers, druids, diviners, enchanters, herbalists, houndmasters and vala.
- Avatar: when your druid dies its game over

**Bearserkers and Wolfserkers **
Some barbarian enemies can ocassionally adopt wild forms
berserker commander can transform into a bear.

**Changes**
named shields can be salvaged once destroyed.
named shields max stats increased significantly
Padded jesters hat and Death jesters hat added, can be bought in armorsmiths near dyers huts or wool spinners
Hunters hat has +1 vision and +5 durability
Legends Ranger scenario can get the hunting food event
Coin delivery quest only shows up above 80 moral reputation
necrosavants no longer spawn at wineries
Undead legion can now gain undead spellcasters and necrosavants from the black monolith

**Fixes**
fixes payday not working
fixes a couple of problems with magic perk trees causing towns to be unenterable
fixes towns with hunters cabins not being enterable sometimes
Jesters hat, Juggler's hat, Witchunter hat and witchunter helm all have their armor values fixed
fixes world icon for inquisition
necrosavant background beard fix
fixes witchhunter hat onequip
necrosavant background beard fix
icon fix for terrifying visage
leather jacket named inventory icon fix
ratcatchers can now be known as "the beagle"

14.0.0.7e

fixes crash entering schrat mode
fixes summon storm crash
fixes town not enterable from druid spelling defence like an aussie
fixes town not enterable due to apocethary mushrooms in the mushroom grove
fixes town not enterable as druid
fixes recruitment as druid
fixes town not enterable due to inventor not knowing their class

14.0.0.Cultists

Converting a cultist now doesn't "change" their background. The converts get both their old events and all converted cultist events.
They keep their camp modifiers, and when I'm done they'll get the cultist perkgroup added to their tree(the perkpoitns won't be reset) (Salty)

14.0.0.7g

should fix armorsmith crashes, and potential crashes with dye maker and marketplace buildings
fixes people getting mad when they claim they're enjoying the company
adds some extra moral reputation to crusader start
fixes bug with characters that join you in a fight (e.g. protect the noble's son contract)
fixes druid recruit background tag
random party background and id assignment fixes
druid forms arent backwards anymore
slingstaff bash crash fix

14.0.0.8 Trained Traitors

Kvothe's More Traits submod
Adds a few low relatively low impact traits in line with existing traits.

- Aggressive: +5 matk - 5 mdef
- Ambitious: +5% xp +3 bravery +3 initiative
- Firm +5% melee damage
- Frail -5% xp -3 hp - 3 stamina
- Heavy +10% melee damage - 20 initiative
- Light -10% melee damage +20 initiative
- Natural +5%xp +3 hp +3 stamina
- Pragmatic -10% chance to hit the head +5 melee skill
- Predicatable -5 chance to hit the head -5 initiative
- Slack -5% xp gain -3 bravery -3 initative
- Sureshot +5 ranged skill
- Unpreditable +5% chance to hit the head +5 initiative

Kvothe's Training Grounds submod

- gain up to 15 permanent stats from training
- ranged and melee will only get relevant stats
- after gaining all 15 stats you unlock a perk point and a trait
- higher level recruits may have a couple more stats
- Fixes some training bugs with legends

RIDER SKILLS WORK ON THE HORSES NOW!!!
bloodbath no longer can divine by 0
perks tree class error, tentative fix
druid effect forms no longer keep the druid swapped after ending battle
hair splitter no longer calls character_background for no reason
magic backgrounds except for witch no longer pretend they're cooks and come with free stew
avatars no longer get mad at company being too immoral or moral
witchhunter helm no longer has spelling error
fixes relationnship crash with companion pets (warhounds, small schrats from druid, etc)
fixes schrat racial being assigned to player faction and thus trying to give it exp
fixes item spawn sometimes crashing in luber camp
true believer now correctly gives optimist trait
fixes wolf form crash
feint error fixed
runesmith armor gen fixed
Master archers gauranteed ranged stars, cost increased.
Starting resource capacity increased on all economic difficulties. Easy is now much easier.
Starting resources increased for lower economic difficulties. higher remain challenging.
Backgrounds that grant resources storage will now grant more for Ammo, armor parts and meds respectively.
sets moral reputation of the party equal to the avg of the starting brothers alignments

14.0.0.9 Relatively Moral

**Morality**
Relationships are now a start option
Mercenaries check the company morality less frequently, decreased from daily to roughly weekly
Mercenaries have a chance of changing their morals rather than just becoming unhappy with the company.
Interface simplified:

- Less morality and relationship icons, with more information in tooltips
- Morality and relationship changes now show up in the results screens for 57 events and 11 contracts

**Druid fixes**
bear druid now gives skills on transform rather than after a turn
fixes hand to hand showing up when transformed
fixes summon storm not actually causing rain debuffs
shield doesnt carry over from combat now from schrat transform
shield isnt invis on inventory when u play as a schrat
apothecary mushroom icon fix

**Fixes**
fixes relation giving weird crash on killing enemy
fixes training building bug
warlock icon fix
_maybe_ fixes index not existing in Attributes array, mwah can't reproduce it so please note if it still happens
tooltips added for: schrat druid grow shield and uproot; bear druid bite; wolf druid bite
fixes index 255 crash when u have someone like the noble's son and try to open inventory with him in tactical battle
icy cave now scans for everyone not in reserves rather than everyone not in the last row (vanilla reserves)
Fixes random errors from incorrect syntax on players

14.0.0.9 a

Now loads previous saves
Transform now affects weapons correctly
fixes relTab error
fixes company ID -1 error
fixes the 'unpredictable' error introduced in the new traits
fixes banner issue in the free greenskin prisoners contract
fixes warlock cloak blueprint
fixes potion of obvlision perk issue
fixes female backgrounds losing their sounds

14.0.0.10 Let it Grow! Let it Grow!

- Adds a new World Economy Option (_New campaign required_)

* All settlements now have a "Wealth" value.
* As raiders raid, goblins terrorize, trade caravans trade, peasants and refugees flee from one settlement to another, etc.. A Settlements value will grow and shrink as the time passes.
* Once a settlements wealth has sufficiently increased, it can now build and add new settlement locations.
* If wealth is high enough, a settlement can even upgrade itself to the next level.
* Taking and successfully completeing contracts will directly increase a settlements wealth.

- Toned down druids
  Magic classes no longer reliably spawn near attached locations.
  Runesmiths, vampires, zombiemancer, skelemancer, druid and evoker spell groups removed from random pool
  slingstaff nerfed to 35-45 damage. Still wrecks armor, just doesn't instagib
  Druid commander perk tree reworked to no longer be random
  Druid no longer gives transformations to hires, but can find other druids for hire
  Druid loses houndmaster skills
  Bear Form has 150% hp rather than 200%, this also lowers the damage of the claw attack
  Berserker no longer has Bear Form
  Favoured enemy skills spawn in smaller amounts
  Messengers are better at walking in all terrain

**Fixes**
footwork and lunge AP costs fixed (thanks motanul)
fixes no names for orc behemoth champions
fixes perk tooltip for drums of war and drums of life (incorrectly displayed range)
fixes pimp_vs_harlot event not working with reltionships enabled
Chain thresh now correctly applies bleed instead of daze

https://drive.google.com/file/d/1iT128cOZIx4qoLXVo9mW6CzcAeq6bT1y/view?usp=sharing

14.0.0.11 Laggy Brakes

Fixes typo in Druid tree
Fixes later game lag issues from world economy.
Fixes incorrect settlement images.
Sisterhood intro text is no longer placeholder

**Harvesting skills**
Early game weapon perks now also unlock harvesting during battle

- Woodsman's Cuts lets you chop down trees. If you're holding an axe there is a 1/4 chance of getting wood
- Harvest Twist lets you chop down bushes If you're holding a sickle there is a 1/2 chance of getting berries
- Ore Hunter lets you crush rocks. If you're holding a pickaxe or hammer there is a 1/10 chance of getting uncut gems

  14.0.0.12 Cult of personality

**Cultist Conversion Changes**
Converting a cultist now doesn't "change" their background. The converts get both their old events and all converted cultist events. (Salty)
Cultists keep their camp modifiers, and in future they'll get the cultist perkgroup added to their tree(the perkpoitns won't be reset) (Salty)

**Fixes**
Bloodbath no longer has division by zero, now correctly returns the ratio, and has an updated wording of the Skill description (Salty)
Fixes bad hooked blade file
Fixes crashes related to relationship checks
Rolling a thief background on peasant militia no longer freezes scenario start
Summon storm crash fix
Transformed effects being removed @ end of combat no longer crashes
Named sickle now properly works with perks

14.0.0.12a More Speed Scotty!

Converted cultists now add the cult perk groups to their tree. (Salty)
Adds a new lower tier bandit rabble poacher to the bandit spawnlists.
Fixes harvest verfiy checks.
Fixes having to requip weapons for the harvest perks.
Update the Harvest perk AP and Fat costs
Tweaks the caravan inventory lists.
Significantly optimizes code to reduce game lag and settlement/market/inventory load times.

https://drive.google.com/file/d/17nn1W_c4Fn3BG6ptRyFBhaAsX5QB33jQ/view?usp=sharing

14.0.0.12b Rabbled by Poachers

Fixes the issues with the rabble poachers.
Fixes issues with loading save game from 14.0.0.11/14.0.0.12
Includes the global.nut fix from mwa
Includes the z_mod_legends_12a_patch1

(sorry folks!)

14.0.0.13 The Magic Kingdom

\*The new magic perks and scrolls are not fully tested - but there are major game issue that have been resolved that we wanted to get out asap

**Magic Scroll**
The magic is less common and less powerful in most scenarios.

**Scrolls**

- Ancient scrolls - wisdom from bygone eras, most who read them are left with a headache, can provide a random benefit. 10% chance to drop from Necrosavant Lords, 5% from ancient priests, 2% from necrosavants. May also be found in monoliths, sunken castles, necropolises and goblin cities.
- Scrolls - Scrolls that provide a known benefit. Can grant a perk point, an xp bonus, a new perk group, or a stat roll.

New perk group - Philosophy

- Scholar - this mercenary spends time studying, grants the ability to take part in events as if a more learned background. it impacts: graverobber finds item, historian finds item, historian mysterious text, historian records adventures, how far is the sun, peacenik, pimp vs harlot, religious peasants, shady character offers map, supposed witch
- Interpretation - allows the character to translate ancient scrolls into identified scrolls in camp

New perk group - Astrology

- Read Omens (Trance): The future has been foretold. Provides a +10% reroll bonus to everyone on the field. caster can't move while active.
- Distant Visions: A new dawn, a new day, a new vision. Grants the character vision of distant events. Chance on every new day to view a town's buildings (if previously unvisited), and its current events
- Scry (Trance): Gives your company a birds eye view, provides a 12 tile sight-range at the beginning of every turn. Caster can't move while active

When magic is disabled:

- Normal backgrounds no longer have a chance of having magic (only happened very rarely)
- Magic classes are not recruitable at all
- Random favoured enemy skills are ten times rarer
- Random skills from other classes are ten times rarer

When magic is enabled:

- Normal backgrounds won't spawn with magic
- Most magic backgrounds are recruitable again at the same locations, but 10 to 50 times rarer.
- Seer scenario magic recruits are twice as common and normal backgrounds can spawn with magic
- Warlock scenario recruitable ancient summoners, weirdemancers are more common and necrosavants can be recruited
- Berserker scenario recruitable berserkers are more common
- Ranger scenario master archers are more common, can recruit rangers
- Sisterhood scenario, enchanters and entrancers are more common
- Favoured enemy skills are more common in beast hunter scenario
- Random favoured enemy skills are only twice as rare
- Random class skills are only twice as rare

**Changes:**
Default start options changes. Magic, all recipes, and relationships are all off by default now.
Inventors gain philosophy group
Divination perk group no longer exists, perks merged into illusion perk group
Diviners use astrology per group
Historians gain philosophy and captain skills
Larger settlements have slightly bigger hiring pools
Recruitable druids can no longer transform

**Fixes**
Fixes game stuttering and lag due to world economy! (This will fix old save games that had any lag/stuttering)
Rolling a thief background on peasant militia no longer freezes scenario start
Summon storm crash fix
Transformed effects being removed @ end of combat no longer crashes
Named sickle now properly works with perks
Fixes an issue with converting cultists with gifted
Fixes crash with curse of years skill
Fixes crash with setting skeleton helmet that does not exist.
Fixes issues with rabble poachers not using their ranged weapons.
Fixes a crash on getting container from generic Item

https://drive.google.com/file/d/1-1QxlII6-iw2vPHK0Zk2cVvlrJdYko0p/view?usp=sharing

14.0.0.13c

Fixes armor 0/0 immortality no attack bug from 14.0.0.13 build
Fixes opening inventory screen in battles.
Fixes no helmet brush issues.

14.0.0.14 Crafty Harvest

**Harvest skills rework:**
You can harvest by placing the merc with the skill into the gathering tent in camp/tent

- Miners can find salt, peat and gems based on their level
- Woodcutters can find raw wood and quality wood based on their level
  Harvesting during battle has a significant durability impact on your tools, you can only chop a few items with each weapon
  Chopping down a tree spawns a pile of sticks that can be shot over, but not moved through. You can swing again to remove the pile of sticks and harvest if you have the perk.
  First tier perks unlock the ability to chop items, third tier perks give the ability to harvest, and fifth tier perks give the ability to craft harvested items into things
  Raw wood value dropped to 40 from 90, has a new image
  Sickle durability raised from 20 to 30, named sickle durability lowered from 75 to 50
  .
  **Herbalists**
  gain the Herbcraft perk
- Craft delicious cruelty free vegan treatments like mushrooms, poison and antidotes from roots and berries
- Potion brewer perk can now craft potions from poisons, antidotes and sometimes monster parts
- Can create snake oil, cat potions, recovery potions, iron will potions, obvlion potions and happy powder
  .
  **Lumberjacks**
  gain the Woodworking perk
- Craft 2 raw wood into 1 high quality wood
- craft kite, heater and tower shields from high quality wood.
- crafted shields will come in your company colours.
- can also craft the shields of each noble house
  .
  \*\*Bowyers and Fletchers :
  can now craft quality wood and ancient wood into regular and large sizes of:
- Piercing arrows - gain 30% armor piercing damage and -10% ranged damage
- Broad arrows - gain 10% ranged damage and -30% armor piercing damage
- These items can also be found at fletchers huts
  .
  **Changes**
  Crafting any helms or armor require a blacksmith, including noble and legendary
  Crafting any cloak or tabard requires a seamstress or tailor, including noble and legendary
  Crafting warlock gear requires strange meat instead of corpses, costs more to craft and requires a seamstress or tailor
  Alcohol is only crafted by alcohol brewers, not potion brewers
  Huge quivers now require ancient greenwood to craft
  Cultist perks now use current resolve instead of base resolve
  .
  **\*Fixes**
  Fixes recruits incorrectly rolling magic skills outside seer and warlock starts
  Chant tree no longer has double disharmony
  Fixes perk that have been added from events/scenarios/etc.. not showing up in perk tree on reload of save.
  Fixes swordstaves disapearing in the inventory when runed

  14.0.0.15 Who let the dogs out?

**New Weapons**
Adds named blacksmiths hammer - very high damage to armor

**Changes**
Blacksmiths hammer damage to armor buffed
Field Repairs skill buffed to 10 durability per tool
Hedgeknight repair rate reduced

**New Perks**
LegendPackLeader : New perk for houndmasters that allows them to equip dogs in their belt slots. Houndmasters can swap dogs in belt to accesory slot to deploy multiple dogs during battles.

**Fixes**
Fixes gatherer tent not working
Name sometimes not existing when creating a troop to send out
Runesmith get to enchant things now for real
1 random heater shield used to have 1 wood recipe now it has 2
Orc berserker can now spawn with a skullbreaker weapon
Fix wild dog sounds event throwing an error.
Fixes invisible noble tower shields in inventory
Fixes not being able to craft certain legends armors
Fixes missing images for transformed schrat
Fixes Tree form crash at end of battles when shield is out.
Return favor tooltip correctly states 75% chance on proc vs previous 50%
Fixes new ammo types from not working
Adds runed variants for tower shields and named estoc (Thank you Motanul_Negro)
Fixes bug with legend_cheer_on that prevents switching from lute to other useable items

**Sub Modders**
in your scenario files, the onBuildPerkTree function signature has changed. You will need to update your mods/edits
Adding perks looks like this now '''\_tree[0].push(::Const.Perks.PerkDefs.LegendCampCook);'''

14.0.0.16 Honey, I shrank the town

**World Economy**
With world economy enabled, orc/goblin crisis will now raze cities to the ground before destroying them (any settlement size > 1 is razed to the ground but not destroyed - If settlement is level 1, it is completely destroyed)
Every 7 days Towns will generate new resources (Re: Wealth rating will increase) from each of its attached locations and the number of houses it has attached. This is to help put positive wealth pressure into the system so towns do not all eventually just peg down to 0 wealth rating.
Settlements now have a chance to decrease in size whenever their Wealth value drops below 50%.

**Changes**
Tweaked the spawn lists for barbarians - there will be more Marauders/Reavers and less Thralls. There will now also be more Champions and Beastmasters on higher levels (Thank our friendly Skin Ghoul Mascot ;)
Named Glaive Damange increased from 40/45 to 45/50
Noble Supply run caravans and raid contracts now have a chance of spawning mercenaries, mixed nobles and mercs, or just noble forces as the defending force instead of always noble troops.

**Fixes**
Fixed rage's effect tooltip. (Salty)
Lonewolf & Raiders now get armor layers if the option is enabled. Raiders armor is a bit heavier than vanilla, and Lonewolfs has 5 less durability (Salty)
Fixes tooltips for Woodworking and Herbcraft perks.
Adds correct smashing shields perk to peasant woodsmen.
Fixes name for Gladiator Helmet.
Necromancers can now posses undead more than once.
Fixes Stables not repopulating
Fixes one possible crash on vala chanting and being devoured
Fixed Vanilla splt man double damage perk.
Bandit warlords now have warlord stats, as opposed to bandidt leader stats
Temporarily removes alchemy tree from being rolled (was highly unfinished/untested before)
Zombie poison effect on legendary doesn't scale up fix
Resilient/HoldOut tooltip fix, currently states -1 turn on debuffs, but gives -5
Clears the mustering troops on legendary bandit contract completion

https://drive.google.com/file/d/1eScbaKttem93gLfFNLFPhJ2c1S6qaTXn/view?usp=sharing

14.0.0.17 where weary weres wear wary wares

**Therianthropy**

- metamorphasising into other creatures is now a permanent injury,It randomly transforms the character into the creature, and they turn against you.
  lycanthropy
- Gain increased movement and gaining direwolf AI, bite, wolf claws, decreased movement AP and footwork.
- 10% chance per turn in daytime, 20% chance at night.
  aperthropy
- 10% chance per turn of turning into a wereboar, gaining increased fatigue recovery, decreased fatigue costs, boar AI, footwork and Gore skill
- New charge ability similar to an orc charge.
- 20% chance per turn in daytime, 10% chance at night,
  ursathropy
- 10% chance per turn of turning into a werebear, gaining increased hitpoints, bear AI a powerful swiping attack.
- Bite now scales like unarmed and heals on hit.
- 10% chance per turn in daytime, 20% chance at night. 100% chance on the full moon every 28 days.
  arborthropy
- 10% chance per turn of turning into a schrat, gaining a regrowing shield, the ability to shed saplings when hit, and uproot skill.
- 20% chance per turn in daytime, 10% chance at night,

Barbarians often have theses injuries

- Thralls have a 25% chance to have lycanthropy
- Reavers have a 25% chance to have aperthropy
- Chosen have a 25% chance to have ursathropy
- Champions have a 25% chance to have arborthropy

When a character is knocked unconcious by a character with tone of these injuries, the infection is passed on to them.
The infection also cbrings with it a new perk group for mastering control of the disease and turning it to your advantag

- New perk - surpress urges - transformed characters are now friendly AI
- New perk - control instincts - transformed characters are now player controled
- New perk - master anger - transformation is no longer random, but can be controlled
- True form - the transformation lasts twice as long

harvesting can now provide mistletoe and wolfsbane, used in recipes
Possible to craft a wolfsbane necklace to

Druids begin with the therianthropy perk group and a random therianthropic injury

Rumours of man sized rats in this update are clearly the ravings of madmen

**changes**

- Close combat archer now not only buffs damage when close, it reduces damage when 4 or more tiles away
- Double strike effect updated to remove itself properly as described.
- artwork for legendary beasts reworked to be grittier
- artwork for piercing and broadhead ammunition made clearer
- noble slingers have less ranged skill and ranged defense
- noble halberdiers have slightly more moral and melee defense
- peasant miners have slightly lower melee skill
- peastant monks have slightly more hitpoints and defense
- peasant blacksmiths have slightly more hitpoints and less moral
- peasant squires have significantly
- peasant witch hunters have significantly higher bravery and hitpoints
- Tuned Manmangler Orc sword, and the Great slash skills, should nolonger be overtuned. (Salty)
- Horses slightly less broken
- Stun immunity works against more attacks
- staff perk melee defense works on slingstaff

**Fixes**

Updated Vala and Druid background icons
Updates the demon hound dead image
Fixes alignment of the sash armor layer
Ancient scrolls now actually drop
Artwork for essence necklace made unique
Artwork for necrosavant ladies fixed to be less thicc
prong skill tooltip updated to correctly show impact of thrust master
fixed crash from Fell down well event while playing a solo avatar
Intensive training trait is hidden until relevant
Fixed. Armor layers parts will now repair when not attached to a base armor piece.

Ranger now has fixed worldmap look (Thanks Leonion)
Miasma skill should now prperly get removed if perk is removed. (Thanks Leonion)
Rune of power should now correctly display it's effect (Thanks Leonion)
Warbears nolonger roam the seven seas and grasslands, now correctly stay in the forests for rangers to tame (Thanks Leonion)
Fixed wrong path for lumbercamp ancient wood (Salty)
Added clarification to CCA & Heightend reflexes if they use base or current stats (Salty)
Mountain Armor should give correct named variant (Salty)
Fixed a bug with the Uproot skill, should nolonger crash, and will now properly exlude Greenwood (Salty)
Fixed Crash in Knockback Prepared
Fixed Crash in Horse Impulsion
icon fixed for pudding eaten
Cultist AI fixed to use ninetails
AI fixed to not hit parrying daggers as much
Descriptions updated for Quickhands, bags and belts, and rally the troops

14.0.0.18

**Troupe **
Instruments use staff bash, benefit from Staff Block and staff mastery
Drum value, condition and damage increased
Lute value and weight decreased, max damaged and condition slightly increased
Named lute damage increased
Drums of life healing increased by 25%
Drums of war fatigue increased by 20%

**Inquisition**
Begins with Holy water and a wolfsbane necklace
Holy water is now craftable
Prayer of faith buffed to 20% of resolve
Prayer of life bug
Holy flame also applies holy water effect to enemies
Sanctified effect buffed to 4 turns
Consecrated effect buffed to 4 turns

**Druid**
Begins with wolfs bane necklace to stop transformations
Fixes druid not being able to unlock some perks
Fixes backwards transformations
Fixes boar change images
Fixes eenemies not dying while transformed
Fixes AI issues while transforming
Fixes random transformation
Fixes not getting perks

**Fixes**
Chance for certain backgrounds to be infected when hired
It is possible for certain infections to spread through your company via an event
Fixes missing image from wolfsbane item
Starting resource caps reduced
Executioner now works with "debilitated"

Transformed enemies no longer moonwalk
Fixes capitalization error in chosen enemies causing them to not die
Fixes boar ai not using the boar gore skill
Fixes problem with assigning random infection
Fixes thrall lycanthropy ai causing crash
Can no longer cast tree transform multiple times
String no longer gets cloned which causes crash
Fixes druids not getting the Transformation Infections in the right place causing crashes
AI no longer gets reset at end of turn for your brother even if they have perks to prevent it
Taking the new transformation perks no longer bugs out: "Surpress Urges", "Control Instincts", "Master Anger"
Fixes the rat beast-contract not working
Fixes bear bite tooltip index heal not existing
Fixes boar transform active ability not existing

14.0.0.18b
**Changes**
Relationships removed as campaign option (will return in the future)
Theriantropy added as a new campaign option.
Therianthropic infection chances reduced to 10% from 25%

**Fixes**
Wolfsbane necklace can now be unequipped
Fixes some spelling and capitalization on the Wolfsbane necklace's effect
Misclicking the bush doesn't crash to desktop when you use harvest bush skill
Fixes uncommon error with transforms crashing
Fixes Vermin Ending of roaming beast contract
Fixes loading of save game when player has warlock perks selected (maxMedicine issues)

15.0.0.0
Looking for some brave beta testers. This is a playable build with 1.4.0.35 version.
This _DOES NOT_ have any Legends content fully integrated with the new DLC content (we are working hard on those parts).
To allow us to continue adding in and integrating the new content we are looking for people to help look for
any major issues (crashes or errors in the log files)
Please do not play this and expect things to work flawlessly.
Do not tell me that the southern armors are not layered, or X skill or X perk isn't balanced, etc...
To REPEAT! Looking for crashes or any errors in log files.

https://drive.google.com/file/d/136wvQKhe-u6H6VQHsaQJ66cVszzwu9Oy/view?usp=sharing

15.0.0.5 Sand Storm
**Requires ALL DLC and build 1.4.0.41 of BB**

This is our first general test build release of the blazing sands DLC support for Legends Mod. Please expect this build to have instabilities. There's lots of balance and work to do still (We haven't started work on the retinue system, so it is still vanilla - this WILL change, we have plans...), but hopefully this build will let you all play with Legends with the new DLC content.

**Layered Helmets**
Made up of under layer, helmet, faceplate and decoration
Over 750 variants to play with
Balance is still being worked on

**Layered Southern armor**
all the new armors split into layers
Many existing armors gain new colour pallets
dozens of alignment issues fixed
Brings the number of layer variants to over 800

**Attacking Settlements**
It is now possible to attack human settlements
As legion you can take over human settlements, turning them undead
If allied with an enemy faction you can enter their locations to trade
Still in early development, a lot of balance and art work needed.

**gender changes**
There are now three gender start options, vanilla, defined backgrounds or gender equality
Gladiators can be women
Gladiators gain perk trees for polearm, swords, throwing, daggers, heavy armor and nets
Gladiator events are gender neutral,
Slavers and slaves can be women
The player no longer tell penis jokes to sword eaters
Belly dancers are now more feminine
When fighting about cultural differences, the company fights over marriage instead of women

**Weapons**
New Named Axe and Named Great Axe Variants
Brand new Named Heavy Mace for southern regions

**Trade Goods**
New gold, iron and tin ingots trade items
Gold mine locations will now have chance to spawn on mining villages.

**World Economy**
Selling trade goods to a settlement will now directly increase that settlements wealth rating.
World Economy for city states - unlike northern settlements, ciy states can continue to grow their locations indefinitly.

**Other changes**
Adds southern females
Adds dozens of variants to nomad camp objects ( no more repeating carpets)
Arena spectators can be female
Lich drops legends scrolls
Increases the number of tactical sand tiles from 3 to 28
Adds 2000+ new character names

**fixes**
legends camp tactical objects showing up instead of DLC objects
inventor icon showing up on gladiators
Adds a background for camping in the desert
Tumble no longer makes Lunge cost 0ap, and also correctly reduces fat if you have both perks.
Unpredictable bros no longer go against their nature & become predictable.

## 15.0.0.9

**Fixes**
Fixes mispelled background causing infinite load time on random character starts (mwah)
Fixes ancient armor drop in treasure event (mwah)
Fixes summoning of zombies for necromancer (mwah)
Fixes rare crash with Nacho's swallow skill (mwah)
Fixes some enemies causing infinite loading screens when they have named helmet or armor (mwah)
Fixes armoursmith spawning non-layered armor upgrades, e.g. leather shoulderguards, while armor layers are on (mwah)
Legion now starts hostile to southern cities (mwah)
Fixes infinite loading screen with nomad zombies (mwah)
Hopefully fixes bleeding issue for dead brothers (mwah)
Fixes crash when AI uses Ignite skill
Adds some missing skill icons and inventory icons

15.0.0.10

**Fixes**
Fixes error with cravan guards skill checks on legendary difficulty
Fixes the backpacks not correclty updating stash size when unequipping
Fixes missing armor images
Adds nomad sling to legend sling specialist perks
Fixes legend food items crash on events and inventory access
Fixes crashes when AI tries to use buckler_bash
DLC craftable items are displayed when all crafting items visible is enabled - They will still not be craftable if there is a retinue requirement for them though!
Fixes numerous blueprint tooltip issues

15.0.0.11 smashing politely

Updates to BB 1.4.0.42
Walls, graves, furniture, southern trees an, rocks and bushes , can now be smashed with harvest skills
Supplies on the battlefield can be smashed for a small chance at finding goods

Fixes:
Pets are immune to disarm
Fixes southern armor, shields and banners going invisible when runed
Improves intensive training description, Ffixes stats on southern mail
Fixes mispelled background causing infinite load time on random character starts (mwah)
Fixes ancient armor drop in treasure event (mwah)
Possibly fixes summoning of zombies for necromancer (mwah)
Fixes other, possibly related zombie bugs (mwah)
Possibly fixes rare crash with Nacho's swallow skill (mwah)
Fixes some enemies causing infinite loading screens when they have named helmet or armor (mwah)
Fixes armoursmith spawning non-layered armor upgrades, e.g. leather shoulderguards, while armor layers are on (mwah)
Legion now starts hostile to southern cities (mwah)
Fixes infinite loading screen with nomad zombies (mwah)
spearwaller reduces AP by 25% rather than setting to 3 (salty)
Heavy trait precludes light (salty)

15.0.0.12

Updates to BB 1.4.0.43

**Fixes**
Bandit Warlords can have named helmets again (typo where helmets were accidentally treated as body armor)
Drums of Life changes: Can't heal people above max HP, now always heals people below max HP, doesn't rely on people being fatigued.
Hopefully fixes bleeding issue for dead brothers (mwah)
High Tier Zombie from Necromancer skill spawns with armor now
Spelling/grammer fixes
Weiderganger favored enemy now signifies Fallen Heroes rather than Weiderganger Champion
Player character can't be selected for the lawmen after a criminal event
Second wind can only proc in batte now instead of out of battle
Demon Alp AI tweak to not just crash
Fixes problem with upgraded gatherer's tent
You don't have a higher chance of dying when you have high chance of surviving with injury. (Big thanks to Surrealistik)
Fixes rare healer building bug that didn't cause crashes
Should fix repairs not working in town
Should fix transform effects crashing on combat end
Fixes Seer's aoe fire skill causing AI freezes
Fixes cart upgrade on reload
Fixes sticks not dropping from harvest wood skill
Fixes harvest tree not being able to chop sticks
Knights no longer have the 30 durability feathered hat and actually have their normal hemlets back
Fixes wolfspane check on arborthropy injuries

**Background changes**
Southern Assassin get new Dynamic perk tree. Adds scout modifiers
Belly Dancer: Get Barter modifiers
Gladiator: Get Ammo, ArmorPars, Meds, Training modifiers
Manhunter: Get Barter and Injury modifiers
Nomad: Gets new Dynamic perk tree. Adds Ammo and Scout and Terrain movement modifiers.

15.0.0.14

Update to BB 1.4.0.44

**Fixes**
Fixes serpent skin armor upgrade
Fixes vanilla armor attatchments (e.g. leather shoulderguards) from spawning with armor layer system on
More fixes to demon alp ai
Should prevent the buckler bandits from freezing the game (Massive thanks to Proman)
Removes bear form from berserker
Should fix end of combat wardog causing freezes
Fixes shoot stake error
Fixes debilitate tooltip to correctly read 75% damage total vs 50% damage total
Should fix rare crash on killing an enemy with smite skill
Fixes supplies on southern maps not being attackable
Piercing shot and bolt tooltip grammar
Piercing shot and bolt don't hit something behind target if the main shot misses
Weiderganger's bite applies poison with the same rules as spider poison (min of 6 damage to hitpoints)
Fixes gruesome feast error
Fixes fire pot for seer
Fixes barbarian madman spawning without armor
Should fix miasma skill
Fixes some of the noble scenario starting items back to previous (& intended) items
Minor tweak to beast spawns : Serpents resource-per-unit upped along with Ifrits. (e.g. where you'd previously see 20 serpents you'd now see 16)
15.0.0.4

**Fixes**

Fixed Brawny incorrect value on some layers and helmets. (Thanks Leonion)
Updated description of Bloody harvest to specify "All melee attacks"
fix hollenhound curse neglecting resilience
fix missing non-layered alp helmet
fix champion behemoths ai and champion sets
Adds southern enemy classes to favorite enemy perks
fixes noble fencer spawn crash on legendary difficulty.

Fixes the decoded scrolls [the recipe historians are part of] not saving what they are when the game reloads and just becoming useless
Adds how many scrolls a character can use to each scroll's tooltip
Fixes the EXP Reward DISPLAY (doesn't change the actual given amount) at the end of some contracts (caravan, delivery, etc)
[These numbers are a percentage of the gold reward multiplied by .85: Deliver Item/Money: 25% , Escort Caravan: 50% , Discover Location: 10%]
Should fix smite skill rarely crashing game when killing an enemy at the very end of the round

Bounty hunter now actually gives money for killing an enemy champion
Possibly fixes AI units semi-randomly not having Zones of Control [being able to shoot bows next to them, can't shoot by dead body/air, etc]
Multiple typos, notably Donkey background correctly displays given stash/etc modifiers & Prayer of faith perk description correctly states it gives +20% bonus vs +10% bonus
Fixes the specialist perks for Knives to work with Qatal Dagger

15.0.0.15

**Changes**
Updated to BB 1.4.0.45 (Poss)
Rebalance civilian enemies to give more XP and to have less HP (wuxiangjinxing)
Beggar origin avatar can gain stats and perks by defeating enemies (wuxiangjinxing)
Add some new traits (Von & wuxiangjinxing)

**Fixes**
Fixes the decoded scrolls [the recipe historians are part of] not saving what they are when the game reloads and just becoming useless (mwah)
Adds how many scrolls a character can use to each scroll's tooltip (mwah)
Fixes the EXP Reward DISPLAY (doesn't change the actual given amount) at the end of some contracts (caravan, delivery, etc) (mwah)
[These numbers are a percentage of the gold reward multiplied by .85: Deliver Item/Money: 25% , Escort Caravan: 50% , Discover Location: 10%]
Fixed Brawny incorrect value on some layers and helmets. (Thanks Leonion)
Updated description of Bloody harvest to specify "All melee attacks"
fix hollenhound curse neglecting resilience
fix missing non-layered alp helmet
fix champion behemoths ai and champion sets
Adds southern enemy classes to favorite enemy perks
fixes noble fencer spawn crash on legendary difficulty.
Should fix smite skill rarely crashing game when killing an enemy at the very end of the round (mwah)
Fix misplaced image when using spearwall with a swordstaff (Leonion)
Fix smite skill not checking if target is dying to apply staggered effect (mwah)
Fix for modifiers not being recalculated on time (Leonion)
Fix balance not getting updated when removing body armor (wuxiangjinxing)
Fix some skills not working due to not getting factions correctly (Leonion)
Fix special ammos not working correctly (Leonion)
Only necromancers can use the special effects of grisly scythes (wuxiangjinxing)
Fix push-advantage not counting new debuff introduced in Legend (grobocop)
Fix tumble incorrectly reducing AP (wuxiangjinxing)
Add desert and oasis terrain speed modifier (wuxiangjinxing)
Fix double-strike not getting removed correctly (Leonion)
Fix various problems related to repairing (wuxiangjinxing)
Fix grammar and unclear codes for the 'curse of year' skill (wuxiangjinxing)
Fix mutual skeleton/zombie on the same character (wuxiangjinxing)
Fix some named weapons not counted as named (grobocop)
Fix incorrect codes in albedo, nigredo and citrinitas (wuxiangjinxing)
Fix darkvul armor not correctly generated (wuxiangjinxing)
Fix some incorrect codes in the tame-white-wolf event (Leonion)
Fix knife-specialist not working for qatal dagger (wuxiangjinxing)
Fix FOM not working properly with 0 fatigue (wuxiangjinxing)
Remove non-existing skills from AI definitions (grobocop)
Replace some icon place-holders (Von)
Bounty hunter now actually gives money for killing an enemy champion
Possibly fixes AI units semi-randomly not having Zones of Control [being able to shoot bows next to them, can't shoot by dead body/air, etc]
Multiple typos, notably Donkey background correctly displays given stash/etc modifiers & Prayer of faith perk description correctly states it gives +20% bonus vs +10% bonus
Fixes the specialist perks for Knives to work with Qatal Dagger
Cannibal recruitment text updated
Sisterhood scenario event text updated
Replace some icon place-holders (Von)

15.0.0.16b

**Changes**
Updated to BB 1.4.0.46

**Big Fixes/Tweaks**
Some missing helmets (oops)
Game pauses on new campaign again
Zombie resurrection no longer causes them to be untargetable (mwah fixed it but also caused it...)
Fixes saves failing with some retinue members, namely Lookout
-> As a note, this doesn't necessarily fix in game errors with retinue members, just loading saves
Fixes variance of Dynamic spawn lists when troop cost is equal (Thanks to Proman for pointing this out)
Should no longer see non layered named armors
No longer lose items randomly for having bags or retinue carts (Thanks Leonion)

**Small Fixes/Tweaks**
Female gambler no longer referred to as an "Adventurous Lady"
Halberd smite causing crashes
Wind Up causing crashes
Dog accessory crashing game when character dies with his dog out
Vengeance active/effect doesn't remove itself when attacked a second time ; properly checks to not stack by accident which could cause rare crash
Southern assassin is now considered an outlaw background
Prayer of Hope effect/skill name fixed ; perk description updated to indicate 20%
Cultist's specialist hood/armor skills tweaked to give bonuses after all other perks have gone ; should now work with things like fort. mind consistently rather than sometimes working and sometimes not
the Hide skill now displays the amount of rounds the character will be hidden in the active skill & turns remaining in the effect icon that's applied
Backgrounds no longer spawn with mixed southern/northern heads/bodies
Skin Ghoul Event Icon now exists but it's technically a dead icon for what should be alive
Tabard Icons now show up (Thanks Leo)
Rich Cloaks now aren't randomly invisible (Also thanks Leo)

**Spelling/Typos**
White Wolf Contract
Southerner Favoured Enemy Description
Hold out Perk signifies +6 hp again
Fixes War Chant + Drums of Life tooltips ; each giving 5 fatigue and 4 hp respectively
Cannibal Event tubles to tumbles

**Spelling/Writing**
Troupe Scenario Event (Thanks Luft)

15.0.0.17

**Fixes/Tweaks**
Mercenary Favorite Enemy no longer errors out after you kill a ranged mercenary
Favoured Enemy skills hide when in combat and there is no enemy of that type (e.g. a fight vs Nomads doesn't display Direwolf anymore)
-> These still all show up on the main inventory/character screen
Scrolls don't error the game out when trying to load then
Vampires no longer crash the game when loading into a fight with them
Magic Missile Perk icon fixed

15.0.0.18

**Helmet Layers**
Enabled Baby :sunglasses:

FEEDBACK WANTED FOR HELMET LAYERS!
Weight Alignment, Balance Tweaks, Enemy X should get layer Y in its pool, etc

**Art, Big thanks again to Von Krolock**
Adds 2 new gender-neutral hair styles to the pool
-> 1 is Kinda like long dreads while the other is a mane

Adds 1 new male beard
-> Although.. There aren't female beards

Improves southern & northern female heads
Improves some hairs

**Fixes/Tweaks**
Hunter Camp Building no longer errors out when it fails to create "Dried Fruit" and "Cured Venison" food items
Fixes freeze when white direwolf pet dies
Redback Spider + Hexen Leader Cloak layers have icons/brushes again (Thanks Leo)
Nets now properly use net casting mastery & net mastery
Fixes corrupt saves when saving a new campaign before unpausing

=======

15.0.0.19
https://drive.google.com/file/d/1iSV9jTJ3u8yJYPmmqhW-2VSeUteZyD0R/view?usp=sharing

Helmet layer balacning is still WIP, continuing to balance...

**Fixes/Tweaks**
Should fix helmets showing up backwards on the following:

- Orcs
- Goblins
- Necrosavans
- Armored Unholds
  Vampires no longer missing vanity sprites
  Fixes failure to enter town
  Fixes some vanity layers not spawning
  Locations shouldn't randomly spawn non layered famed helmets
  Loading into sunken library doesn't freeze now
  Fixes weapons brush being too large (causing color squares of death)
  Tweaks to Faster AI to hopefully prevent the faster AI crashes
  Fixes Cultist Hood perk not working with layered armor

**Helmet Layer Balance Changes**
[Durability, Fatigue, Vision]

Nasal Helm: [50, -2, 0] from [50, -2, -1]
Flat Top Helm: [70, -3, -1] from [70, -3, -2]
Chain Mail Hood: [60, -3, 0] from [65, -3, 0]
Mail Coif: [80, -5, 0] from [80, -4, -1]
Full Mail Coif: [90, -6, 0] from [90, -6, -1]
Southern Mail Hood: [85, -5, 0] from [80, -5, -1]
Chain Attatchment: [40, -3, 0] from [40, -3, -1]
Barbute: [110, -3, -1] from [110, -3, -2]
Faceplates (All): -1 vision [from -2]
EXCEPT Full Faceplate -> -2 vision [from -3]
Eyemask: [35, -2, 0] from [35, -3, -2]
Basinet: [130, -7, -1] from [130, -7, -2]
Cultist Hood: [50, -3, -1] from [65, -3, -1]
Cloth Sack: [20, 0, -1] from [80, -4, 0]
Sallet: [110, -5, 0] from [185, -9, -1]
+More

15.0.0.20 Mummy's Free

**New Legendary Location - Mastaba**
Far out in the desert lies an ancient Mastaba, in its dry depths lie the desicated corpses of the embalmed
Art by Von Krolock, Writing by Luft
**New Enemies - The Embalmed**
These undead have laid still for millenia and those who disturb them shall suffer their curse
When they die, they curse any of your troops within 2 tiles for the rest of the battle.
The curse stacks, and causes you to take 20% more damage per stack
The embalmed have:

- four different variants
- roman gladius and egyptian fan axe
- 6 helmet layers, 2 shields and 4 armors

**New Origin - Escaped Slaves**
Integrates Sato's escaped slaves mod
Start with five escapped slaves. More will seek out your conmpany, and you can rescue them after battles
Your escaped slaves gain +1 resolve, attack and defense for each other escaped slave in battle
Good relations decay 15% faster and bad relations recover 15% slower
Start hostile to the city state you escaped from, and be ambushed by a new enemy type, the Manhunters
New art for escaped slave events by Dwarf

**Slave changes**
Slaves now grant carrying bonuses,a slight salvage bonus and movement bonus in desert, farmland and mountains.
Slaves are gauranteed perks for fists, hammers, axes slings and light armor .
Barbarian slaves have the perks of barbarians
Runaway harem can now join the escaped slaves or sisterhood.

**Gender equality**
Female backgrounds - with gender equality enambled womean can now be criples, gamblers, raiders, houndmasters, hunters and ratcatcher. Text updated for several backgrounds.
Female bodies - There are now six total versions of female bodies. Three each of southern and normal in thin, fit and thick (von krolock)

**New Hats**
All faceplates rebalanced with half as much durability, as well as much lower fatigue and vision penalties
a dozen faceplate layers added to spawnpools for knights, and at armorsmiths near blast furnaces.
four noble hats added to the spawnpool for nobles, adventurous nobkles and at markets near dye makers
two southern noble hats added to viziers and southern peddlers
jewelry - There is now a variety of southern jewelry, with several kinds of veils, headresses and earings. These are found on female southerners and in southern markets Art by Von Krolock

**Retinue Changes**
Retinue now requires specific backgrounds and perks. Gold cost halved

Agent = eunuch, messenger or assassin + allied town
Alchemist = Taxidermist, Herbalist or Druid + 10 crafting
Blacksmith = "Field Repairs Perk" Blacksmith, Ironmonger, Crusader
Bounty Hunter = Witch Hunter, Beast Slayer, Manhunter + 1 famed item
Brigand = Barbarian, Raider, Deserter
Catographer = Historian, Adventurous Noble, Philosopher + 1 legendary location
Cook = "Camp Cook perk" Baker, Fishwife, Butcher
Drill Seargent = Retired Soldier, Gladiator, Swordmaster or Sellsword with injury
Lookout = "lookout perk" Nomad, Thief, Poacher
Minstrel = "Entice perk" Minstrel, Troubadour, Juggler
Negotiator = "pacifist perk" Widow, Inventor, tailor
Paymaster = "paymaster perk" Peddler, Servant, Eunuch
Quartermaster = "skillfull stacking perk" donkey, vagabond, Miller
Recruiter = "inspiring presence perk" cultists, pimps retired soldiers
Scavenger = beggar, cripple, refugee slave
Scout = Hunter, wildman, lumberjack, ranger
Surgeon = "Field triage perk" Monk, Nun, Maid
Trader = Caravan Hand. Peddler, trader + trade requirement

**Armor Tweaks**
Name: [v19 Fatigue] -> [v20 Fatigue]
Short Faceplate: [-5] -> [-6]
Long Faceplate: [-5] -> [-6]
Winged Faceplate: [-6] -> [-7]
Snub Nose Faceplate: [-6] -> [-7]
Slitted Snub Faceplate: [-6] -> [-8]
Sharp Faceplate: [-7] -> [-8]
Facemask: [-7] -> [-9]
Pointed Faceplate: [-7] -> [-9]
Slit Pointed Faceplate: [-7] -> [-9]
Full Faceplate: [-9] -> [-12]
Flat Top Face Plate: [-4] -> [-12]
Southern Conic: [-5] -> [-10]
Southern Peaked Helmet: [-4] -> [-12]

**New Armors to Enemies**
From fashion-show added:
Few barbarian armors & southern armors by Kamy

**Fixes/Tweaks**

Actually fixes armored unholds' helmets
Hedge Knights no longer have vanilla helmets when playing on layered system
Arena contracts that give euqipment should give layered equipment now
Named helmet layers now randomize their values
Entice skill requires the correct staff mastery now, rather than polearm
Bandit Leaders correctly can roll named helmets
Veteran level recruits (12+) don't spawn with too many perk points now
Were-monsters shouldn't have hair/beards anymore when transformed
Fixed alignment on gobo wolfrider helmets
Fixes camp having low res ground in desert environments
Updates skeleton gladiator AI and stats
Southern beasts cont toward favoured enemy perks, hyenas with direwolves, serpents with lindwurms and golems with schrats.
"Southern-based" armor to barbarian reavers by Kamy

Fixes tent sell-price determining for Fletching & Gathering tent
Bags and belts tooltip fix
Shield's knock back skill can no longer reach 1 fatigue cost
Fixes vengeance similar to double strike, no longer disappears after enemy misses
Trances such as Read Omens & Scry no longer require a full turn duration
Scry now gives the vision effect when used and the beginning of every turn channeled (can now be toggled off to simulate the same as a regular Bird item)
Read omens now can stack with multiple users & won't screw up when you try to channel it with two separate characters & end both trances
Some champion barbs no longer have non-layered helmets + armors
Violent Decomposition shouldn't crash when exploding anymore
_Maybe_ fixes Krakens that spawn out in the wild
Fixes slaughterer tooltip
roots only affects one tile
Fixes double jester hat showing up in tooltips
Fixes mountain helmet layer
Fixes transform-into-boar active
Should fix characters instantly fleeing from battle on therianthropy transform (This won't stop them from running to the edge of the map)
Fixes infinite repair/salvage of helmets granting/taking unlimited tools

**Art**
Improves 2 of the heads already added by the mod
Adds 2 new facial tattoos & 2 new body tattoos
Updates female bodies
Updates were-Boar/Bear/Wolf heads and bodies
New icons for traits: Ambitious, Light

**Slingstaff Changes**
Raw stats of slingstaff: 35-45 dmg, 75% armpen, 110% armor damage (nomad sling - 35-50/35%/60% for 4 AP, old pre-nerf slingstaff 45-60/80%/150% for 8 AP)
"Heavy rocks" increases damage of "Sling Heavy Stone" by 15-30 but increases AP cost by 1 and FAT cost by 4, has no effect on slingstaff bash.
"Slinger's spins" increases armor damage of "Sling Heavy Stone" by 50% but increases AP cost by 1 and FAT cost by 4, has no effect on slingstaff bash.
Fully buffed with minor perks Sling Heavy Stone pre-nerf: 49-72/80%/188% for 8 AP, now: 50-75/75%/165% for 7 AP, unbuffed 70-90/75%/110% for 10 AP (5\*2).

15.0.0.21

**Changes**
retinue tweaks to have more lowborns. and outlaws
Widows can be an agent
Militia can be a drill sergeant
Houndmaster can be bounty hunter
ironmonger is now lowborn
fishwife is lowborn
Peaceful perk now called "peaceable", grants 20 resolve and 5% experience gain in exchange for -20 melee and ranged skill
Peaceful trait now grants +10 resolve and -5 melee skill
Pacifist perk now grants +10% resolve, does not count toward scaling Grows unhappy if in commbat more than once a week,
Assasin, wildlings and druid are now ranger recruits
Crucified crusader is a crusader recruit
Housemaid is lowborn
Assassin commander is a combat background
Mason is now educated and intelligent, instead of fast
All traits are now gender neutral
Raiders and Veterans now have a chance to spawn with infantry axe
Adds new names for settlements (Luft)

**Weapons**
New named Infantry Axe (@GRIBABAS)
New named Parrying dagger (@GRIBABAS)
New named Shovel (@GRIBABAS)
New named Noble sword variant (@GRIBABAS)
New named Great sword variant (@GRIBABAS)
New hammer graphics (@GRIBABAS)
New sickle graphics (@GRIBABAS)

**Noble scenario**
Noble commander is now a drunkard with low hitpoints and poor armor
Each of the company has background text, updated helms and traits
Can recruit in the drunken noble event

**Sato's escaped salve scenario**
Manhunter equipment got another pass
Manhunter ambush scaling should be a little easier earlier on and scale better later on
Manhunter champions are a thing
The "visit every settlement" ambition is removed from the pool for the origin
You can no longer start with negative money

**Armor Tweaks**
Adds Enclave's Armor mod into Legends (added to layer system aswell)
Added rune layers for helmets (similiar to rune system on armors)
Helmet layers now have a visual for named layer
Rebalance all barbarian helmet layers (+ adds a few new layers)
Rebalance all orc and goblin helmet layers (+ adds a few new layers)
Adds in a few dozen new names for named weapons and armors (Thanks to our local skin ghoul mascot)

**Enemy Tweaks**
Adds a _very_ low chance for peasant butchers to be champions, based roughly on Bubblelord's post here: https://discord.com/channels/547043336465154049/784023165382426664/788395515846590484
Rabble Poachers now start behind enemy units, the same as regular Poachers. (As opposed to in the same row as Thugs/Rabble)

**Fixes**
Fixes manhunter fight event as escaped indebted (both the load in and them being shirtless)
Fixes Houndmaster background spawn
Fixes sato destroyed caravan event giving nonlayered armor
Fixes executioner fights not loading in
Fixes arena contract dropping an item with a named layer and not named base not giving the item
Fixes buckler bash and tower shield fortify from reaching a limit of 0 fatigue cost
Fixes some retinue follower requirements being wrong
Fixes perks going off screen. Bumped to the next perk level.
Fixes camp repair and salvage infinite bugs
Updates Faster Mod to fix reported faster mod crashes

15.0.0.22

**Changes**
Slaves are now gauranteed perks for cleavers and flails instead of hammers and axes, to reflect their intimate experience on the receiving end of chains and whips
Named Legend Warhammers should spawn now
More weapon spawn varieties for Bandit Leaders, Bandit Raiders, Bandit Thuds, Bandit Veterans, Bandit Warlords, Zombie Knights, Bounty Hunters, Gladiators, Hedge Knights, Knights, Mercenairies, Swordmasters

**Fixes**
Scenarios now work again
Fixes the "Veteran/ranged manhunter" from causing errors when it spawns with a named armor
Fixes the difficulty level of Sato's manhunter enemy parties
Fixes the gladius icon
Fixes peaceable tooltip
Fixes rare missing wide cloth helmet bug
Some more tweaks to faster mod to catch potential crashes

**Weapons**
Added two new named halberd variants
Added a named longsword
Added a named sword variant
Added two new estoc variants (@GRIBABAS)
Added new Footmans Axe named and regular variants (@GRIBABAS)
Replaced legend flail art (@GRIBABAS)
Added new named Gladius (@GRIBABAS)
Added a named voulge variant

**Armor Tweaks**
Added milanese plate armor variant
Added layered version of enclave's great helm and venitian bascinet
Added armet visor, great bascinet visor, venitian bascinet visor
Most helm vanity layers changed to have lower durability, cost and fatigue. No more heavy protective feather, or 200 gold straw hats. This in turn lowers the defense of some enemies and the cost of some rescruits
Added Italo-norman helm

15.0.0.23 The Grand Tournament

**New legendary location**
The Grand Tournament is an exclusive location only accessible when you have at least three mercenaries who have become arena veterans.
There are three events in the tournament. Grand Melee, Gauntlet and Show Match.
In all three modes you fight as many battles in a row as you can, without limit.
each battle the prize will double and the difficulty will gradually increase exponentially.
The tournament map is procedurally generated from terrain of all kinds
The rules of the Grand Melee are:

- The prize begins at 1000 gold,
- You fight procedurally generated parties made up of both humans and beasts of all kinds
- You get to keep the loot from each battle
  The Gauntlet :
  The prize begins at 500 gold
  you fight procedural parties made up of all human enemies
  Show matches:
  Prize begins at 100 gold
  You fight against set parties of your own choosing

**Adventuring Party**
Undoes some of the previous nerfs to background stat ranges, though the backgrounds also cost more. This also affects these characters when hired in other scenarios

- Berserker has more bravery and defense, other stats are more consistently high, but with lower peak values. Has better armor and helmet. No longer loyal. bastard sword instead of orc flail. Cost increased to 35/3500.
- Crusader hitpoints and ranged defence increased, initiative decreased. cost increased.
- Seer stamina, melee, defense all made a bit better. peak init decreased. starts at level 2, cost increased.
- Assassin has the proper assassin perks, and increased stats. cost increased
  Each character now comes traits that reflect their background story.
- berserker is mad and has a deathwish
- assassin is agressive and unpredicatable
- crusader is superstitious and an undead killer
- seer is bright and light
- noble is cocky and a weasle. no longer a drunkard in party, thought still drunk in noble scenario
- ranger is a pragmatic and a sureshot.

**Assassin**
commander stats increased. to avoid negative stats.
Recruits have the entire knife perk group, not just hidden.
Knife perk group now grants assassinate perk rather than untouchable, which is still granted by the devious group.
Assassinate perk now only grants +50% damage while hidden. Though it grants another 50% if used by an assassin background and another 50% if used by the commander.

**Druid**
Druids no longer have transform skills, instead they have healing and debuff abilities
Scenario begins with a therianthropic potion that lets you inflict a random therianthropic injury on one person
Commander perk tree reworked to give a good option at each level for four build directions, heal, debuff, unarmed and staff

**Therianthropy**
Transformation changes:
*Bear grants +200% health, +50% melee defense. Its abilities damage still scale with health and initiative
*Boar grants +100% Stamina, and fatigue recovery +100% hitpoints and +25% Resolve. Gore now scales with health and initiative
*Wolf grants +100% health and melee defense, movement costs are decreased by 1 per tile and mvoement fatigue costs are decreased
*Rat grants 3 action points, poisoned bites, and 25 melee defense while retreating. it also inflicts -50% Resolve

Taking the perks to control your transformation now gradually grants the ability to use some items

- bears can use a bag once they Master Anger
- boars can use their bag at Control Instincts and use a mainhand weapon at Master Anger
- wolves can use their bag at Surpress Urges, mainhand at Control Instincts and offhand at Master Anger
- rats can use their bag at Surpress Urges, mainhand and offhand at Control Instincts and armor at Master Anger
  Tooltips for each injury updated to explain the injury a bit better.
  Barbarian champions can no longer turn into schrats, there should be no way to get this ability now.

**Changes**
Devious perk group now grants untouchable
Huge changed from +10% damage to melee, to +5% damage to both melee and ranged. reduction to defenses remains
Pragmatic changed from +10% melee skill and -10% chance to hit head, to +5% to both melee and ranged skill, and -20 chance to hit head.
Sureshot changed from +5 ranged still to +10% ranged damage and -5 ranged defense
Drunkard event - you can now try to talk the drunkard out of their addiction, it has a low chance
Adds southern backgrounds to random party
Coven leaders can have southern beasts
Mummies can spawn in the Undead Crises
Bandit Raiders always have a hat
Militia Veterans no longer spawn naked
Adds named Goedendag variant
Reduced the spawn of Tier 3 Nachos - they should spawn later and in smaller quantities

**Fixes**
Transformations no longer get beards on death, instead they revert to human
Swordmasters no longer drop unlayered helmets
Fixes a slew of retinue followers not being able to properly find backgrounds
fixes incorrectly applied traits on noble servant

**Armor Tweaks**
Added three named helms (named bascinet, named kettle helm, named barbute)
Fixed kettle helms giving too much armor in the early game
Goblin chain helm and spike helm values swapped
Straw hat vanity layer buffed to 5 durability
Adds low and high variants to flat tops, nordic, norman and kettle helms to mimic vanilla armor variabilitiy by unit type. These will reduce the average head armor of zombies, footmen, militia . Inceases average armor on bandit raiders, veterans and warlords, swordmasters and halberdiers
Added Wallace Sallet, with a named variant (painted version)

15.0.0.24

**New Scenarios**
Adds @BobPenguin Mage Scenario submod

- Evoker now also uses a subset of the mage attack skills
- Burning hands balanced around fire lance

**New Permanent Injuries**
Burned

- 10% reduction to Melee+Ranged Attack+Defend skills
- Reduces enemy resolve by 15
  Scarred
- 10% reduction to hitpoints and fatigue
- 75% chance to survive if struck down by non fatal blow

**Changes**
Adds Taro's Turn It In mod, so you can turn in most noble quests ast any of their settlements
Adds a couple of LeVilainJoueur's tweaks

- Night Owl halves the effect of night on ranged skill and defense
- tiny changed to 10% to be in line with Huge
- Nine lives also grants a 1/9 chance to survive with an injury

Unarmed:
*Unarmed mastery now reduces the AP of hand to hand, grapple and kick . It no longer increases teh hit chance of hand to hand
*Sprint now lets you move quickly across 4 tiles , does not work on rough ground or across zone of control
Assassins
\*Assassin commander now has grapple and choke

- Southern assassins are now called Hashassins and now have correctly assassinate and untouchable. They are agile knife specialists.
- Northern assassin are now Fit, Large, Calm and vicious, and unarmed specialists. They can now be recruited from mountain forts in the north
  Battle standards
- Pitchfork skills secondary effect now affect the battle standard
- Inspiring presence now adds 10 damage when wielding the battle standard, backfire chance reduced to 0.04% per point under 100 resolve

**Fixes**
Favoured perks for southerners and nomads now work. Nomad is on manhunter and crucified crusader. southerners is on nomads, thieves and slaves
Assassin scenario no longer creates cultists
Crucified crusader and crusader have a dynamic perk tree set
Crusader no longer has the evoker traits in adventuring party
Crusaders have fortified mind and mind over body
Fixed Scavanger Retinue not being unlocked by all beggar, cripple, refugee and salve backgrounds
Fixes drums of war/life icons not showing
Alphabetize company origin starts
Fixes hair and beard clipping issues on some helms
Swordmaster crash due to omail
Fixed Drunk Nobleman event
Fixed sureshot trait tooltip
Cleans up many blurry helmet images
Items spawn correctly in druid scenario
Fixes missing kettle and flat top helmet errors
Fix error in boar_gore tooltips
Shank price reduced

https://drive.google.com/file/d/1iPGmM1_fWtMzW7PHSsXsbERxMQIWHZ5x/view?usp=sharing

15.0.0.24a

**Fixes**
Fixes Vala warden not working for non-Vala summoners
Fixes errors loading enclave helmets
Fixes named and legendary item checks for ambitions
Fixes error on entering Grand tournament with Veterans in group
Fixes error with Mage's magic missle and Circle of protection crashing.
Fixes Knowledge potion remaining after 3 battles

**Changes**
Runed items now have a glow around border instead of item (experimenting here, feedback welcome)

**Armor Tweaks**
Added new plate armor "Krastenbrust style"
Changed values for certain helms to balance out some stats

**IMPORTANT**: PLease remove any temporary patches you have from previous versions, thank you!
**Download**: https://drive.google.com/file/d/1h5wWVv36L_0JNTNI3MimY8Ydg98dRyjN/view?usp=sharing
**To Install**: Simply drag and drop this file to your data folder, please do not unzip this file!

15.0.0.25 MMA masters

**Therianthropy**
Rewrote Therianthropy code, all known crashes and visual artifacts fixed
-Known issue: if faster mod enabled, on rare occaisons enemy will go invisible after transforming, but will return next turn. (much like unhold invisible bug)
BanditVerme will not spawn if Lycanthropy is disabled.
Reduced chances of Barbarians having the infection. About 1 in 20 chance now

**Unarmed changes**
Hand to Hand scaling is now simply ((Ini + HP )/ 4). This removes the upper cap. Tooltip updated to be clearer.
Hand to hand now only scales on hp and ini if you take the Unarmed Training perk, which is in the unarmed perk tree. This means enemies no longer have unarmed unless given this perk
A new unarmed lunge perk added to unarmed tree to give more mobility to unarmed builds

**Commander changes**
Berserker tweaked to provide better options for two handed swords, beast fighting and unarmed

- Gains bags and belts, unarmed training, favoured enemy direwolves and goblins, greatsword specialisation, reach advantage, unarmed lunge, doublestrike and bloodbath
- Loses fast adaption, one handed sword specialisation, begins with much weaker weapons.
  Ranger tweaked to be more of a hunter, add dog handling, nets a shortbow perks.
- Gains Small Game, Poachers Arm, Net Repair, Net Casting Net Mastery, hair splitter, summon hound, dog whisperer, dog breeder, pack leader, dog master
- Loses Summon bear, Summon wolf, feint, gifted, fast adaption, student, relentless. begins with shortbow
  Assassin tweaked to provide better builds for dagger, unarmed and mobility.
- Gains knife fighting, prisoners rush, unarmed training, unarmed lunge, escape artist, unarmed lunge, leap, tumble, wind reader, heightened reflexes, battleflow, perfect focus, boondock blade.
- loses nine lives, underdog, prepare bleed, slaughter, rondel dagger on start. Loses swift trait, gains aggressive.
  Druid tweaked to have builds for sickle, and better crafting and combat . begins with a sickle
- Gains gatherer's cuts, harvest twists, herbcraft, potion brewer, unarmed lunge, tumble , clarity
  Noble gains barter perks and cheer on. stats tweaked to have slightly better hitpoints and rdef at the expense of stamina.

**Changes**
Lute specialisation skills now includes drums and named lutes
Instruments now use Mace bash and count as maces
Cheer on can now be used when wielding a banner
New named butcher's cleaver added, butchers skills apply to it, spawns on champion butchers
Unholds are bigger trolls and ocassionally have unhold gfs
Most mage perks have new art, soothing wind nerfed to 4 tiles
Reduces the number of infected Barbarians if Lycanthropy is enabled. (about 1 in 20 will be infected now)

Mage scenario removed pending upgrades
Evokers get their old tree back, but with missile upgrade perks
Mastaba fight rearranged to be more swarmy and not have folks stuck on poles unles they want to be
Embalmed have new weapons and armor, a wig, toga, restored ancient armors, a new kopesh, kopis and royal sword staff.
throw dirt now uses to hit chance, lasts two turns and can only be used once per fight.
Hired nomads come with throw dirt as a perk
Implements BlueyD's Freedom of Movement submod, it uses intiative instead of fatigue now
Embalmed have new weapons and armor, a wig, toga, restored ancient armors, a new kopesh, kopis and royal sword staff.
Throw dirt now uses to hit chance, lasts two turns and can only be used once per fight.
Hired nomads come with throw dirt as a perk

**resource perks**
Ammunition bindings now also increase ranged skill by 5%
Ammunition bundles now also increases ranged defense by 5%
Medicine Packages and Medicine Ingredients both increase resolve by 5%
Tools drawers and tools spares increase fatigue

**Fixes**
Knights rarely spawning with a named helmet that didn't exist
Fixes the vala warden crashes.
Updates to latest Turn it in Mod
Smashing shields now acts as it should , it was inadvertently reducing shield damage from everyone who didn't have it.
Fixes Insects swarm active skill icon
Dog whisperer applies to summoned hounds, wolves, whitewolves and bears
Wither correctly applies withered instead of debilitated, tooltip updated .
Withered now lowers a targets damage, initaitive and fatigue for 30%, reducing by 10% each turn
Wolfsbane description typo fixed
Miasma's tooltip updated to explain what it does, fatigue and AP cost increased
Summon storm's description updated to explain exactly what it does
Dark tunics no longer overlap the body
Fixes incorrect base image for beggar scenario.
Fixes armor layers not working on Cultist Penance perk
Fixes crash in historian jumped by cultist event
Fixes crashes from the BanditVerme and Barbarian Were transformations.
Increases the time delay on barbarian defend rotation to hopefully help fix faster crashes.
rats will not spawn if Lycanthropy is disabled.

**Armor Tweaks**
Added new plate armor
Tweaks to various Enclave helmets and armors stats

15.0.0.26

**Houndmaster**
Dog Handler Perk - allows houndmaster to designate a target to attack or protect for unleashed animals.

**changes**
Update mod_hooks version 19.2
Swaps perks around within perk groups to improve the light armor perk group, based on feedback
Grand tournament rounds get harder faster, based on feedback
Reduces hand to hand and unarmed lunge damage by 50%
Magic backgrounds are 10x rarer with magic enabled.
Noble Warriors, Noble Footsoldiers, blacksmiths and Arbelesters can now be recrutied from forts. they will also show up near military camps
Noble footsolders are less likely to be wearing very expensive hats

**fixes**
fixes bug in the legends implementation of Turn it In that resulted in the contract never clearing
fixes error on getting named items in arena.
fixes crashes spawing mummies.
fixes mod_faster crash when throwing axes
fixes double damage gnarled staff
Fixes sprint icon not found error
Jewelry no longer hides hair
Fixes AI not doing anything when using crusader holy flame perk
Fixes missing mummy wig preventing mastaba from loading
Fixes gravedigger perk not applying to all two handed maces

IMPORTANT: PLease remove any temporary patches you have from previous versions, thank you!
Download: https://drive.google.com/file/d/1g27rzdbG2AclEPJ1hfqroJLrSfhrEnpG/view?usp=sharing

15.0.0.27

**unarmed changes**
Hand to hand does halved damage when holding something in your offhand
Choke does halved damage if either hand is full , does +50% damage if you have unarmed training. chance to hit lowered if target has no negative status effect. Ap and fatigue cost increased
Grapple chance to hit starts at 50% now. has -25% chance if either hand is holding something. Gains +50% chance to hit if you have unarmed mastery.

**changes**
Spawning of magic backgrounds changed from attached locations to thematic settlement situations. Rarity decreased to compensate. This should make it clearer why you found the person
Heavy armor perk groups gauranteed to barbarians, caravan hands, disowned nobles, ironmongers and swordmasters. this should make it easier to find frontline troops
Increases minium view distance when camped
Cat o nine tails durabilioty increased to 30
Net Repair perk also grants +10 melee defense if holding a net in your offhand , including broken nets

**fixes**
Fixes crash on entering town with a woolspinner location
Fixes crash on entering grand tournament
Updates text on all legend hunting contracts (Thanks @SireGoodman)

https://drive.google.com/file/d/1GJrnuMTNvRL-QwrlFnoNrU9oL3DohutF/view?usp=sharing

15.0.0.27a

**Changes**
Updates trader background perk tree to match the BarterClass tree perk positions.
Troupe scenario - each starting member begins with an aitional ability unlocked.
Lute perks added back to minstrel trees
*Lute solo buffed to 20 damage
*entrancing song now grants +10 to melee skill and defense while using a musical instrument
Drums of Life, prayer of life and Drums of war both take effect immediately, but retain their delayed effect. AP and fatigue costs increased
Druid scenario has a small chance of recruiting any background, but they will be infected with therianthrop year
Entice fatigue cost reduced
Legendary difficulty perks added to bandit poachers, hyenas, sand golems and serpents

**Fixes**
Missing noble crown image.
Crash when trying to get southern slave background
Fixes magic missle not selecting on perk tree
Fixes borked up text in drunkard looses stuff event.
Player party strength correctly calculated with pacificst in party.
For milita start, each bro correctly only counts as 2/3rd for party strength.
Fixes AI control of therianthropic changes.
Fixes inivisble therianthropic change on first turn.

15.0.0.28

**New Faster Battles Option**
Old method of increasing speed of battles using faster mod has been replaced (hopefully forever fixing faster mod crashes)
*Battle speed can now be dynamically changed at any point during the battle
*Access from the Options -> Gameplay -> AI Battle Speed slider

**Fixes**
Fixes spiders not using webs
Fixes T3 Nachos not swallowing bros
Fixes crashes entering grand tournament
Fixes mummy battle crash from bad helmet item
Fixes crash from eating porridge
Dates, rice and dried lamb correctly provide benefits when eaten in battle
Tooltips updated for all consumable food and drink to explain the effect if consumed.
Companion backgrounds have appropriate perk trees for vanilla starts


**Changes**
Increases tabard and cloak spawns in shops

\*\*UNINSTALL THE REMOVE FASTER MOD patch

Download: https://drive.google.com/file/d/1G4uxDTPpnVAdp6_UunKnA_QCLu5cNQIa/view?usp=sharing


15.0.0.29

**Changes**
Vanity layer on helmets now has two slots
Double strike nerfed to 20%, only lasts until end of turn or a miss
Heavy trait renamed to Lumbering to avoid confusion with similar traits
Firm trait renamed to Firm hands
Lumberjacks have throwing instead of crossbow, so they can throw axes.  Also get light armor perks
Witch hunters have light armor perks

**Price changes**
A number of backgrounds had their prices changed to reflect the value their stats and perks provide
blacksmith hiring cost lowered and daily cost raised, in line with a hedge knight
canibal daily cost raised
herbalist hiring cost lowered, daily rate raised
ironmonger hiring cost lowered, daily cost raised
Noble warrior and foot soldier price increased, in line with a barbarian
Arbalester stats improved and price increased
Shieldmaiden price reduced

**inquisition**
reduced to three starting characters, with lower levels. They have better starting stats, traits and stars
frequency of undead contracts increased while playing this scenario
improves tooltips and fixes errors in prayer skills

**Fixes**
Tournament conversation flow when selecting enemies in show matches
Tournament map freezing on entry  due to a null error
Large parts of the tournament map being impassable forest
Unable to enter town due to _list error
Makes cult robes into layered armor
Fixes missing injured skeleton brushes
Fixes faster resetting to 1.0 on pause
Polishes and shrinks some low tier weapons
Fixes issues with Hand to Hand, Grapple and Choke (Leonin)
Fixes rare crash with healer building
Fixes rare crash on generating tournament spectator

15.0.0.30

**Changes**
Tweaked spawn rate for Noble parties (overall they are going to be a bit more dangerous)
Tweaked spwan rates for Bandits (overall they are going to be a bit more dangerous)
Tweaked spawn rates for Peasants
Increased cap of beast spawns
Fixed beast spawns not maxing out - World should have more beasts roaming and will be a bit more dangerous now.
Economic difficulty now impacts recruit frequency.
- 2x on easy
- 1.5x on normal
- 1x on hard
- 0.5x on legendary
AI will use slings a bit more intelligently, they should hit more now
Swordmasters are gauranteed light armor again

**Fixes**
fixes knockback prepared effect not finding target
fixes ratcatcher having an infection without the perks
fixes bug in turn it in with gradually disapearing selections (taro)
Fixes noble commander having 6+ stars on noble start
New trait images (von krolock)
descriptions updated for perfect focus and wither
Spelling errors fixed for female crusader and caravan hand backgrounds
Gender neutral text on starts (@SireGoodman)
Fixes Ifrits spawning 6 sibilings on death



15.0.0.30a

**Fixes**
Fixes a few scenarios from not starting
Fixes Faction Helmet and Armor not correctly being built (Thanks @Leonion)
Fixes error in prepare knockback skill
Fixes not showing prayer of hope and life effects on bros
Fixes incorrect tower shield icon dimensions
Adjusted sprites for named glaive and named sword to better fit the character
Fixes default vision radius for scout camp
Fixes ratcatcher random chance for Therianthropy
Fixed some character names.
Fixed duplicate trained group in hedgeknight, and replaced Xbow with Hammer group.
Removes duplicated trait group in hedgeknight.

**Changes**
Hedge now gets Hammer perkgroup instead of crossbow.

**Scenario Fixes**
Inquisition 1st character now doesn't get the extra stats the 2nd and 3rd characters should get
Fixes inquisition nun possibly getting Lumbering with an excluded perk
Fixes inquisition characters having 5-6 talents with stars


15.0.1.1
*Save Game compatible with 15.0.1*

**Helmets**
Major rebalance on all helmet layers. (Nerf Hammer - no more super boi helmet values)
Reworked "Kettle_sallet" to look better
Added helmets (Scale helm, Rondel Helm, Deep Sallet, Deep Sallet Named, Lion Pelt)

**Weapons**
Adds several weapon named variants (Warscythe, Warhammer, Bardiche)

**Crafting**
Crafing UI improvements
*Faction related crafting items no longer have a separate entry for each variant. Just one recipe with a new Variant button to cycle through possible variants to craft. Only taxidermist can do this though. (@Leonion)

**Changes**
Removed Magic Option (Was experimental, will most likely move magic into specifc scenario/orgins)
Removed Therianthropic Option (Not happy with gameplay, needs to be reworked/reinvented to make it more compelling and interesting)

**Fixes**
Find location ambition should now update number of locations discovered
Increase delays on rotation to prevent rotation crashes
Fixes male names on southern females
Fixes tumble perk from being selected
Fixes unable to enter town
Fixes cheer on perk
<<<<<<< HEAD
<<<<<<< HEAD
Rabble no longer have mismatched body and face ethnicities

**Download**
https://drive.google.com/file/d/1jDw6K-o9aq-GERufqVn6BNvuhUg3yVeN/view?usp=sharing


15.0.1.2
*Save Game compatible with 15.0.1.1*

**New Contracts**
New southern city state contract : Hunt down Mummies

**Helmet Layers**
More balancing across all helmet layers. Overall conditions lowered so Flails and Axes are going to be more deadly. Headshots are scary again!

**New Weapons**
Katar - new weapon favored by assassins, particularily effective against armor.

**Changes**
Tweaked legendary location Mastaba - The reward is a legendary SwordStaff, a weapon any company would envy.
Rebalanced all the new mummy enemies with new art, weapons and stats.
New art for Hexen Leader
New art for demon alps
Magic orgin commanders have their magic perks back.
Master archers are added back into the recruitable pool.

**Fixes**
Fixed typo in italo norman helmet mapping causing errors.
Fixes incorrect hand to hand damage.
Fixes incorrect unarmed lunge damage.
Double strike tooltip fix.
Fixes hand to hand lowered damage
Double strike tooltip fix
Fixes arrow quiver fatigue costs + tooltips
Fixes parried effect's tooltip
Fixes travler's sashes large and small not applying fatigue.
Reduced the number of armor brushes - hopefully helps some of the lower end gfx cards having issues loading all the sprites.

**Download**
https://drive.google.com/file/d/1UBglJMURv54uh59C2VKrjYWuKNZJ3rIX/view?usp=sharing


15.0.1.3
*Save Game compatible with 15.0.1.2*

**New Painter Tent**
Paint system has been replaced with a new Painter tent found in your camp screen

**Contract Negotiations**
In Vanilla, when negotiating a contract, the default meta action was to always negotiate once, and then accept because there was a no harm. No more!

When negotiating for more pay:
*There is a 66% chance that relations will be hurt (10% if you have negotiator follower) (It was 100% chance in Vanilla)
*There is always a chance that negotiations will completely fail and the contract is lost. Starts out 10% chance and increases to 90% chance over time. (in Vanilla, this was guarenteed to always happen after either 2 or 3 rounds)
*If fail doesn't happen, there is the same incremental 10-90% chance negotations are ended or successfull.
*The negotiator retinue member slows that 10% to 90% climb in half.
*If successfull, 3% to 10% increase in pay (6% to 15% if negotiator)

When negotiating for advanced pay:
*If you don't have negotiator retinue, there is a 10% chance of relation hit.
*Higher chance of ending negotiations, but no longer can the contract be completley failed.
*If successfull, a 15% to 30% advanced in pay (30%-60% with negotiator).
*If over 50% increase, negotiations are completed. (75% with negotiator)

**Changes**
Vala recruitment event now works again.

**Fixes**
Fixes unarmed lunge skill

**Download**
https://drive.google.com/file/d/1IhoXpkXt-UNgmpMuUF43sJ7gRJFy9HIA/view?usp=sharing


15.0.1.4

**Patrol Tent**
An upgraded patrol tent now has the chance to reveal the number of defenders in an enemy camp within the patrol radius.

**Mod integrations**
Integrated Vazl's Veteran ranges into the character background tooltip
-Shows projection of the character's base attribute ranges calculated as if that attribute is improved on every level up from its current level to 11.

Integrated @MrBrut tactical tooltips mod.
-This extends tactical tooltips to show a bro's perks, status, and items in the bag
-There is a new option in Options -> Gameplay -> Enhanced Enemy Tooltips that will extend the new tooltips to enemies as well.

**Fixes**
Fixes incorrect brush dimensions for damaged armor layers (damaged armor looks correct now)
Fixes invalid jesterhat variants (full effect fixed on new games or once existing ones from saves are removed)


15.0.1.5

Merges in newest builds

**Mod integrations**
Integrates Sato's Retinue changes
*The Agent: Instead of affecting faction relation growth/decay, the Agent instead reveals active settlement situations (e.g. Ambushed Trade Routes) as well as contracts when you hover over one on the world map. It's thematic, keeps her relevant for planning your next move when you're not doing contracts, and helps justify her really difficult unlock requirements and high price.
*The Negotiator: In addition to his current effects, he gets the Agent's old relations growth/decay boost. His cost has been bumped to 3500 crowns (up from 3000) to compensate. This felt thematic and helps make him a more attractive retinue member late game.
*The Scout: Renamed to "the Guide", because that's what he does. Instead of increasing your speed by 15% on all terrain, he now reduces the speed penalty of "rough terrain" (forests, swamps, etc. and not snow or desert) by 15%. To help explain this a bit more: the old ability made you move 7.5% faster on swamps, 9.75% faster on forests, and 15% faster on plains  - the new one is 15%, 15%, and 0%. In practice, this should make the Scout/Guide more relevant for difficult terrain, but make him less of an auto-pick for every map and point of the campaign.

Integrates MrBrut's Tactical Hit factors mod
*Adds enhanced hit chance and resistance info when aiming at an opponent

**Fixes**
Fixes tooltips that overflow and prevent seeing and reading all the info
Fixes some favoured enemy perks screwing up with legendary location enemies (Skeleton Lich, Zombie Treasure Hunters, etc)
Fixes the prepared Knockback, Graze, and Bleed skills to not be repeatedly usable, effectively wasting Fatigue & AP
Fixes necromancers losing possessed undead effects too early
Fixes the Unarmed Lunge skill tooltip not working
Stables tryout fixed (Thanks Leonion)
Gruesome Feast Fixed (Thanks LordMidas)
Fixes layered helmets+armors not dropping when your brothers die while you have a blacksmith
Fixes pie tooltip for when you eat in combat
Fixes cook to properly increase all food duration by 3 days
Southern juggler now has a background
CCA now mentions
Fixes goblin light helmet to properly drop
Fixes misspelling in belly dancer event -> "Sde" to "She"
Fixes so Hedge Knights can't get 20 armor -> Slightly increases avg armor of HKs by small amount because of this
Staff knockout has a space after the word "dazed" in the combat log
Fixes hexen being able to drop unlayered runes & letting you double-rune a helmet, screwing up the save
Fixes the drunk nobleman event
Fixes towns staying dead when permanent destruction is OFF and world economy is ON
Adds a new female and male head
Fixes enemies having mixed head/body racial combination
Fixes boondock blade perk
Assassin's hide perk now actually hides the character

**Changes**
Reduces cost of painter tent changes
Mummy racial now only applies on the killer for that battle, instead of all entities within 2 tiles
Removes vala warden from the random magic pool



## 15.0.1.5b

**Fixes**
Fixes skin ghoul armor blueprint
Fixes barbershops not giving southern + northern heads/bodies
Fixes painter tents (leonion fixes cheers)
Fixes net perks both doing what the other one says it does
Fixes mummy racial bug
Test fix for caravan contract, half implemenets Kvothe's fix

## 15.0.1.5c

**Fixes**
Fixes issue where desert dlc couldn't find barber array

## 15.0.1.6

Mod hooks updated to latest version

**Fixes**
Fixes alchemist, dervish, qiyan background modifiers (Barter in particular)
Fixes female servant (handmaid) tooltip for modifiers
Incorporates leonion tooltip module fix
Fixes overflow perks rarely going out of bounds to a tier 8 perk row that doesn't exist, instead they now properly go back on the list if everything after it is an overflow
Fixes mummy racial causing crash to desktops
Fixes caravan escort contracts

**Changes**
Muladi background can't have hate-for/fear-of beasts traits anymore

## 15.0.1.7

Updates to newest version of the base game v1.4.0.49
**Notable Base Game Changes**
+2 fatigue on handgonnes
Typos in contracts
Minstrel retinue slightly improved shows dummy rumors less often
Dodge moved to apply after other effects have updated, e.g. after heightened_reflexes
Surgeon can't res kraken killed people

**Changes**
Adds alchemist background to alchemist retinue possible bg list
Adds alchemist background to count towards apothecary levels like vala + herbalist
Temporarily disables the stables in the formation tab, you can still put people in there but it won't do anything

**Fixes**
Economic Difficulty spelling fix
Undead killer trait description icon fix
Fixes characters staying hidden for an extra until-movement or next-turn when using the Hide skill
Fixes rarely getting unlayered armor from a camp drop
Fixes the pacifist perk to properly make people upset for fighting every week instead of if they fought in 50% of the companies total battles
Fixes noble background getting 4 perks & sometimes getting perks that conflict becuase of it
Fixes throwing smoke bombs
Fixes magic missile mastery ap costs not reducing properly
Signifies 'Base' ranged defense in wind reader description
Should fix Grand Arena rarely spawning impassable terrain (or at least make it MUCH more rare)
Fixes a lot of minor typos
Thrust master description notes Prong is affected
Fixes prepare to bleed skill
Fixes EXP gain from training building in camp
Fixes an issue people were having with cheer on lute

15.0.1.8

**Changes**
Changes the injury healing update text when camping (This might be too long or look odd, let me know)
  Similarly, the injury healing update text is now fixed to properly show the progress of injuries being healed

Gladiator, Indebted, Refugee, and Nomad backgrounds can all be african now w/ von krolock's new art

**Fixes**
Fixes there being no warhound blueprint. To breed dogs it still requires 2 of the same kind (wardog vs warhound)
Fixes named armors sometimes not being found
Female vampires have von's intended body/head pairing + removes their beard/hair
Fixes prepare graze skill
Updates piercing shot tooltip to mention doesn't work with throwing weapons
Fixes training modifiers doing literally nothing in the training camp
Gives the infinite scaling beggar commander background the nomad favoured enemy perk
Fixes alchemist retinue not being able to be hired from crafting using the crafting tent in camp
Fixes magic missile going to 0 fatigue
Fixes fountain of youth item removing donkey injury
Fixes issue with zombies when playing necromancer
Fixes freeze when destroying a caravan you escorted
Champion mummified nobles get a famed weapon now
Spelling fixes from Luft
Goes back to Leonion's tooltip fix, old issue was because of other mod incompats
Drunk nobleman can't be obtained if you have party slots already all filled
Fixes ancient laurens being backwards
Firepot active tooltip notes that the damage is only on end of enemy turns
Inspired allies with the clarity perk should now properly get 14 AP instead of 13

15.0.1.9

**Poss's Perk balance**
Full force increases melee defense instead of damage
Muscularity buffs both minimum and maximum damage
Entice and Push use your resolve to hit
Field Triage max heal raised from 20 to 40
Camouflage requires you to be out of sight range of enemies to use it
Back to Basics when you take damage, you gain +5 melee defense until the start of your next run
Peaceful also grants: when in battle, grants +3 resolve and +1% xp to all allies
Net Casting increases range to 5 instead of 4
Assured Conquest bonus now scales down with each morale state until negative when breaking or fleeing
Slaughter damage bonus lowered to 10%
Bloodbath now also counts temporary injuries
Grappled now also halves melee defense
Unarmed Mastery does significantly more damage
Push the Advantage reduced to +10 skill
Overwhelm stacks reduce skills by half as much
Ballistics bonus per tile doubled
Blend in also grants +5 ranged defense and +3 melee defense
Evasion costs 8AP and 30 fat, and lasts two turns instead of 1
Clarity now also increases fatigue costs by 20%
Battleforged damaged reduction reduced from 5% to 3.5% of armor. To reflect the super heavy armors in legends

**Luft's Recipe Changes**
Redback Dagger -> now requires 3 (up from 2) redback poison glands - This weapon is incredibly powerful and far too easy to get right now.
Heraldic Tabard -> REMOVED - Can just make a normal tabard and repaint it in the painting tent. Removed due to bloat.
Redback Silk Cloak -> now requires 2 redback poison glands (up from 1) - Same as dagger, very powerful item.
Warlock's Cloak -> no longer requires dark tunic. Strange meat (x1) now replaced with human carrion (x1) as it was before - Meat often expired before crafting completed, it also made it a powerful unique item any run could get.
Warlock's Hood -> no longer requires dark hood (x1), now needs a simple hood (x1). No longer requires strange meat (x1), requires human bones instead - See warlock cloak for rationale on this change.
Heraldic Helmet Ornament -> REMOVED - same as tabard.
Redback Helmet -> Changed from 1 redback poison gland to 3 - Very powerful item and too easy to get.
White Wolf Helmet -> changed from 2 white wolf pelts to 3 - Same reasoning as redback items. Too powerful to be so easily accessible.
Company Tower Shield -> changed from 2 quality wood to 3 - expensive item that could be resold for significant profit as an exploit. Heater and kite shield unchanged.
Heraldic Tower/Kite/Heater shield -> REMOVED - can repaint shields in camp. Removed due to bloat.


**Changes**
Lowers cannibal recruitment proc chance
Adds back in the original beggar challenge, with the 'scaling' beggar challenge right below it
Adds armors from fashion show (Thank you Kamy, Theamson)
Changes the noble's perks that grant temporary defense or attacks to lose the bonuses when the noble's next turn starts
Noble Footmen/Billman have actual armor values now (Thank you CitreneKing, Seedmaster)
1/100k chance of a champion bandit rabble, named Poss

**Fixes**
Fixes some helmets not showing up when they should
Chain lightning now doesn't signify it's supposed to have reduced costs in rain
Assassin has some bg text now
Removes a bunch of blueprints that aren't used, due to them being repaintable in the tent. (e.g. Heraldic Tabards, etc)
Damage indicator removed from danger pay perk
Redback daggers won't apply poison when using the regular stab skill


15.0.1.10

**Fixes**
Noble Fencers/Halberdiers now get the new armor too
Fixes original beggar commander perk tree
Fixes muscularity tooltip
Fixes back to basics making things unhittable
Fixes peaceful perk
Full Force renamed to Unstoppable Force

15.0.1.11

**Merc's Test Tweaks**
Prayer of Life/Faith both off of caster's resolve
Recover Skill works off max fatigue (seriously who uses this perk?)

**Changes**
Adds faction ornaments to Armoursmiths in towns that have Stone Watchtowers
Adds back a single noble tabard, repaintable using painters tent
Hand to Hand with unarmed training made to be (hitpoints + initiative)/3
Scout follower now gets master archer as a possible background

**Fixes**
Skin ghouls now have Attacks of Opportunity so you can't just walk around them
Fixes parrying dagger freezing ai
Fixes throwing net tooltip
Fixes zweihander really low armor value
Fixes kick having 75 fatigue costs lol
Fixes hidden skill
Fixes skeleton priest backwards helmet
Fixes mercenaries
Fixes tile tooltip being wrong when you have clarity
Fixes missing hand not working with water skin
Fixes mummy curse being 20% damage increase when it should've been 25%
Danger pay can't select enemies + tooltip fix
Fixes embalmed priests

15.0.1.12

**Armor Set Additions**
Adds new armor sets to Barb Chosen, Mercenaries, Hedgeknights, Southerner, Nomad Leaders

**Fixes**
Skeleton Lich/Loremaster having backwards helmet fix
Fixes 'specia' champion units like the Butcher or the Rabble from incorrectly having 1/100 chance of being named
Fixes hexe leaders being charmed by other hexe (lol)
Fixes prayer of faith/life skills
Fixes some troupe scenario skills being swapped
Donkeys are not content with reserves
Should fix southerners not having legendary armors
Kopis icon fixed
Fixes some named helmets not having layered armor
FIxes some missing perk icons
Should actually fix movement on tiles when you have Clarity
Fixes mercenaries not getting clarity perk on legendary

15.0.1.13

Overall lowers mummy hitpoints
Makes 25 the max hire limit for origins now, way easier fix for some weird bugs happening
Cascade shouldn't cause errors when it kills something due to an attack of opportunity
Should fix named item spawns again but this time for Southerners

15.0.1.14 (Endy's Build)

Changes some perk descriptions to indicate what trees they're from
Cooking spices are now a trade good and usable in 8 separate crafts (i.e. 1 trade good used 8 times instead of having 8 salts to use 1 time)
Bunch of typo fixes/icon fixes
Fixes full force
Fixes tail slam split skill
Mage swordstaff now part of staff spec

15.0.1.15

**Balance Changes**
Slight buff to two handed chain mace because of direct damage oddity -> had 20% reduced armor pen
Slight nerf to ranged flail, -10 damage on average
Leather neckguard moved to 5 durability (from 8) and cost lowered accordingly
Clarity now doesn't have bonus AP attatched to it, now has a +10% armor ignore similar to duelist. When you use a potion like before it adds another +10%. Might be too strong, might be too weak.


**Crafting System Improvements**
You can now set an item to be crafted whenever enough ingredients are available.
Crafting menu now shows in stash/required amounts for ingredients.
You can now queue an item to craft in the crafting tent even if you don't have the required ingredients.
Other minor optimizations and UI fixes/improvements.

**Changes**
Increases the amt. of tools & supplies you can gain when fighting Southern 'Noble' Parties
Adds some trade goods to the Southern 'Noble' Parties also
> Both of the above are holy war and non-holy war parties
Slightly increases the 4 skull return item contract difficulty
Witchhunter hat is turned into a named layer & drops off champion necromancers now
(Old change but previously unmentioned) -> Hunters Cap (+1 vis) are now 2000 gold base cost
Shows the amount (nutrition/ammo) of an item crafted in taxidermist/crafting tent.
Second Vanity layer is now renamed to Aesthetic Vanity layer and no longer gives any stats or abilities.
Daggers and choke now have a +50 chance to hit on fleeing targets, mostly for end of fight farming convenience but also opens up some interesting ways to get knife punctures out mid-fight
Add 2 more speed buttons to the top of the worldmap and label them with their appropriate speeds.
Changes greed to make it divide barter by 1 + the number of mercenaries with barter rather than just by 2 no matter how many mercenaries had barter.
Swordmasters don't only spawn with 20 armor tunics anymore, but can still spawn with really bad helmets

**Armor Sets Added**
 Armor sets can now actually spawn as a set rather than individual pieces from a set with other random pieces

Adds armor sets for the following enemies:
  Nomad Archer
  Bandit Raider
  Monks
  Hedgeknights
  Bandit Leaders
  Barb Chosen
  Mercenaries

Adds individual helmets for:
 Most noble units

Adds in a famed frogmouth layer, the darker black frogmouth variant. Previously only the unnamed grey variant would show up, even on supposed-to-be-named helmets
Adds in the Rough Metal Bevor to blast furnace armory locations

**Fixes**
Mummies don't retreat anymore
Swordmaster favoured enemy typos
Once again fixes special die roll units spawning too frequently (Butcher/Rabble)
Bunch of tournament typos
Temporarily removes tournament spectators from grand tournament
Ranged damage multiplier is now applied in character screen
Integrates patch to fix full force (for real this time)
Fix bandage ally being usable if in enemy ZoC and not having bandage mastery
Now properly displays Barter Modifier in Money tooltip
Fixes all the perks allowing for passive production at a tent (e.g. hunter building dropping alcohol)
Unstoppable Force renamed to Immovable Object (lol)
Witch burn event can't happen if you have max roster

## 15.0.1.16
Died from too many patches

## 15.0.1.17 (Did someone say FIXES?!)

**Changes**
Adds Warden and Spirit bond perk back to vala commander (sisterhood origin)
Adds Mummies to necrosavant favorite enemies list
Adds Boneplating effect indicator gfx and sfx
Adds peacable specific gfx
Adds Hyenas and Serpents to Big Game Hunt contract
Adds Last Stand as a status effect, making its effects visible to the player, and cleans up the code
Adds a warning popup when exiting a roster and items would get deleted due to losing troops
Adds 2 new arena traits

Buffs Battleforged perk back to 5% (from 3.5%)

Reworks Witch and berserker for adventuring party. No more magic missile :)
Reworks Estoc
Reworks Mummy, mummy tower and tower shield

Reverts some of the speed changes for a more vanilla experience
Removes +2 roster upgrade from noble commander
Nerfs Brass khopesh
Nerfs Kopis
Nerfs named gladius to be in line with other named items and gladius progression
Decreases drop rates of cooking spices

*For Modders*
Adds onCombatStarted function to items
Makes all legends hooks queue and improves the hook types
Adds new handling for onXYZ functions for item_container and skill_container

**Fixes**
Fixes the scavenger to work with layered armors
Fixes mercenary failed to find helmet
Fixes Noble battles not loading with unlayered armor
Fixes druid commander not getting hand to hand bonus
Fixes Vanity layer 105 armor
Fixes peacable not working as in description
Fixes ethnicity changing for characters in barbershop
Fixes voulge being considered one-handed
Fixes vala staff having incorrect range for AI
Fixes miller not being lowborn
Fixes back to basics not working as intended
Fixes hairsplitter using wrong gfx
Fixes gravedigger perks
Fixes food not spoiling in character bag slots
Fixes movement after camping not remembering speed
Fixes bug with formation buttons appearing in other inventory menus
Fixes hexe cloak not having a brush
Fixes bad healer tent handling
Fixes camouflage skill using the wrong icon for tactical tooltips
Fixes crafting camp screen % alignment
Fixes wolfsbane appearing when all therianthropy has been removed
Fixes warlock cloak stats to match description
Fixes throw being usable every turn instead of once per battle
Should fix goblin light helmet dropping
Lots of typos

# 15.0.1.17a

Fixes armor damage getting calculated per layer resulting in damage getting increased substantially

# 15.0.1.17b

Fixes Kopis typo causing it to prevent fights with embalmed priests from loading

# 15.0.1.17c

Fixes being unable to fight witches
Fixes battleforged tooltip
Fixes "return to camp" button letting world run for a second

Reverts changes to speed to once again allow changing of escort speed

## 15.0.1.18
**Changes**
Assassin start changed to only give the Hide active to the commander, now grants backstabber to other backgrounds
Removes a few magic perk groups from the random pool (Notably Premonition tree)
Halves the amount of free trade goods you get for beating up southern armies (from //adds either 1 silk, 2 silk, 3 incense, 4 spices to //adds either 1 silk, 1 silk, 2 incense, 2 spices)
"Regular" Orc Young now can't roll the Chain weapon, only "Low" Orc Young
Goblins outside of the greenskin invasion should be *slightly* less in numbers now
Removes Seductive from religious/celibate backgrounds. (Nun, Monk, Dervish)
Testing some extra upward push on town resources, makes every town's tile give slightly more base wealth to a town
Tweaks Roster ambitions so only the next one has a chance of showing up.
Adds new allow flee button skin for when the enemies is retreating
Limits map sliders to more reasonable thresholds


**For Modders**
Layers' skills can now be added with a simple this.addSkill()
Removes onAdded/onRemoved functions from layers, all layers now use onEquip/onUnequip.
Changes script_container roll() function to return script and not object

**Fixes**
Cant open inventory in combat with bone plating on someone
"Fixes" Debilitates ordering, just lowers it for immediately after the Reload skills, given these mess up fire/reload easily
Teleport gets a tooltip properly

Fixed demon alp helm horrifying scream not being added/removed properly
Fixes exploiting buyback for trade ambition & achievements
Fixes hexe runes drops not being upgraded

====Some armour attachments rebalanced;====
Barbarian horn;
Durability: 40
Fatigue: -4 -> -3

Double mail
Durability: 20
Fatigue: -2 -> -3

Heavy gladiator
Durability: 60
Fatigue: -5 -> -6

Heraldic plates
Durability: 40
Fatigue: -4 -> -5

Joint cover
Durability: 30
Fatigue: -3 -> -4

Light gladiator
Durability: 30 -> 35
Fatigue: 2

Mail patch
Durability: 20
Fatigue: -2 -> -3

Metal pauldrons
Durability: 40
Fatigue: -4 -> -5

Metal plating
Durability: 30 -> 15
Fatigue: -3 -> -1

Serpent skin
Durability: 20
Fatigue: -2 -> -3

====Bandit spawnlist changes;====
* Bandit rabble should now be less of a human wave and more of a supporting element for thugs and raiders.
* The backline ranged spam of bandit rabble has also been capped off to you should see fewer groups of 10+ rabble poachers.
* Early game groups now have a weaker backline, resulting in fewer units to chase down and kill - making solo starts less painful to grind through.

====Nomad spawnlist changes;====
* Slaves will spawn in roaming pods, but not in defences. Slaves now make up the bulk of easy pods
* Outlaws are dialed back overall, as are the spawns of bandit leaders and specials
* Nomad groups should now be smaller and less impossible for early game or solo origins
* Slingers should appear more frequently in roaming pods, less so in harder pods and garrisons
* Reduced the amount of backline ranged spam across all roaming groups
* Garrisons will now have more elite enemies in them, as opposed to hordes of weaker ones

====Mummy contract;====
* New flavour text
* Narritive meanders less now

====Named barbarian weapons/armour tweaks;====
(was->current)
* Plated Fur
ConditionMax = 130; -> 155
StaminaModifier = -14; -> -17

* Skull and Chain
ConditionMax = 190; -> 210
StaminaModifier = -24; -> -27

* Bronze Armour
ConditionMax = 280; -> 300
StaminaModifier = -35; -> -38

* Skullhammer (weapon)
StaminaModifier = -16; -> -17
RegularDamage = 45; -> 50
RegularDamageMax = 65; -> 70

====Southern city state attached location overhaul;====
* Fishing huts
Now produces 1 small tools
Now produces 1 qiyan

* Goat herder
Now produces 1 tipstaff and staff
Now produces 2 muladi

* Incense dryer
Now produces 1 alchemist
Now produces 1 dervish
Now produces 1 small tools
Now produces 1 small medicine

* Militia training camp
Now produces 2 dervish
Now produces 3 small ammo

* Plantation
Now produces 1 small medicine
Now produces 1 qiyan

* Silk Farm
Now produces 1 muladi
Now produces 2 qiyan

* Stone watchtower
Now produces 3 nomads (up from 1)

====Background art;====
New background art added for; Noble Footman, Noble Arbalist, Noble Warrior and Fletcher

# 15.0.1.18a

Fixes error with layered armor causing infinite loading

# 15.0.1.18b

Fixes combat continuing on forever on worldmap due to hookObjectOnce not working on combat_manager


## 15.0.1.19
**Changes**
Stollwurms get Battle Flow
Integrate Leonion's bigger log mod (top version for now, as bottom version has problems with scaling)
Return item contracts with a bribe will show original contract reward when the bribe is offered

===Katar dagger;===
Now has deathblow instead of puncture, damage increased by 5
Has 15 more durability (now 75)
Has 10% more direct damage

===Caravan AI;===
Caravan hands will be more eager to engage enemies in melee (or chase down ranged units), however they will not break formation.
Caravan hands will stay in formation a little more often (and will split up less)
Caravan hands have a stronger desire to finish opponents off that are near death or fleeing (which means they spread their damage out less)
Caravan hands will avoid engaging multiple opponents at once (no more rushing headfirst into 3 orc warriors), unless the donkey is in danger
Caravan hands will dogpile enemies engaged by allies more often (this increases their effectiveness by a large margin)

Typical behaviour is now;
Is the donkey in danger? if not, stay.
Is another caravan hand in combat or a donkey engaged? If so, engage.
Are all nearby enemies dead and no caravan hands engaged? If so, return to donkey.
Am I (or the donkey) being hit with a ranged weapon by an enemy within a distance I can reach in a turn? If so, engage unit.

* Caravan hands are still very defensive but only on legendary combat difficulty

===Attachments;===
Gladiator attachments;
Light attachment dura up from 35 to 45
Heavy attachment dura up from 60 to 75

All attachments halfed in price, except for gladiator attachments and attachments made from beasts (unhold fur cloak, whitewolf cloak, etc.)

===Named Shields;===
Undead heater shield durability improved from 32 to 35
Undead kite shield durability improved from 48 to 51
Result: undead named shields and item farming made marginally less pointless.
- undead shields are now much stronger in durability but still weak statsically.

===Southern Attached locations, pt.2;===
Southern attached locations now spawn related tents for legends...
Incense Dryer = enchanting + crafting tents
Plantation = healing + gathering tents
Silk Farm = repair + salvage tents
Stone Watchtower (Southern) = scouting + training tents
Miltia barracks = fletching tent
Goat farm = hunting tent

===Tumble and Lunge;===
Tumble now increases AP cost of lunge to 3, not 2.

**For modders**
Perks, skills, backgrounds & endings can now all use a new shared gendered pronoun system. Look at adventurous noble for an example on how to use it. z_legends_language.nut for source


**Fixes**
Makes the new green retreat flag work properly with a variable tooltip
Changes a lot of enemies from having innate resistances or skills to having the appropriate perk
Fixes potential crash after hexe fight
Fixes buyback exploit
Fixes mismatched ethnicities for certain backgrounds
Fixes infinite boneplating
Fixes some healer tent issues
Fixes 2 skull big game hunt contract not working
Fixes multiple issues with bribe
Fixes named lute being one-handed
Makes matching set effect visible as a status effect (like nimble and battleforged)
Other minor fixes
A lot of Typos and Syntax fixes in this build, hopefully no more missing full stops


## 15.0.1.20

**Changes**

*Roster Changes*
Roster size is now tied to the scenario's "roster tier" and your amount of active retinue hires
Noble starts at tier 2, Beggars start at tier 0, Peasant Militia at tier 6, everything else at tier 1
  T0 : 1,
  T1 : 6,
  T2 : 9,
  T3 : 12 / 13,
  T4 : 16 / 19,
  T5 : 18 / 21,
  T6 : 25 / 27
Only peasant militia can get tier 6
Removes +Roster perks from player characters

*Ranger origin rework*
Druid scenario now changed to "Legacy" - is currently marked for deletion or complete rework and is no longer supported. Druid now merged into ranger origin.

- Difficulty dropped from 2 to 1
- Now starts with a Druid - the druid and ranger are friends and both count as player characters. If one dies the game will continue. If both die the game will end.
- Druid and ranger are both commanders and share the burden of increasing roster size. If one dies the other may still expand the company but only at half the total sum.
- Intro re-written
- Druid now has a good and bad ending
- Starting druid and ranger backgrounds for this scenario have new flavour text
- All outdoor recruits gain pathfinder and cost 25% less
- Recruits that do not like the outdoors will instead have the default baseplate and not get pathfinder. They also have a 25% increased cost
- Small chance of finding rangers and druids in recruitment pools
- Average chance of finding a herbalist in recruitment pools
- Good chance of finding wildmen/women in recruitment pools

*Recruitment*
- If a background is tagged as a ranger or druid they will gain 25% less upkeep and cost when hired.
- Everyone else costs 25% more
- Backgrounds that are not ranger or druid tagged will not gain pathfinder

see the legends wiki on backgrounds to see who is tagged as a ranger or druid

*Lone wolf rework*
- Lone wolf now starts with the "favoured enemy: swordmaster" perk
- Squires, blacksmiths and hedge knights spawn more frequently
- Blacksmiths, squires and hedge knights have a 15% upkeep and purchase reduction

*Throwing axes*
- Normal/named: armour damage increased from 1.1 to 1.3
- Heavy: armour damage increased from 1.15 to 1.35

this should make throwing axes more viable at destroying armour rather than being inferior to throwing javelins

*Background type changes*
these changes influence recruitment for specfic origins. They are being rolled out slowly so there will be more to come.
- Nomad is now a ranger and outlaw recruit
- Blacksmith, Inventor and Swordmaster are no longer ranger recruits
- Blacksmith is now marked as a noble (they serve nobles and armies)
- Swordmaster is now educated (due to their experience and wisdom)

*Integrates MAR (Medium Armor Rework by  LordMidas and Lukas Tenschouko)*
Balance (tier 2) - Gain up to +15 Melee and +5 Ranged Defense. The bonus increases as you wear armor of heavier weight (penalty to Maximum Fatigue) but slowly drops when your Current Initiative is less than twice your armor weight. This drop is faster for heavier armors.

Perfect Fit (tier 3) - The penalty to Initiative from head and body armor is reduced by 30% and all skills build up 15% less Fatigue. These bonuses drop exponentially when your armor weight (penalty to Maximum Fatigue) is greater than half of your Maximum Fatigue after gear.

Lithe (tier 6) - Damage to hitpoints and armor is reduced by 30% when the total penalty to Maximum Fatigue from head and body armor is between -25 and -35. Outside this range the bonus drops exponentially. As your armor takes damage, this bonus drops slowly to half its maximum value at 0 armor remaining.

In the Zone (tier 7) - Melee Defense and Melee Damage are increased by 1% every time you dodge a melee attack, up to a maximum of 25%. The bonus drops by 2% whenever you get hit. If your initiative is greater than twice your armor weight (penalty to Maximum Fatigue) you start the battle with a pre-applied bonus equal to your armor weight above 15.

**For Modders**
- Adds new BackgroundType system which replaces isNoble/isCultist/etc, read the pinned post in #submod-chat for more info (THIS WILL BREAK MODS THAT MODIFY BACKGROUNDS)
- Adds new BackgroundType system which replaces isNoble/isCultist/etc, read the pinned post in #submod-chat for more info (THIS WILL BREAK MODS THAT MODIFY BACKGROUNDS)
- Now requires and integrates the Modding Standards & Utilities (MSU) mod. Submodders should get in touch for important changes and questions. A documentation will be released soon(tm).
- MSU adds a new WeaponType system which automates this.m.Categories creation for weapons and allows for SIGNIFICANT simplification of how perks like Legends weapon specialist skills work (look at perk_legend_specialist_butcher_damage or similar) as well as increased reliability

**Fixes**
- Fixes any inconsistencies between Weapon Categories and specialist perks thanks to new WeaponType System.
- Fixes named helmets randomly switching between different vision numbers
- Fixes unarmed not being affected by traits and perks that should affect it
- Fixes a bunch of crafting recipes not showing layered icon
- Fixes Holy Flame not blocking resurrections
- Fixes worn items not getting repaired
- Fixes helmet aesthetic vanity layer not getting repaired
- Fixes missing tooltips for non-humans
- Fixes field repairs
- Fixes hunting big game

- Lowers tent resell value
- Removes unarmed weapon tree (not class tree)

## 15.0.1.20a

**Fixes**
- Fixes a lot more backgrounds being identified as untalented than there should have been.

## 15.0.1.20b

**Fixes**
- Fixes necromancer being unable to resurrect

## 15.0.1.20d

**Fixes**
- Fixes necromancer being unable to resurrect (for real this time)
- Fixes freeze when AI characters have to use Hand-to-Hand attacks

## 15.0.1.20e

**Fixes**
- Fixes necromancer being unable to resurrect (hopefully for real)

## 15.0.1.20f

**Fixes**
- Fixes necromancer being unable to resurrect (real real)

## 15.0.1.20g

**Fixes**
- Fixes necromancer being unable to resurrect (really real)

## 15.0.1.20h

**Fixes**
- Fixes index 'item' does not exist causing Cheer On to be unusable
- Improves roster tooltip - now tells you how to increase capacity #66
- Fixes MagicStaff not working #64
- Fixes Malevolent Spirits not usable with Vala Staff #63
- Fixes Shovel showing up as OneHanded. Now is TwoHanded as intended
- Fixes unarmed lunge not working
- Fixes Decayed Breastplate Armor has shoulder pieces #55
- Fixes 27th slot not allowing brothers into battle #65
- Fixes tent sell price not rounding
- Fixes some Typos
- Cleans up arena champion trait - image had a few pixels that shouldn't be there
- Fixes embalmed priest missing portrait

**QoL Changes**
- Golden goose output raised from 30 to 50 crowns daily
- Undead & noble killer traits give +10 to ranged skill in addition to +10 to melee skill
- Added new art for "appitite of a donkey" trait
- New loading screen tip about retinue and roster sizes
- Slingstaff now renamed to "Northern Sling"
- Staff Sling now renamed to "Nomad Sling"
- Both slings now have their descriptions updated to highlight their differences
- Add failed to learn anything info to the training tent.

**Minor Balancing**
- Made some minor changes to the "skin flayer" weapon
- Made minor edits to the volume of ranged bandits in garrisons (should see less ranged spam now)
- Made minor edits to nomad spawns overall (should see fewer clusters of specials and leaders now)

**For Modders**
- MSU was updated and the repo can be accessed here with documentation: https://github.com/MSUTeam/mod_MSU

## 15.0.1.20i
- Fixes critical crash when loading saved games.

## 15.0.1.21
**Retinue**
- Retinue now has new art.
- Retinue members are now tools and resources that you buy to give your brothers better use out of their perks or backgrounds needed to unlock them.
- Retinues stop working when the the party no longer has the skills for it.
- Retinues are now free to repurchase.

**Roster Size**
- Solo starts start at 3 instead of 6.
- Lone wolf and gladiators now capped at tier 3 roster recruitment again.
- Roster size is no longer tied to Retinue members.
- Roster sizes now increases with Renown ->
Reputation | Full Roster | In Combat Roster
500        | 6           | 6
750        | 8           | 8
1050       | 10          | 10
1400       | 12          | 12
1800       | 15          | 14
2250       | 18          | 16
2750       | 21          | 18
3350       | 25          | 20
4000       | 27          | 22

Two new origin reworks.
**Cultists**
- Three new backgrounds: Husk, Magister and Lurker.
 - Only available to the cultist origin.
 - The purpose of these backgrounds is to give cultists better cohesion while staying on theme.

New Backgrounds explained:
- Husks are cultists who have had the presence of another being ripped from their mind - they are erratic, fast and incredibly strong fighters - if you can control them.
- Magisters are the older and wiser cultists - typically leaders of sects and organised groups. They are revered by other cultists and are often parential figures of cultist groups. Their bond with their god is much stronger.
- Lurkers prefer keeping their enemies at arm's reach - skulking at the corners of your vision and waiting until for the right time to strike. They are proficent in ranged combat and scouting but are very weak physically.
- These backgrounds are unique to the cultist origin and cannot be found outside of it.

Events:
- Cultist events for sacrifice are now significantly more spaced apart and require 4 valid candidates to trigger (as opposed to 2).
- Husks, lurkers and magisters cannot be sacrificed. But are valid for other cultist events.
- The Cultist conversion event has not been changed in terms of requirements. However the 3 new backgrounds may convert others.
- 3 new cultist backgrounds added to cultist joiner events
- Bros that are not cultists who witness sacrifice events will not immediately turn angry and leave, unless they were unhappy already.

Skills & recruitment:
- Buffs and clarifications to the ninetails perktree
- All Cultists are 25% cheaper to hire and maintain. Non cultists are scared of you and cost 25% more to maintain and recruit.
- You may now find more cultists in all towns. Magisters, Husks and lurkers may also be found in towns or during settlement events like the cultist procession. However they are more rare than normal cultists
- Cultists you recruit now gain the "true believer" perk. Backgrounds that are not cultists do not gain this perk.
- Cultists now start at tier 2. Giving them 9 total recruitment slots on day 1.
- Cultist starting roster changed, now starts with: 1 Husk, 1 Magister, 1 Lurker, 2 normal cultists.

- Starting cultists now also start with better weapons than before.
- Cultists and husks have the net perktree.
- Cultists, husks, magisters and lurkers all have favoured enemy noble (and caravan) perks.
- All cultists cannot roll the "slack" trait.

Crafting & ninetails perktree:
- Changes to items, crafting and ninetails perk tree;
- Scouring: now 20% of resolve (up from 10%) 50% applies to other whips, flails and chains including; two handed flails, two handed wooden flails, pole flails, chain and reinforced flails. Does not apply to orc chains.
- Dedication: now 25% of resolve (up from 10%). Works with Cultist leather hood, leather helmet, decayed sack helm, warlock hood or mask of davkul.
- Flesh Mortification: chain added to benefit from this perk.
- Penance: Now gain +75% (up from +50%) of missing health as resolve  while wearing cultist robes, sackcloth, hide, warlock robe or leather wraps.
- Players can now craft a sack hood vanity layer in crafting, the cost for this item is the dedication perk on a brother and 1 bolt of cloth.

**Crusader**
- Crusader origin dropped from difficulty 3 to difficulty 1.
- Crusaders can now meet pilgrims.
- New background: Pilgrim. Pilgrims are followers which range from farmers to nobles. Some are better equipped than others but all of them are resolute in their faith. While unreliable in combat the sight of a fellow pilgrim falling in battle is nothing to worry about. You may find pilgrims in settlements, they cost nothing to hire and a fraction of gold to upkeep. Pilgrims do not trigger morale checks for non pilgrims when they die, however they are weak fighters.
- Pilgrims are unique to this origin and cannot be found outside of it.
- Crusader commander starts with rebound, fortified mind and favoured enemy: zombies.

Recruitment:
- Squires cost 15% less to buy and upkeep and get fortified mind.
- Higher chance of finding pious backgrounds in settlements.
- Monks, nuns, witch hunters and other pious backgrounds (including crusaders) cost 25% less to buy and upkeep and get fortified mind.
- You cannot hire outlaws, Brothers that are not pious or squires will cost 25% more to buy and upkeep and not get fortified mind.

**Balance**
- Heavy tier embalmed can spawn with a variety of weapons now - not just rows of fan axes.
- Swordstaff: Increased durability to 65 (was 56).
- Longsword rebalanced: longsword now has 10% chance to hit the head (up from 5%), and costs 2 less stamina to equip (is now -8, not -10). This also applies to the named varient.
- Nomads have been rebalanced again. You should see more outlaws and fewer cutthroats lategame. Possibly also fixes the issue with trios of executioners showing up frequently.
- Summon bear removed from ranger (druid still has it) due to ranger origin having issues with spawning 2 bears at once.
- Conscript: Removed Nimble, added Dodge/Relentless
- Removed the Shieldwall skill from Tower Shields, they now only have Fortify (except ancient dead tower shield).
- Halved the amount of broken net drops a swell as the crafting cost for nets.
- Brigand Spawnlist changes:
  - Rabble transition into thugs more smoothly.
  - Raider_low and raiders appear earlier.
  - Peasant bandits appear earlier in some cases.
- Cost Changes:
  - Training tent cost increased to 10,000.
  - Minstrel daily wage increased to 19 from 6.
- Halberd:
  - Damage reduced to 60-80 (from 60-90).
  - Fatigue penalty increased to 16 from 14.
  - Smite skill no longer staggers but retains its +20 min/max damage bonus.
- Legendary Difficulty Balance:
  - Orc Berserker: Removed Nimble/Muscularity, added colossus.
  - Goblin Skirmisher: Removed Nimble, added dodge/relentless.
  - Webknecht: Removed Nimble, added dodge.
  - Frost Unhold - Removed Muscularity.
- Medium Armor:
  - Medium armor "Balance" perk reworked: Gain +15 Melee Defense when wearing head and body armor with a total weight (penalty to Maximum Fatigue) of 35. The bonus drops by 1 for every 2 points of deviation from this value, and for every 10 points that your Initiative is below twice your armor weight. Gain a third of the Melee Defense bonus as Ranged Defense.
  - Medium armor "In the Zone" perk tweaked: Now grants 0.5% bonus per stack to Melee Skill and Melee Damage per enemy miss against you, up to a maximum of 12.5%. The Melee Damage bonus is doubled when engaged in melee up to maximum of 25%. If your Initiative is higher than 2x your armor weight (penalty to maximum fatigue) you start the battle with stacks equal to your armor weight above 15.

**Misc**
- Lone wolf is no longer so lonely - they start with a squire now.
- The "loyal" trait now stipulates that it makes brothers who have it are immune to charmed effects.
- World economy settlement status effects for adding or losing locations now have new art, which should allow them to be recognised more easily.
- Removed the delay that occurred after AI used Rotation. Delete your "no rotation lag" submod.
- New Icons for Halberd Impale and Smite skills.
- Gnarly staff renamed goblin staff to avoid confusion with gnarled staff.
- Cultist robe requires 1 sacksloth and 1 furs and the "Penance" perk.
- Cultist leather hood (not sack hood) requires 2 bolts of cloth and the "Dedication" perk.
- "Appitite of a donkey" now has a new icon.
- New backgrounds will get custom background art eventually.
- Vala's warden should now also disprefer friendly fire much more strongly.
- Alp Sleep skill is no longer usable on targets with MoraleState Ignore (Unbreakable Morale) e.g. Vala Warden and Undead.
- Allowed scaling beggar to hire scavenger.
- Company strength is now shown in the roster tooltip.
- Tactical tooltip updated to v7.2.
- Moved reserve and dismiss buttons.
- Implemented a Warning or better Information when you try to enter the Arena with less than three brothers.
- Changed the description of the 'Wait' command to reflect the exact penalty to Initiative.
- Changed the way characters are selected in combat to both prioritize characters meant to be fighting, while also not allowing the player to use more than the max number of frontline troops.
- Add new baseplates by Luft.
- Included a rough compass direction in the Beast-Hunting contracts in addition to the region name.

**Fixes**
- A few typos corrected overall.
- Golden Goose now actually gives 50 gold rather than 30.
- Fixes an issue where cultists do not count as cultists for sacrifice events.
- Fixed "cultist makes leather robe (or hood)" event by making these events into crafting recipies.
- Fixed Overhead Strike tooltip not showing the added +5% chance to hit from two-handed sword mastery.
- Fixed the Magic Staff not being counted as a Melee Weapon.
- Fixed Kraken not spawning.
- Fixed famed blacksmith hammer having old rune glow as default.
- Fixed incorrect path for some sprites.
- Hopefully fixed skill_container recursion errors.
- Fixed attacking a camp with all brothers in reserve revealing its defenders instantly with no risk.
- Duelist is no longer disabled by missing hand injury.
- Hopefully fixed the Radiance rune crash.

**Modding**
- Integrated MSU updated to v0.6.12. See MSU changelog on Github for details.
- Cultist rework is fully compatible with Taro's Davkul rising mod.
- Delz's & Luft's cultist tweaks integrated into cultist rework.
- New baseplates and busts are now availible to be called.
- Renamed BackgroundType "Converted" to "ConvertedCultist".
- Added a new ItemType: Cultist and added it to relevant items.
- Added missing HorseArmor to ItemFilter All.
- Classified any unleashables as Order.Last instead of Order.NonTargeted
- Removed the redundant perk_full_force file (the actual one used right now is perk_legend_full_force).
- Changed scenarios from getting customPerkTrees to the entire background, allowing for some additional checks.
- Modified all ranged skills with AdditionalAccuracy/Hitchance to use getDefaultRangedTooltip

## 15.0.1.21a
- Fixed the game bugging out and being unable to kill some enemies.
- Fixed Magic Staves not working.
- Fixed Lone Wolf and Gladiator origins not starting (currently they don't have a roster limit of 12, will be patched in the future).
- Fixed Peasant Militia origin being locked to maximum 14 bros in battle.

## 15.0.1.21b
**Roster**
- Roster Size changes:
  - Each origin now starts with a set Roster Tier.
  - For every Renown level you gain above your starting Renown, the Roster Tier increases by 1.
  - The Renown needed for the next Roster Size increase is shown in the tooltip of the Roster button.

| Roster Tier | Max Bros | Fighting Bros |
| ----------- | -------- | ------------- |
| 0 | 1 | 1 |
| 1 | 3 | 3 |
| 2 | 6 | 6 |
| 3 | 8 | 8 |
| 4 | 10 | 10 |
| 5 | 12 | 12 |
| 6 | 15 | 14 |
| 7 | 18 | 16 |
| 8 | 21 | 18 |
| 9 | 25 | 20 |
| 10 | 27 | 22 |

**Legendary Difficulty Balance**
- Removed Nine Lives from all zombies except Rachegeist
- Removed Last Stand from Fallen Heroes, Fallen Betrayers, and Armored Wiedergangers.
- Removed Last Stands from all Barbarians.

**Fixes**
- Fixed the crafting menu / taxidermist not opening.
- Fixed the Dedication perk not being pickable.
- Fixed the Scry skill not being usable.
- Fixed the Dediation perk sometimes underestimating the Resolve of the character.
- Fixed the tooltip of ranged skills not appearing.

**PSA**
- The following was already done in the 15.0.1.21 update:
  - Hopefully fixed the Radiance rune crash when enemies use Rotation.

**Modding**
- Updated MSU to v0.6.13

## 15.0.1.21c
- Parrying Dagger no longer provides Ranged Defense.
- The Action Point cost of the Halberd Smite skill is now reduced by 1 when using Polearm Mastery, just like other polearm skills.
- Fixed the renown requirements for roster size upgrades for origins starting at higher than normal renown resetting on loading a saved game.
- Fixed fights with heavy mummies not loading.
- Fixed hexen sometimes not dying.
- Fixed a crash when trying to enter a city with the Crusader origin if the city had a Pilgrim recruit.
- Fixed Berserker origin not being able to enter cities.
- Hopefully fixed the crash with Radiance rune when enemy uses Rotation.
- Fixed Named Halberds not using the new changes made to regular Halberds.
- Updated Named Swordstaff and Royal Lance durability based on the recent changes to Swordstaff durability.
- Hopefully fixed the crash with Radiance rune when enemy uses Rotation.

## 15.0.1.21d
- Ranged abilities with positive chance to hit (e.g. sling heavy stone) will now show up with positive numbers in the hitchance tooltip.
- The Cultists Flock event now has a higher chance of gaining lower ranked cultists e.g. normal cultists, lurkers etc. But can still give higher ranking ones e.g. Magister.
- Fixed the Penance perk not being pickable.
- Fixed the AI not using the Flail skill of the Chain (e.g. goblins).
- Fixed Crossbows gaining accuracy over distance rather than losing.
- Fixed Sling Heavy Stone having a -60% base chance to hit rather than -40%.
- Fixed Fury Chant effect reducing damage rather than increasing in some cases.
- Fixed Unarmed Lunge costing 0 AP by default. Now has 6.
- Fixed the Vengeance perk causing erros with character's skills when this character is hit by a mortar.
- Modding: Updated MSU to v0.6.14.

## 15.0.1.21e
**Balance**
- Toned down special cultist recruit generation from settlement events.
- The Cultist Lurker now counts as an eligible sacrifice.
- Magister upkeep reduced from 40 to 32.
- Husk upkeep reduced from 25 to 21.
- Lone wolf and gladiator origins now are capped at 16 total fighters.

**Fixes**
- Fixed the infamous save corruption error (hopefully).
- Fixed the Radiance rune crash with enemy using Rotation (hopefully for real this time).
- Fixed an error with some ranged skills which didn't have distance-based hitchance.
- Fixed vala Fury Chant causing errors.
- Fixed the Trader retinue (Secure Chests) not being hireable.
- Fixed the Drill Sergeant retinue (Training Dummies) becoming inactive after the bro healed his injury.
- Fixed a few errors with some flails not counting towards ninetail skills. Updated the perk tooltip to be more clear.
- Fixed typo in witchunter background.

**Modding**
- Updated MSU to v.0.6.16.
- `createReputationTiers( _startingReputation )` now takes the scenario's starting reputation as an argument instead of `_firstTierReputation`. The first reputation tier it will create will be the one **above** the provided starting reputation. For example, if you provide 0, the first tier will be at 250.

## 15.0.1.21f
**New origin rework: The Cabal**
- Replaces Warlock origin.
- Difficulty increased from 2 to 3.
- Some warlock skills pulled from rotation (not removed).
- New story given.
- Composed of 4 (new) backgrounds
  - Summoner - Sickly since they were a child, is the only one of the trio that is skilled enough to summon undead.
  - Preserver - Spry and fast she has dedicated her life to mending and preserving corpses.
  - Possessor - Lazy and has mastered the use of controling the dead to carry out mundane tasks. Focuses on possession and offensive spells.
  - Puppet - mindless undead. But still useful. You may find them in town recruitment pools.
- Puppet mechanics
  - Is now a dedicated background.
  - Can be "hired" in town for nothing. If zombies are not fed they will wander off in search of prey.
  - Trait: Rotting flesh - only on zombies, consumes 3 food a day per zombie. Zombies will quickly desert if food is not availible. However they have much more health and no talent stars. Excluded from having most traits.
  - Can bite enemies, causing large amounts of damage directly to health and making humans raise from the dead if killed by a bite.
  - Puppets are mostly immune to mental, health and fatigue related injuries (however they can still be charmed).
- Skill changes
  - Scythe perks now apply to warscythes (and their named variants).
  - Possession now costs more to perform.
  - Zombie summons now changed; zombies do not have a ranged varient anymore.
  - Low zombie: now costs 4 AP, 18 fatigue and costs 15 HP to summon. Needs 1 human carrion to summon. Taking this perk grants +10 health.
  - Medium zombie: now costs 5 AP, 25 fatigue and costs 25 HP to summon. Needs 1 human carrion to summon. Taking this perk adds 30 medicine to your stash and increases medicine stash total by 30.
  - High zombie: now costs 8 AP, 35 fatigue and costs 35 HP to summon. Needs 1 human carrion to summon.

**New origin rework: Peasant Militia**
- Mostly unchanged in premise.
- Two new backgrounds: Leech Peddler and Night Watch.
- Recruiting rules
  - Can only hire lowborns.
  - Start with the full roster size without having to raise renown.
  - Veteran perks were 3, now they are 2 for starters - this should make your starters more important.
  - Militia gain "hate for nobles" trait on start and on hire.
- General changes
  - Militia lose reputation with noble houses more quickly than other origins. But cannot fall below "cold" unless done intentionally. The loss is based off how many lowborns you have in your current roster at midday (when they get paid).
  - Militia origin now spawn and are hired with armbands, regardless of their outfit.
  - Militia now remain as a fixed look on the worldmap when they hit professional and complete the related ambition.
  - Militia now start with an extra bag of grain, which should give them one more day of rations.
  - Militia now use militia baseplates in battle.

**Fixes**
- Pilgrim now benefits from fortified mind when recruited by the crusader, does not hate being recruited anymore. A few other Crusader backgrounds did not work as intended when recruited and should now be fixed.
- Minor typo fixes to ranger and enbalmed contract.
- Cultist hood blueprint should be layered now when crafted
- Fixed Unarmed Lunge skill tooltip not appearing.
- Hopefully fixed possessed undead effect not wearing off of Necromancers.
- Fixed Estoc tooltip saying it has 60% armor ignore when it actually has 50%.
- Fixed Cultist Conversion not working.
- Fixed gladiators spawning without gladiator armor upgrade attachments.
- Fixed crash when Vala got swallowed during a chant.
- Fixed the first roster size increase being at 250 Renown instead of 500 as intended.
- Fixed the agent follower not recognizing the presence of the required backgrounds.
- Fixed Cultist events only working with ConvertedCultists and not regular Cultists.
- Fixed Tumble not reducing the AP cost of some skills that it should.
- Fixed Throw Javelin having 20% more hit chance than intended.
- Fixed a typo in a cultist armor item name.
- Hopefully fixed Rotation crash by disabling the think function during IsExecutingSkillMove of skill_container (MSU).

**Balance**
- Multiple weapon prices have been rebalanced - although over 20 weapons have been tweaked, the key offenders were 2 handed max tier weapons that were often the same price or lower of their one handed counterparts. Max tier weapons should now be higher in value and weapons before that should have better spacing and consistancies regarding their value and place in the progression of weapons.
- Jester hat rework - loses 10% chance to hit the head. Equipping gives the user the "taunt" perk. Makes AI target you more often and increases the surrounded malus effect when worn (lol, lmao).
Skeleton gladiators have been reworked slightly, they now has less AP, better defence and more armour.
- Butcher enemy will no longer spawn with a Knife.
- Increased the Lurker daily wage from 10 to 20.
- Moved Lithe from row 5 to row 6 in the Medium Armor perk group.

**Misc**
- Added in a 'how they play' section to cultist intro event which should answer most questions about the origin.
- Made the Hollenhund debuff effect less huge.
- Few pieces of incorrect info in militia origin corrected.
- Squire is no longer tagged as a crusader recruit.
- The change to hitchance penalty per tile from Ballistics is now reflected in the tooltip of ranged skills.
- Ranged skills with negative base chance to hit (e.g. sling heavy stone) will now properly show negative chance to hit in the tooltip when hovering over an enemy.

**Art**
- Noble origin now has a new map marker.
- Legion origin now has a higher quality map marker.
- Some retinue graphics have been tweaked. Mostly shadows.
- Lurker, Husk and Magister now have temp. art backgrounds to identify them better - these are not intended to stay.

**For modders**
- Added a standardized system for adding more perks for submods, and for automated listing of perk groups in tooltips. This is accomplished via the function `addPerkDefObjects` and `updatePerkGroupTooltips` in `::Const.Perks`(see z_perks_defs.nut). You should use the `addPerkDefObjects` function to add your perks when making a Legends submod, and if you change the perk trees in Legends, you should additionally call the `updatePerkGroupTooltips` function at the end of such changes.
- Added `removePerk( _perk )` and `removePerkGroup( _group )` functions to character_background to remove perks from the character's perk tree. Note: removing the perk from the perk tree doesn't actually remove the perk skill from the character. For that you should additionally use the removeByID of the skill_container.
- Added `hasPerk( _perk )` function to character_background. This can be used to check if the character has a certain perk in their perk tree.
- Added `findPerk( perk )` function to character_background. Checks if the character has the given perk in their perk tree and returns a table containing the Perk and the Row that it belongs to. The return value is a table contaning 3 entries: Row, Perk, PerkDefObject. Returns null if the character doesn't have the given perk.
- Added gender pronouns to Event variables for %randombrother% and %randombrother2%. You can use %they1% for randombrother and %they2% for randombrother2. Similarly for other pronounse like their, theirs, themselves etc.
- Added `addPronounVars( _vars, _bro, _suffix )` function to event.nut which allows you to generate pronoun vars for your event specific bros. You can use this function during onPrepareVars function of your event. For example you can use `this.addPronounVars( _vars, this.m.Candidate, "candidate")` and this will allow you to use gender pronouns for this particular bro like %theycandidate%, %theircandidate% etc. to generate the appropriate gender pronoun "he", "his" or "she", "her" etc.
- Missing DLC now adds error entries to the log during queued script execution.
- Veteran levels are now handled via the onUpdateLevel function of MSU via a veteran levels effect.
- Disabled the `32` is already contained in xyz errors showing up in log.
- Militia now have a hidden trait that effects daily reputation loss (currently set to -0.2 noble/citystate relations per head per cycle), however it connot fall below 30. Use this information as you will.
- Updated MSU to v0.6.20. See MSU Changelog.

**KNOWN ISSUES**
- Puppets can get permament injuries they should not have (brain damage, trauma, etc.), this will be addressed in a later update.

**Team Changes**
- Necromancer joined as programmer.
- Theplahunter joined as writer.

## 15.0.1.21g
- Fixed not being able to enter settlements where a hireable recruit was wearing jester hat.
- Fixed not being able to wear jester hat.

## 15.0.1.21h
**Fixes**
- Fixed the battle freezing in combat with alps, unholds etc.
- Fixed the Orc "Bough" weapon not having the Split Shield skill.
- Fixed the "Tiny" trait not having the correct damage modifier applied (was -10%, should be -15%).
- Cultist lurker terrain speed increase fixed.
- Dedication now stipulates a normal sack works with the skill. Dedication benefit reduced from 25% to 15%.
- Fixed a typo in the cultist intro.

**Modding**
- Updated to MSU v0.6.21. See MSU changelog.

## 15.0.1.22
**Balance**
- Equipment Scaling is now always enabled. The option to disable it has been removed from the new campaign settings menu.
- Base speed of the Training Grounds camp reduced by 70% of what it was before (from 1.0 to 0.3). Back to basics still increases this by 10% (0.4). Tent upgrade and other factors are unchanged.
- Removed Split from Longsword (legend_bastardsword) and its named version.
- Crusader Sword changes: Removed Split Shield. Removed Split. Added Riposte.
- Cultist requirement for sacrifice dropped from 4 valid members to 3.
- Craven is now removed by True Believer.
- Cabal puppets were very low in frequency for higher difficulties. They will now spawn more frequently in settlements which have situations relating to missing people, death, sickness, famine, etc. The more severe the event, the more puppets can be found.
- Cabal puppets now have a few more outfits to draw from.
- Hunter's cap now encourages other archers to attack you more often, price reduced from 1500 to 1200. Still grants +1 vision.
- Witchhunter's helm no longer grants night vision, it instead proves +5 resolve when attacked mentally (sleep, charm, horrify, etc.), this stacks with other effects of the same type.
- Removed Reclamation perk from Summoner.
- Increased Heavy Lamellar Helmet Value from 750 to 1000.
- Increased Southern Conic Helm Value from 350 to 1000.
- Noble footmen's helmet selection is unchanged, however the weight of their higher tier helmets is now much less. This means that noble footmen should spawn with the heavist helment less often and have more helmet variety.
- Concripts (polearms) should now have strictier spawnrates and not be in every battle in overwhelming numbers anymore.
- Nomads should have fewer instances of spawning elite units without outlaws/cutthroats.
- Cannibals now have a much better stat line, outperforming their butcher counterpart.
- Niqaab - Value, Durability, Fat penalty changed from 115, 50, 2 to 300, 45, 1.
- Trader origin now starts with a roster size of 6.
- Special Ammo changes:
  - Armor piercing is now +10% armor piercing, -10% damage.
  - Broad Head is now -10% armor piercing, +10% damage.
- Poison balance:
  - Spider Poison, Goblin Poison can now be applied for 0 action points during the first round of combat.
  - Apply Poison from Poison Mastery can now be applied for 0 action points during the first round of combats.
- Great Khopesh:
  - Now has +5 Fatigue built on skill usage just like Orc Weapons.
  - Reduceed the base fatigue cost of its Cleave skill from 18 to 15 (will now be 20 total with the +5).

**Art**
- Widow, Master Archer and Berserker now have new background art.

**Misc**
- Disabled map sliders for the time being. This is a temporary change to help us assess what is causing the crash during saving bug.
- "Reinforced flail" (from file: legend_reinforced_flail) has be renamed to "Reinforced Improvised Warflail" and had its description updated to match to avoid confusion with the vanilla reinforced flail.
- Witchunter helm now named Witchhunter's Capotain (its not a helmet).
- Changed a few icons on Jester, Witchunter and Hunter Hat tooltips to make them more visually descriptive.
- Removed a named leather jacket spawning from "ragged_dark_surcoat" itemlist.

**Fixes**
- Major fixes with hiring and upkeep cost code across all backgrounds - loading a save was causing Daily Wage changed by Origin to be reset, which voided the reductions. This is now fixed.
- Cultist hood crafting is now tweaked - they should now craft correctly and at the correct costs, same goes for cultist leather armour with penance.
- Penance and dedication perks now state they unlock crafting recipies if taken.
- Magisters and husks now have a tooltip on their background hover that says they are not eligible sacrifice members.
- Fixed typo in nightwatch background that caused some towns to not load.
- Fixed an error in the log that appeared when the possessed zombie died and the turn switched to another actor.
- Fixed the Voice of Davkul skill not affecting any cultists except converted cultists.
- Fixed the Song of Life skill providing double the healing than intended.
- Fixed Embalmed Nobles sometimes spawning without a weapon.
- Fixed Unarmed Mastery bonuses not being applied correctly.
- Fixed Parrying Dagger Effect giving wrong defense values.
- Fixed some typos in Ranged active skill tooltips.
- Fixed the Tumbleperk reducing the AP cost of all skills.
- Fixed the female_slave_southern_background missing the Slave background type.
- Fixed map generation typos.
- Fixed a typo Bascinet name.
- Fixed an error in using the Scry skill.
- Fixed Double Mail Attachment having the wrong durability.
- Fixed the Fatigue Cost reduction/increase from items e.g. orc weapons or named weapons not being applied properly.
- The normal beggar commander background tooltip no longer says that the beggar can evolve by killing enemies (as this mechanic is only in the Scaling Beggar).
- Leech Peddler: flavor text typo and clarity fixes.

**For Modders**
- perk_legend_specialist_ninetails_skill & perk_legend_specialist_ninetails_damage files now use ::Const.Items.ItemType.Cultist in all flails and items they affect, rather than listing the items one-by-one.
- Widow, master archer and berserker background .pngs were not named as they should be, now corrected. (EG. Was: "widow.png" | Now: "background_widow.png").
- Changed the code of how Legends Settings are handled (settings are now in a table instead of array). See `new_campaign_menu_module.nut` and `new_campaign_menu_module.js`.
- Updated MSU to v0.6.23.

## 15.0.1.23
**Misc**
- Bandit Raiders and Veterans now can spawn with Barbute helmets.

**Fixes**
- Lowered the spawn rate of slave units spawn in southern armies (lowered the maximum party power for them to stop spawning).
- Fixed Recruited/Dismissed bros reappearing in the town's roster after leaving the town and entering again.
- Fixed the Try Out status of recruits resetting after leaving the town and entering again.
- Fixed the bonuses from the Flesh Mortification perk being swapped between min and max.
- Added missing mini icon for the omens effect.

**Modding**
- Updated to MSU v0.6.24. See MSU Changelog and Documentation.

## 15.0.1.24
**Balance**
- Druid tweaked:
  - Now fills a support role rather than frontline powerhouse.
  - Starting stats reduced. Stamina favored for spellcasting.
  - 2 stars in Stamina as opposed to 3 in Melee Skill and Hitpoints.
- Cannibal event score halved and now will only trigger once.
- Removed halberd from Billman spawn.
- Removed an armor set from Knights that was only 200 body armor.
- Removed a helm set from enemy Zweihanders that was only 70 armor.
- Increased Minstrel and Troubadour hiring cost from 65 to 665.
- Increased Troubadour daily cost to 19 to match with that of Minstrel.

**Fixes**
- Fixed equipping a Witchhunter Helmet making it impossible to load saves.
- Fixed the Ranger and the Druid scenarios not having the correct world map movement speed.
- Fixed tooltip descriptions for armor piercing and broad head bolts and arrows.
- Improved tooltip of poison actives to state that it costs 0 AP if used on round 1 of combat.
- Appetite of a donkey graphic had the wrong filepath and wouldn't be displayed.
- Witchhunter typo fixed in background.
- Drunk nobleman event for Noble origin typo fixed.
- Fixed the missing mini icon brush for the Legends graze effect.


## 15.0.2.0
**Armours**
New armours made for southerners thanks to @Theamson, @traze and @citreneking, these outfits have been assigned to their related groups.

**Art**
Invictus trait now has a new art asset.

**Balance**
- Goblin overseers now have true believer as standard.
- Goblin shamans now have true believer as standard.
- Goblin ambusher Resolve changed from 45 to 55.
- Goblin fighter Resolve changed from 55 to 65.
- Goblin wolfrider Resolve unchanged.
- Goblin leader & shaman Resolve changed from 70 to 95.
- All the above should stop goblins from routing in such large numbers so easily.
- Orc Elites no longer randomly spawn with named weapons, however they can still spawn with named heavy shields at random.
- Husk background nerfed slightly.
- Named blacksmith hammer armour damage multiplier reduced from 4.0 to 2.5.
- Crucified crusader now loses battleforged & hammer perks, gains medium armour perks and has cleaver mastery, small stat changes to compensate.
- Harvest rock, tree and bush skills removed - they proved hard to balance and could cause crashes. You can still gain materials by assigning bros with these specialist perks to the gathering tent.
- Damage specialist skills (milita spears, pickaxes, shivs, etc.) up from 4-12 to 6-16 skill with the specified weapon, applies 35% bonus (2-7) instead of 25% to similar weapons (does not apply to whips, instruments or slings).
- Swapped Longsword and Greatsword durabilities to make more sense according to the tiers of the weapons. Longsword now 60, Greatsword 64.
- Fencing Sword durability buffed from 48 to 56.

**Fixes**
- Husk background had two items that would not appear and cause errors, these are now fixed.
- Greater evil strength gain set to 0 when a town is destroyed (was 20), this is a temporary fix for the greenskin crisis becoming too big to handle. Will be revisited later.
- Hunter's cap no longer has two lines about it granting +1 to vision.
- Fixed max of 25 units even though it should allow up to 27 units

**Typo Corrections**
- Push forward skill now no longer states it gives 10 ranged skill.
- Ironmonger background had a few typos, that are now corrected.
- Blacksmith typos corrected.
- Specialist weapon skill write-ups have been tweaked slightly to be less confusing.

**MISC**
- There are now new tavern rumors to read.
- Re-enabled map sliders.

**For Modders**
New armour sets can now be used, their titles are:
theamson_nomad_outlaw_armor
theamson_nomad_outlaw_helmet
theamson_nomad_leader_helmet_facemask
theamson_nomad_leader_helmet_heavy
theamson_nomad_leader_armor_heavy
traze_northern_mercenary_armor
traze_northern_mercenary_cap
indebted_armor_rags
citrene_nomad_cutthroat_helmet_00
citrene_nomad_cutthroat_armor_00
citrene_nomad_cutthroat_helmet_01
citrene_nomad_cutthroat_armor_01
citrene_nomad_ranged_helmet_00
citrene_nomad_leader_armor_00

## 15.0.2.1


**Free Companies**
- Adds in a "Free Company", essentially a company like the player company that scales with the player party's strength.
- These are hostile to the player and considered rival companies, and non hostile to noble houses, etc
- Very first run thru stuff, could use things like stat tweaks/reward tweaks/new outfits/etc
- The map starts with 1 free company and after 150 days a second will appear. There's only one tier of each unit right now
- As your party grows they get more points to buy units with, but their armor starts high given there's only one tier currently
  (In relative need of some more outfits I'm currently reusing outfits, but it's tedious to put in too. Might add lower/upper tiered units if the reception of the idea is good)
- They run slightly slower + see/are seen from slightly higher ranges
- Would like specific feedback on:
  The idea of free companies like this
  Spawning too many units at once? Not enough? (Remember there currently is no higher or lower equipment tiers on each unit, i.e. no light archer it's just archer)
  Should they spawn much later in the game? i.e. the first one appears at day 100/after first crisis instead of on spawn? Maybe if we add an even lower tier of units it can spawn early?
  Anything else you can think of that helps me out

**Fixes**
Fix for 'holy flame' skill causing hangs due to being unable to find convertedcultist background type (Thanks H707).
Adv. noble background now has proper female background text is spawning as a woman, thanks to @Theplahunter for the writing.
Magisters and Lurkers now have flail perktrees, which makes them more in-line with all the other cultist backgrounds.
All crafting items added by legends had a bug that caused them to not display the "is used in crafting tag", this is now resolved.
Violent decomposition skill possibly fixed and has been put back into puppet master background for the cabal origin (Thanks H707).
Necrosavants and necrosavant lords were not spawning with named weapons properly. They should now be registered as champions correctly.
Doublestrike effect now has new art.
- Fixes some issues with outfits causing lockups
- Moves some new cutthroat armor to outlaws for being too heavy
- Fixes unarmed lunge skill tooltip

**Changes**
- Makes the 'cost' of a spider slightly higher, so you should see *very slightly* less of them
- Adds a few new champion bandit rabble names

**Typos**
Female thief (pickpocket) background typos corrected.
Recruiting ambition not longer refers to pre signed contracts retinue equipment as "recruiter".
Typo corrections to miner specialist perktree.
Lurker background typos fixed.
Negotiator retinue text condensed somewhat - should alleviate some text overlap.

**Crafting**
Witch hunter backgrounds can teach your party how to make wooden stakes. All you need is to have a witch hunter in your party and 1 raw wood (which can be gained from gathering in camp).
Warlock hood recipie changed to include human carrion instead of bones, allowing it to be craftable again for the cabal origin.
Warlock hood and cloak have been slightly tweaked in cost for crafting.

**Balance**
Bear aggression for hitting allies with aoe attacks halfed (1.0 --> 0.5), should stop more serious issues like bear claws being used when 2 allies are in the strike zone.
Cultist sacrifice event minimum cooldown increased from 10 days to 15.
Pies, pudding, porridge, beer, wine, mead and preserved mead now cannot be sold at a direct profit. This should balance out issues with players making upwards of 1K a day just by hunting and gathering.
Injury (not healing) rates while in camp have been reduced somewhat. The multipliers are (before/after); 0.0/0.0, 0.10/0.08, 0.30/0.15, 0.50/0.25. - This will put greater need on temples for fixing injuries rather than them becoming a useless fixture.
Cooking equipment follower no longer gives a healing boost. Provision lifetime is increased by 1 (from 3 days to 4 days).
Great khopesh durability changed from 50 to 54.
'Cheer on' perk now gives 2 action points. The user now only uses 1 action point to cheer on an ally (was 3) and costs 5 fatigue (was 15).
Cabal origin spawnrates for permitted recruits evened out a little more - cultists will spawn more often and puppets slightly less often. Graverobbers/diggers are between the two.
'Penance' perk now adds +5% maximum damage for every hostile entity you are engaged with adjacent to you.
Penance now no longer works with sackcloths, leather wraps and robes.
Necrosavant champions now have the potential to get 2 handed named cleavers (low chance) instead of 1 handed named cleavers.
Necrosavant lords will now spawn with named cleavers correctly, they also gain terrifying visage if they are a champion (lol, lmao).
Low zombie spawn decreased from 4 AP to 3 AP, now costs 10 fatigue. Has a better selction of equipment. Has nine lives.
Medium zombie spawn decreased from 5 AP to 4, costs 20 fatigue (from 25) and 20 hp to summon (from 25).
High zombie spawn decreased from 8 action points to 6. Now costs 25 fatigue (from 35) and costs 30 hp to summon (from 35).
High zombies will no longer have a chance to spawn without a helmet, have slightly better selection of weapons.
Medium zombies have a better variety of gear to choose from when spawned.

**Origins**
Militia origin now have access to a new background; The Man(woman)-At-Arms.
The Man-At-Arms is a hardened veteran of many battles, or rather, many battles by militia standards. They're strong fighters with a much wider skillset than their militia counterparts with the stronger resolve to boot. But some fights have taken a toll on their body...
Militia origin malus for relationships with nobles decreased from 0.2 reputation loss to 0.1 reputation loss, which should make getting noble related ambitions completed more easily and less of a slog.

This background can turn up in any town, but is quite rare to find. Only availible to the militia origin.

**Art**
New background art for the Man-At-Arms.
New art for doublestrike effect, contains mini also.

**FOR MODDERS**
Strings.nut has now been reordered to hopefully be more helpful to navigate. Perk names have been filed by category with comments as needed.

**MISC**
Risen legion scenario is now marked as [Beta] (so stop fucking asking me about it).
Brigand veterans and raiders now have a chance to spawn with a two handed club in addition to their normal weapon rolls.
Cultist is now a Lowborn, in addition to being an outlaw and cultist type.

## 15.0.2.1b
**Free Companies**
Free companies now show up after day 100 : This will be changed back a bit further later maybe
  (Only one shows up at all now, instead of showing up a second one on day 100)
Potion brewer perk description now correctly notes the amount of apothecary levels for upper level potions, notes the difference between brewing and apothecary leveling

## 15.0.2.1c
**Fixes**
- Free companies no longer throw a ton of errors when they haven't spawned yet (lol? oops)
- Penance perk no longer crashes when leaving combat
- Layers aren't split in half anymore
- Fixes cheer on only giving 1 ap

## 15.0.2.2

**Free Companies**
- The first company now spawns on day 80
- A second company spawns on day 100
- [There's some reasonably undocumented ways to make your own if you really want to jump the gun right now and add themed companies]
- Free company units now have randomized perks available to their own class, e.g. spearmen can roll the early game spear perks
- Added in a few more free company names

**Throwing Spear**
- Throwing Spear converted to use ammo and be refillable.
- 1 ammo max and costs 6 ammunition to replenish.
- Value changed from 80 to 400.

**Fixes**
- Adds some capitalization in to some perks names
- Fixes issues with Penance.
- Improved tooltip for halberd smite to state it has a 2 tile range.

**Typos**
- Runes no longer state that they will be consumed on being used with equipment, unless they are a shield or weapon rune.
- Zombie summon tooltips updated to match the previous build.

**Balance**
- Mold carrion skill now grants 20 health (up from 10).
- Bandit spawns have been rebalanced somewhat.
- Man-at-arms daily upkeep decreased from 18 to 15.
- Man-at-arms initial cost decreased from 165 to 130.
- Nerfs the possible resolve roll on the cheaper named cloak
- Minstrel War Chant now only recovers 3 fatigue per ally instead of 5.

**Events**
- Man-at-arms and leech peddler have been added to some settlement events when playing as the militia origin.

**MISC**
Traveler's bags no longer use the resolve icon on their stash capacity tooltip line.
Men-at-arms now have blue armbands.
Donkeys now cost no upkeep

## 15.0.2.3

**Free Company**
Adds in outfits for the following:
  Longbow, Billman

Adds in the first "Custom" company:
  Gilded company -> Just has a custom leader outfit, it's so tedious making these outfits. Leader is decked out in gold though

Adds in lower tiers for the following units:
  Archers, Spearmen, Leader
These use lower tier "catch-all" outfits currently and have lower perk purchasing power + lower stats + can only roll the tier 1 weapons (short bow, spear, etc)
The catch all outfits are basically just randomized nonstyled outfits that would kinda look like your first 25 days or so
Because these are in I'm testing out spawning at day 0 and the next two on day 100/130 (3 is probably too many companies)
The low tier spawns include mostly just low tier archer/spearmen and a single low tier ringleader, (he has a 33% chance to have a katar lol i just think it's cool)

Free company units now have randomized perk allotments. Each unit has a purchasing power and will randomly assign itself perks. Some perks are coupled, e.g. spears getting both damage+matk, but cannot roll one individually, it must purchase both

I'm stressing here that it takes like an hour for 2 units assuming I only need one outfit per unit, *eventually* there'll be more than default brown but I make no promises for how soon

Fixes being able to see them all the time, lol

**Fixes**
The cultist robe blueprint granted by penance now no longer requires a sackcloth, it now requires 1 cloth (bringing the total requirements to 1 cloth and 1 furs). This was mainly due to confusion with the varients of sack apparel in the game. Crafting cost reduced.
Recruits in the militia scenario no longer get two seperate positive moodlets when joining the company.
Militia recruits no longer can have fear of nobles, as this would conflict with their hate of nobles garenteed trait.
Man-at-arms *should* now actually spawn with a blue band, not a red one.
Man at arms doesn't get a new injury every save load
Fixes the porridge skill and the beer buzz tooltips to be accurate to actual %s

**Changes**
Contract-selected bandit and barbarian settlements shouldn't spawn roaming parties anymore
Some more spawnlist changing, should see rabble again, maybe for too long.
Removes darkened equipment on human enemies

**Balance**
Cheer on range reduced by 2 (from 1-3 to 1), now costs 30 fatigue (from 5), action point cost raised from 1 to 4.
Inspire range increased from 1-3 to 1-4.

```Luft's Rationale; cheer on was made to be overpowered by design last patch to test the waters of how flexible people were to more minor skills if the reward was great enough. Cheer on now works as a more localised inspire, having less range and greater fatigue cost but providing a better short term benefit than inspire does. Inspire costs almost all of your AP, but provides a better benefit for longer battles due to having less fatigue cost.
Inventor is now classified as a lowborn.```

'Hate entity' traits now provide +10 resolve, +5% melee and +5% ranged skill. Likewise, 'Fear entity' traits do the reverse, providing -10 resolve, -5% melee skill and -5% ranged skill.
Nachzehrer trophy necklace now reduces resolve of enemies adjacent to you by -3.
The gatherer building has now been tweak for yields from timber and ore hunter perks. Both rough wood and peat bricks may be found more commonly from both respective skills, however quality wood and uncut gems are the same chance as before - this should alleviate issues of players struggling to get raw wood and peat bricks.
Bandit warlords now have much heavier armour choices to spawn with, bandit leaders also have a few heavier outfits to spawn with but also can spawn with medium armour still.

**Typos**
Rust skill now states it uses (current) inititive to calculate damage.
Witchhunter hat typo corrected stating it still gave nightvision.

**For Modders**
The hidden peasant trait used by miltia now removes the fear of nobles trait using the onadded function.


## 15.0.2.4
**Free Company**
Slayers now have 30% chance for a Kite Shield, 30% Heater Shield, 10% Net, 30% No secondary item
Footmen now don't have nets at all, 1/3 chance for each kind of basic shield (Kite/Heater/Wooden)

- Takes free companies out for a bit, they'll still exist if they spawned in your world but I have some checklist of stuff I need to work on before these guys are ready I think. Happy with the general proof of concept so far.

**Fixes**
Switching out layers from armor (either in the stash or on a person) now causes the removed piece to be put in the stash place of the new piece, instead of just being placed in the first open slot
Fuck it. Militia now should defnitely have blue armbands for men at arms because I added them in 3 differant places this time. Im done being merciful.
Noble's cousin now has the same excluded trait rules as the noble commander, this will also stop them spawning with loyal and disloyal traits at the same time.
Minor fixes for armours that were causing hangs when fighting free company or bandits. If you don't remove your submod for this when updating to this build I will fly to your country, not enjoy your food and then shit on your doorstep.
Patched a critical issue caused by stash space modifications that would prevent players from loading the poacher scenario on legendary economy difficulty.
Fixed a bug where the Nun from the Inquisition origin would get a perk every 5 levels after 11, not 2 as she should do.
Preserver from the Cabal origin no longer spawns as male both in art and base ID.
'Meat hacker' Orc weapon no longer tagged as a two handed weapon - is now tagged as one handed like it should be.
Prosthetic limbs gained via an inventor are removed from a bro when they drink the water of life, allowing them to no longer suffer the negative effects of their prosthetic(s).
Penance now works as intended and doesn't cause crashes (thanks Zdzislaw).
Fixed Blacksmith hammers having slightly more armor penetration than shown in the weapon's tooltip.
Fixed Named Blacksmith hammers having significantly less armor penetration than shown in the weapon's tooltip.
Fixed town wealth exploit with buyback.
Hopefully fixed Drums of War recovering 8 fatigue instead of 3.

Minor fixes for armours that were causing hangs when fighting free company or bandits. If you don't remove your submod for this when updating to this build I will fly to your country, not enjoy your food and then shit on your doorstep. - Luft
Gathering Tent shouldn't just hand you free raw wood anymore, as we've recently added protection to your battle siblings woods.
  (The actual formulas for calculating Quality Wood/Gem drops are the following)
  -500.0 / (levels.Woodsman + 60) + 10 > ::Math.rand(1, 100) :: after this procs if you have a collective level of 11 for Woodsmen/Miners it guarantees a Wood/Gem, otherwise it's a 1/3 chance
  (Actual formula for calculating Raw Wood/Peat Bricks)
  -300.0 / (levels.Woodsman + 60) + 10 > ::Math.rand(1, 100); :: Same 1/3 as above but it requires a collective level of 6 for a guaranteed one

**Balance**
Men at arms now have marginally better stats.
Brothers with the scholar perk can now find 10% more loot after battle. Stacks additively.
Push forward now grants +10 melee skill, +5 resolve and +3 melee defence to allies within 4 tiles. Cost decreased from 6 AP to 5 AP.
Incoming now grants +5 ranged skill, +5 resolve and +10 ranged defence to allies within 4 tiles. Cost decreased from 6 AP to 5 AP.
Favoured enemy: swordmaster event tweaks; event cooldown reduced from 60 days to 45 days. beforehand you had to be 10 tiles or more from a settlement for this event to trigger, it is now 8. The brother with this perk must be level 10 or higher to trigger this event now.
NPC militia no longer can spawn with a wooden stick. Instead they can spawn with a saw.
Bandit and nomad spawns rebalanced again, this time using a differant technique. Please report feedback on balance.
Blacksmith stats adjusted: Lost capability as a fighter, gained more stamina.

Inventor's prosthetics now are more balanced when it comes to cost, previously they were all 1000 gold and 20 tools each, with a cooldown of 30 days. Now they are;
```
Finger = 225 gold, 5 tools. Cooldown 20.
Ear = 350 gold, 5 tools. Cooldown 25.
Eye = 600 gold, 5 tools. Cooldown 30.
Nose = 800 gold, 10 tools. Cooldown 35.
Foot = 1000 gold, 10 tools. Cooldown 35.
Leg = 1400 gold, 15 tools. Cooldown 40.
Hand = 1750 gold, 15 tools. Cooldown 40.
Forearm = 2000 gold, 20 tools. Cooldown 45.
```
Each event has been altered slightly in terms of requirements, for example, a missing finger has a lower needed level of crown and tools to be availible to trigger, because it requires less of each than any other injury.

Paint is now no longer a tool, it is a trade resource. All paints have a resource value of 2, except paint remover which is 1. It's type affects it's value, but the dyes required to make them have increased in many cases;
```
Paint remover = 150
Black paint = 160, 1 dye
Red paint = 270, 2 dyes
Orange and red paint = 380, 3 dyes
White, green and yellow paint = 520, 4 dyes
White and blue paint = 645, 5 dyes
Paint set = 760, 6 dyes
```
Dyes have been reduced from 400 value to 110 to allow players to use them to craft paints if they have the requirement(s). Making paints from monster parts is still possible, but now requires a beast slayer background to be present. Costs for crafting paints at a taxidermist universally reduced. Making paints from dyes requires a brother with the scholar perk.

**Typos**
Militia scenario starters now have gender neutral background text.
Cut down negotiator follower (meeting point) retinue text so it doesn't run off the screen anymore.

**New weapon; The Slingshot**
The slingshot is a short ranged weapon that does less damage than the sling, but it's compactness and power can cause great damage and confusion. Slingshots are produced by fletchers and can be found in the hands of poachers. Slingshots benefit from all ranged skills and sling perks. Slingshots are light and require both hands free to use. Art should be credited to Von krolock.

**For modders**
Slingshots do not have a working AI package yet. I tried to get it working but encountered a few issues with it. Please DM me if you'd like the error logs of these tests - Luft.
For now, slingshots should NOT be given to the AI.
Asset_manager's function updateLook now check all origins for updateLook. This means updateLook can be used in a file without needing custom brushes after camping (Thanks to Taro).

**Misc.**
Inventor prosthetic events now have new event text.
Paints have new description text now.
Added in one new tip of the day.
The legendary contracts has a significantly lowered score (Should pick them WAY less now)
  -> If it's still too common let us know

## 15.0.2.5
- Champion Orc Behemoths no longer have adrenaline.
- Consumable items can no longer be used infinitely.
- Doublestrike should have its own effect icon now.
- Drill sergeant follower (training dummies) from the retinue no longer accepts temporary injuries on the listed backgrounds to buy the retinue.
- Bandit rabble should now spawn in bandit groups.
- 'Schrat racial' now takes into account the ranged cascade skill.
- 'Night owl' trait didn't do anything before, it should now be working as intended.

## 15.0.2.6
##The ImPossible Circus##
**Troupe**
- Tavern rumours and drinks are half price as troupe, and you're less likely to get drunk from each round in the tavern.
- Troubadours are better differentiated from minstels. They are actors and dancers with more well rounded stats
- illusionist  Has more ranged skill, begins in the back row with a slingstaff, has the fast tree instead of organised and occassionally has premonitions. Is better at ranged, but worse hitpoints and stamina. Begins with revolt instead of entice Revoltecfatigue reduced from 25 to 15
- Troupe has a chance to find another illusionist at a fair
- New event between juggler and minstrel or troubador resulting in skill increases or injuries
- New event between minstrel and troubadour resulting in an occassional mood lift

**Instruments**
- Drums and lute s hit for less but cost less AP and can be used one handed
- Named lute cost, AP and damage reduced
- Drums  count as a staff isntead of a mace, lutes are still maces, so your choice of instrument makes a bigger difference
- Bardbarian drums now drop as loot and are two handed drums. beware, they can also be used against you.
- Lute Solo max damage reduced from 20 to 10

**Jugglers**
- Now have better fatigue, slightly better ranged and lower bravery and hitpoints
- Now guaranteed dagger tree instead of slings. Starts in troupe with javelins
- Leap moved to T1 - fatigue costs halved, and then each point of armor weight increases the fatigue cost. Staff mastery increases its range by 1 tile while wielding a staff.
- Rotation added at T3
- New Perk Twirl added at T4 - upgrades Rotation to optionally target enemies
- New Perk Backflip at T6 - upgrades Footwork to two tiles
- Tumble at T7 now also halves the fatigue cost of Rotation

**Balance**
- Southern slaves rebalanced slightly to be more in-line with their rabble cousins.
- Brigand army contract has been overhauled somewhat. The payout should now be more reasonable and a few typos have been corrected and flavour text restructured. There will always be one warlord that spawns and no more. This warlord will have a mix of vets, marksmen and occasional monks as a personal guard, dynamic spawns will then add to that group.
- Noble house slingers have had their stats adjusted and sling damage perk removed - this should hopefully make them less frustrating to fight.
- Peasant versions of the witchunter, blacksmith and squire have been added into general circulation with roaming peasant groups.
- Southern Arena fights now should scale dynamically based on difficulty factors and are no longer fixed like vanilla. This will make arena fights marginally easier early on and much harder later. (Highly experimental right now, let us know of the balance with the spawns).
- Hold the line now gives +10 Melee defence, immunity to knockback/grab and reduces overall damage taken by 10%. Hold the line costs 9 action points, 30 fatigue and has a range of 4 tiles.
Experimental: High tier ghouls (capable of swallowing bros) have been increased in cost for non-hexe parties. Medium tier ghouls lowered in cost slightly. This may help with too many high tier 3 ghouls at later levels.
- Black monolith garrison buffed. Adds in a few legends enemies to the roster.
- Witch's hut greatly buffed. Now includes various legendary monsters (calm down it's not 11 stollwurms).
- 'Obsidian Dagger' item considerably buffed.
- The Escape Artist perk now reduces the Action Point cost of breaking free from a net and helping an ally break from from a net by 1.

**Bandit Warlord Rebalance**
- Overall, Warlords are now stronger and more independant entities that act as a hardpoint in a garrison. Warlords still carry named items.
- Warlords now have 'Rally the troops', 'True believer', 'Lone wolf', 'Composure', 'Underdog' and 'Full force' by default.
- Warlords get 'Battleheart' on legendary combat difficulty.
- Xp reward upped from 800 to 1000.
- Action points increased from 9 to 11.
- Hitpoints from 200 to 225.
- Resolve from 140 to 180.
- Melee skill from 110 to 135.
- Melee defence from 30 to 45.
- Ranged defence dropped from 30 to 25.
- Initiative from 170 to 185.
- Fatigue recovery rate from 25 per turn to 30 per turn.
- To compensate for these buffs, Bandit Warlords now only spawn in forts and other garrisons, not in roaming parties. Their cost for spawning is now higher than normal and capped to avoid multiple warlord spawns.


**Fixes**
- Alps now have resistance to the ranged cascade skill in their racial files.
- Fixed an issue with drill sergeant follower (training dummies) in the retinue giving errors (REMOVE YOUR PATCH FROM LAST BUILD).
- Fixed legend chain skills (flail and hook) being 4 range instead of 3.
- Prayer of faith perk now harms normal cultists and converted cultists as intended.
- Fixed a potential issue where, in theory, a donkey bought by the militia origin could have a red armband due to it being tagged as lowborn.
- Implemented a bandaid fix for the gatherer tent in camp. Hopefully this does the trick.
- Fixed Inspire active skill ID. The wrong ID was causing the active skill to persist even after the perk was removed from a character.
- Fixed the Tumble perk not reducing the Fatigue Cost of skills e.g. Lunge.

**Typos**
- Corrected the language of the parrying dagger description somewhat.
- Made the 'Avatar' trait more obvious in its effects via tooltip.
- Prayer of faith perk now states that it hurts cultists rather than "not working" on them.
- Corrected an incorrect tooltip on 'Field triage' perk, also cleaned up the tooltip it uses.
- 'Fearsome' perk now stipulates that it only triggers once per attacker.
- Minor typo changes to 'meat hacker' weapon.

**For Modders**
- Donkeys are no longer lowborns.
- The militia origin now detects 'stabled' characters and does not move them to garbage on creation.
- Updated MSU to v0.6.26. Check MSU changelog of v0.6.25 and v0.6.26.

## 15.0.2.7
##Juggle This##
- Fixed syntax error in Juggler Background.
- Reverted arena scaling due to bugs.

## 15.0.2.8
##Of Farriers and Flames##
**Balance**
- Blacksmiths can now spawn as females, which are known as Farriers. This is primarily to alleviate the issue where the Sisterhood origin could not craft most of the legendary items without a blacksmith present.
- Blacksmiths are now tagged as lowborns, which allows the militia origin to craft legendary armours.
- Mummies and Alps now receive 1.25x damage from burning damage.

**Fixes**
- Recover should now calculate fatigue recovery correctly.
- Fixes a critical issue in the militia origin.
- Fixes an issue that caused blue armbands not to spawn on men-at-arms.
- Fixed, cleaned up, and improved the tooltips for Hold the Line perk, status effect and active skill.
- Mummies now apply the curse even if an actor kills them without an attack.
- Converted the racial skills to now use MSU based damage type system for damage reduction. This ensures a much more consistent damage resistance system for entities such as skeletons, mummies etc.

**Typos**
- Avatar trait tooltip fixed.
- Crusader scenario text typo fixed.
- Typos corrected when a player hovers over free or locked space in the retinue menu.
- Fixed incorrect tooltip on white wolf mantle attachment.

## 15.0.2.9 - All Fun and Games

- Fixed an issue with the minstrel_and_troubador event causing events to break.


## 15.0.2.10 - A Promise Unfulfilled
**Fixes**
- Fixed being able to equip layer items
- Fixed more infinite consumables
- Fixed web skill showing damage values in the tooltip
- Disowned noble background may now spawn as a full female background, named disowned lady.
- Fixes an issue with the troubadour vs. juggler event.
- Fixed Double Strike mini icon not appearing.
- Fixes an issue where possession was not being dismissed when combat ended.

**Text**
- Added fluff to perk descriptions of Mark Target, Danger Pay, Hold the Line, Forward Push, Bribe, Return Favor, Perfect Focus, Rotation, Footwork, Debilitate, Indomitable, Rally the Troops, First Aid, Sundering Strikes, Bloody Harvest, Immovable Object, Executioner, Steel Brow, Anticipation, Double Strike, Vengeance, Ballistics and Battle Flow.
- Added detail to perk descriptions of Revolt and Entice.
- Improved grammar in Peddler Deal event.

**Typos**
- Fixed an issue with player avatar trait not displaying the information correctly.
- Fixed a few typos in the legends tournament event.
- 'Hunting mummies' contract typos fixed.
- A couple dozen typo fixes thanks to Dimon485.

**Misc**
- A few more tavern rumors have been added.

**For Modders**
- Background parameters such as IsLowborn are now automatically transformed into the BackgroundType system, via convertToBackgroundType() running during a create hook
- onUpdateDraftsList now has Gender as an optional parameter
- These changes improve compatibility with mods
- Removed the `findPerk( _perk )` function from character_background.
- Enhanced the functionality of the `getPerk( _perk )` function in `character_background`. It now takes either a string or a perkDef as its argument and returns the perkDefObject of the perk from this character's perk tree if it has it.
- Implemented `addScenarioPerk( _background, _perk, _row = 0, _addSkill = true )` function in `starting_scenario`. This function should be used to add origin-specific free perks to characters. `_background` is the background of the character, `_perk` is a perkDef, `_row` is the desired row on which to add the perk, note that if the perk already exists in the character's perk tree then `_row` is ignored and the perk remains on that row. `_addSkill` will also add the skill to the character if true, and if false then only adds the perk to the perk tree but doesn't give the perk to the character.
- Added `_isRefundable` argument to the `addPerk( _perk, _row = 0, _isRefundable = true )` function of character_background. The argument defaults to true. If it is set to false, the the perk won't be refunded during `resetPerks()` of actor.
- An existing perk in the perk tree can be made non-refundable by accessing it via `getPerk` to get the perkDefObject and then setting the `perkDefObject.IsRefundable` boolean to false.
- The `onBuildPerkTree` function of scenarios is now called after the perk tree of the character is built, and hence the `PerkTree` and `PerkTreeMap` members of `character_background` can be accessed during this function.
- The Legends version is now saved in the savegame metadata and will be printed in the game log when saving and loading a save file.
- Improved automatic formatting for perk tree mention in perk tooltips.
- Modding: Updated MSU to v0.6.27.

## 15.0.2.11 - Bastard Blades

*New Features**
- Added functionality to remove all layers from an equipped item. (Shift + Right Click)
- Added functionality to equip layers on armor in the stash. (Hold Shift and drag onto a base layer in the stash)
- Added tooltips and new mouse icons for the above functionality.
*Thanks to Taro for these additions!*

**Infantry Axe Rework**
  • Now has the skills Chop(4AP), Split Man(6AP) and Split Shield.
  • Damage: 50 - 70
  • Armor Ignore: 35%
  • Armor Efficiency: 125%
  • Value: 1950

**Longsword Rework**
  • Removed the Swing skill and replaced it with Overhead Strike.
  • Increased headshot chance to 10% from 5%.
  • Fixed Slash skill having 20% armor ignore instead of the intended 25%.

**Balance**
- Armor Piercing Bolts now increase armor penetration damage by 20% (up from 10%), but reduce overall damage by 15% (up from 10%).
- Mercenaries slightly buffed
  • Low level mercs: gain overwhelm, backstabber and a small chance to spawn with heavier armours. Loses battleforged unless on legendary difficulty, gains nimble. Hp raised from 90 to 110, melee defence raised from 20 to 25.
  • Normal mercs: gains smashing shields, crippling strikes. Hp raised from 90 to 110, melee defence raised from 20 to 25.
  • Ranged mercs; gains nine lives on legendary difficulty.
  • Mercenaries have a *small* chance to drop additional loot like silverware, treasure and other trinkets. These only drop from battleforged mercs, not low level light mercs or ranged mercs. Loot based perks and origins (see; raiders origin and scholar perk) can increase these droprates.
- Tweaks made to legendary bandit contract spawnrates and rabble in general. Thugs and low level archers will no longer spawn in the legendary brigand contract location. Rabble should now spawn as normal.
- ALL named shields have had their base durability increased by their current durability divided by 4, then that value added to their current durability. At lower levels, even basic named shields are getting 11 or more extra base durability. This is before random modifiers are applied, which may increase this value further.
- Improved Resilient (holdout) perk. Now grants +8 health (from +6) and raises the chance to survive after being struck down from 33% to 66%. This stacks with other sources of the same effect.
- Undead shields (decayed) lose a small amount of durability but are lighter than their other named counterparts under this change.
- Living tree shield durability increased from 40 to 60.
- A few inconsistences with shield stats have been cleaned up.
- Cultist scenario has had a few equipment tweaks - there is now less forced equipment when starting this origin which should make the special cultists at the start more useful.
- Mixed up the low level mummy weapons a bit more. They will now spawn with ancient spears and swords in addition to their brass khopesh.
- Disloyal trait now gives +10 melee defence when retreating, in addition to it's old effect.
- Distracted effect (see: throw dirt) now has synergies with 'Deathblow'.
- Nimble perk now provides +10% threshold against injury effects (stacks with other sources, like steel brow).

**Improvements**
- Improved Crusader Intro event text.
- Added fluff to perk description of Big Game Hunter.
- Updated bases for Troupe, Beasthunter and Crusader origins.
- Improved Fearsome perk description.
- Mummy Curse will now stack inside one status effect, instead of multiple instances of it. Also updated tooltip to mention target attraction.
- Changed Man at Arms to Lowborn and updated the way for it to get blue armband in Militia origin.

**Fixes**
- Possible fix for missing textures on reload. Please report any performance instability to us or missing textures on reload.
- Scenario mode will now work properly.
- Fixed Trader origin wrong variable causing it to not be loadable.
- Fixed Ranger origin wrong variable causing it to not be loadable.
- Fixed Crusader scenario so that only Crusader type backgrounds get the Fortified Mind perk. All backgrounds will still get the perk available in their perk tree.
- Fixes runaway harem event.
- Fixes orientation data for some enemies that were facing the wrong way.
- Berserker background graphic now slightly larger and better definition.
- Fixed Barbarian Drum graphic not showing in-game.
- Fixed item logspam.
- Fixed Unarmed Lunge perk not removing the active skill upon perk removal.

**Typos**
- Corrected typo in militia scenario text.
- A dozen more typos corrected thanks to Dimon485.
- Added in more lines to Favoured enemy skills which stipulates that the base and scaling modifiers are seperate things.
- Corrected a typo in 'archery stunt' event.
- Fixed type in Crusader Intro event text.

**For Modders**
- addScenarioPerk will now only mark the perk as non-refundable if it actually also added the skill.

## 15.0.2.11a - Bastard Blades
- Fixed issue causing infantry axes to crash the game.

## 15.0.2.11b - Bastard Blades
- Reverted fixes to scenarios due to lingering bugs.

Hey you. How are you doin'? Don't know what you're doing down here. All the new stuff is up there. ^
