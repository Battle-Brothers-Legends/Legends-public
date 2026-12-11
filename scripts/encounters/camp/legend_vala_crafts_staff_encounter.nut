this.legend_vala_crafts_staff_encounter <- this.inherit("scripts/encounters/encounter", {
	m = {
		Vala = null,
		RandomBrother = null,
		RandomBrother2 = null
	},

	function create() {
		this.encounter.create();
		this.m.Type = "encounter.legend_vala_crafts_staff";
		this.m.Name = ::Const.Strings.randomCampEncounterName();
		this.m.Cooldown = 9999 * ::World.getTime().SecondsPerDay;
		this.m.SpawnChance = 75;
	}

	function createScreens() {
		this.m.Screens.push({
			ID = "Start",
			Title = "In camp...",
			Text = "[img]gfx/ui/events/legend_vala_recruitment.png[/img]{The sounds of a heated argument draw you from your tent. You step outside to see %vala% rummaging through the inventory, frantically looking for something, while %randombrother% and %randombrother2% try to talk her out of it.%SPEECH_ON%Ye, daft witch! I spent hours organizing these!%SPEECH_OFF%%vala% doesn\'t even look their way and keeps at her task, while the two watch helplessly, clearly afraid of the wisewoman\'s growing powers. You shake your head and begin to step forward to interfere, just as the vala finally pulls a gnarled staff from the mess. You decide to remain in the shadows a while longer as she plants the staff into the earth and retrieves a runestone from her tunic. You feel your curiosity swelling as she works on securing the stone to the staff's tip. Suddenly, she turns her head towards you.%SPEECH_ON%Is it nice to creep up on a lady in the dark, captain?%SPEECH_OFF%She smiles and you walk out of the shadows, slightly embarrassed, even though you are sure you have made nary a sound. She shifts her focus back to the staff and starts chanting. Slowly, the dead wood sprouts and elongates, taking hold of the gemstone. The staff shifts like wet, unnatural flesh and you find your hand grasping your sword\'s handle firmly. \n\n The movement ends as abruptly as it had began, the roots twisting and coiling one last time until it looks as if the stone had always been a part of the weapon. It looks like it is not yet done, however. %Their_vala% eyes roll back, exposing only the whites, but even in her trance, you cannot help but be impressed by the practiced grace of an artisan spinning an invisible thread.\n\nAt least a minute passes in tense silence, your men watching the proceedings intently, when finally Vala's eyes return to normal and she exhales, clearly exhausted. Where the gnarled roots once twisted, the staff is now long and slender, etched with an ornate, pulsating pattern. It hums with latent power as %vala% shifts it in her grip. After a moment, she speaks.%SPEECH_ON%It is done. The enchantment is complete. You cannot sell this, captain. You simply can\'t.%SPEECH_OFF%You nod and turn around, feeling her gaze lingering on your back as you walk to your tent.}",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "...",
					getResult = @(_event)0
				}
			],

			function start(_event) {
				this.Characters.push(_event.m.Vala.getImagePath());
				local stash = ::World.Assets.getStash().getItems();

				foreach (i, item in stash) {
					if (item != null && item.getID() == "weapon.goblin_staff") {
						stash[i] = null;
						this.List.push({
							id = 10,
							icon = "ui/items/" + item.getIcon(),
							text = "You lose " + item.getName()
						});
						break;
					}
				}
				local item = this.new("scripts/items/weapons/named/legend_named_staff_vala");
				item.m.Name = _event.m.Vala.getNameOnly() + "\'s " + item.m.Name;
				this.List.extend(::Legends.EventList.addItems([item], ::World.Assets.getStash()));
				this.List.extend([
					::Legends.EventList.changeMood(_event.m.Vala, 2.0, "Forged a staff of legend"),
					::Legends.EventList.changeMood(_event.m.RandomBrother, 1.0, "Witnessed a miracle"),
					::Legends.EventList.changeMood(_event.m.RandomBrother2, 1.0, "Witnessed a miracle")
				]);
			}
		});
	}

	function onPrepareVariables(_vars) {
		_vars.push([
			"vala",
			this.m.Vala.getName()
		]);
		_vars.push([
			"randombrother",
			this.m.RandomBrother.getName()
		]);
		_vars.push([
			"randombrother2",
			this.m.RandomBrother2.getName()
		]);
	}

	function isValid(_camp) {
		if (::World.Assets.getOrigin().getID() == "scenario.legends_risen_legion" || ::World.getPlayerRoster().getSize() < 3) {
			return false;
		}

		local brothers = ::World.getPlayerRoster().getAll();
		this.m.Vala = ::Legends.Array.rand(brothers.filter(@(_, _bro)(::Legends.Backgrounds.has(_bro, ::Legends.Background.LegendVala) && _bro.getLevel() >= 12)));
		local otherBrothers = brothers.filter(@(_, _bro)(!::Legends.Backgrounds.has(_bro, ::Legends.Background.LegendVala) && !::Legends.Traits.has(_bro, ::Legends.Trait.Player)));

		if (this.m.Vala == null || otherBrothers.len() < 2) {
			return false;
		}

		this.m.RandomBrother = otherBrothers.remove(::Math.rand(0, otherBrothers.len() - 1));
		this.m.RandomBrother2 = ::Legends.Array.rand(otherBrothers);
		local hasGoblinStaff = ::World.Assets.getStash().getItems().filter(@(_, _item)(_item != null && _item.getID() == "weapon.goblin_staff")).len() > 0;

		return hasGoblinStaff && !this.isOnCooldown();
	}

	function onClear() {
		this.m.Vala = null;
	}
});
