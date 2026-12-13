20.0.0 - Professions & Protectors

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
- `Retaliation` - renamed from `Return Favor` so it no longer shares a name with the Shield perk, now has 25% (75% with mastery) to stun or else apply daze if you get missed by a melee attack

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
- `Orc Elite` - are now called `Orc Dreadnought` and gain `Charge`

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
- the Living Greenwood Tree Shield no longer loses its icon and look in the crafting preview and when crafted
- `Evasion` can no longer be used with a total armor weight above 30, as its description says
- possessed undead with an injury that lowers Action Points (like a dislocated shoulder) now get 12 minus the penalty instead of being stuck at their injured amount
- `Lunge` no longer breaks the character (invisible, no more animations) when its target dies before the lunge arrives
- fixed a crash when a hostile party was revealed close to the player with `Pause On Enemy Sighted` on, the pause now waits for the main thread
- fixed the daily update (wages, mood, food) stopping with an error when a brother with a daily medicine cost was in the company
- the ranged mastery ambition tooltip now lists sling mastery too
- the possible roll shown for armor penetration on named weapons now includes the bonus the base weapon already has (e.g. skull hammer, 68% - 76% instead of 58% - 66%)
- the named rusty warblade keeps both of its named rolls, damage, durability, weight and armor penetration rolls were reset after being rolled
- fixed the hire screen not opening when a recruit in town was missing its hidden attribute range data
- fixed undead brothers with Rotting Flesh losing 5-20 hitpoints every day even when the company had medicine. They now use 2 medicine per day (1 while a Preserver is in the company) and only deteriorate when there is not enough
- fixed the Large Quiver of Bolts, Large Powder Bag and Heater Shield recipes not needing their profession (Leatherworking for the first two, Woodworking for the shield) like the other quivers and shields do
- Fixed the game getting stuck on an empty screen when enemies re-engage right after falling back from the combat dialog at high world speed
- Fixed the Stronghold compatibility patches for constructing a building and repairing an item in the base not being applied
- Fixed the Redback poison tooltip not showing in how many turns it wears off
- Fixed a goblin without body armor becoming unkillable when shot dead with an arrow or javelin
- Fixed an error when a Necromancer dies or leaves right after his possession of an undead ends
- Gut no longer stops the other skills of its weapon, like Stab, from hitting the head
- fixed saves breaking after a background change event (King's Guard, blighted militia captain, Muladi trials, nomad slave conversion, cultist puppet) when the new background was added before its perk tree was built
- fixed a rare crash in the turn order bar when moving and picking a skill at the same moment
- Fixed Rusted Mail Patch sprites being stretched, most visibly over the whole corpse
- Fixed Anticipation not using up a charge when it blocks all of a hit's damage, so a character with 100+ Ranged Defense took no damage at all
- Fixed saves made while camping getting cut short, and then failing to load, when the crafting tent had crafted something it could not reload
- Fixed a soft lock when the poachers offered to join a beast hunt while the company was camping
- Fixed hostile free companies showing as neutral after loading a save until the game was unpaused

### For modders:
- Barbarian Runechosen pick their runes from `::Legends.Runes.Runechosen` (`Weapon`, `Body`, `Head`), so mods can add their own runes to it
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
