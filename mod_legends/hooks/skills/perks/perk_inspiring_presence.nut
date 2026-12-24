::mods_hookExactClass("skills/perks/perk_inspiring_presence", function (o) {
	o.onCombatStarted = function () {}

	o.applyAura <- function () {
		this.skill.onCombatStarted();
		local actor = this.getContainer().getActor();
		local resolve = this.getContainer().getActor().getCurrentProperties().getBravery();

		foreach (affected in ::Tactical.Entities.getInstancesOfFaction(actor.getFaction()).filter(@(_, _ally)(_ally.getID() != actor.getID() && _ally.getMoraleState() != ::Const.MoraleState.Ignore && _ally.getMoraleState() != ::Const.MoraleState.Confident))) {
			if (::Math.rand(1, 100) <= ::Math.min(0, 100 - resolve)) {
				affected.setMoraleState(::Const.MoraleState.Wavering);
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(affected) + " is wavering after being scared by a speech");
			} else if (::Math.rand(1, 100) >= resolve * 0.33) {
				affected.setMoraleState(::Const.MoraleState.Confident);
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(affected) + " is confident due to an inspiring speech");
			} else {
				::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(affected) + " was not paying attention to a speech");
			}
		}
	}

	o.onUpdate <- function (_properties) {
		local actor = this.getContainer().getActor();
		local item = actor.getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
		if (item != null) {
			local itemID = item.getID();
			if (itemID == "weapon.player_banner") {
				_properties.DamageRegularMin += 10;
				_properties.DamageRegularMax += 10;
			}
		}
	}
});
