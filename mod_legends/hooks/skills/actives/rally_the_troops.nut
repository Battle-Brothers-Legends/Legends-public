::mods_hookExactClass("skills/actives/rally_the_troops", function (o) {
	o.getTooltip = function () {
		local bravery = this.getBonus();
		local tooltip = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 3,
				type = "text",
				text = this.getCostString()
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Triggers a morale check to rally fleeing allies within 4 tiles distance, with a bonus to Resolve of [color=%positive%]+" + bravery + "[/color] based on this character\'s Resolve"
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Triggers a morale check to raise the morale of anyone wavering or worse within 4 tiles distance, with a bonus to Resolve of [color=%positive%]+" + bravery + "[/color] based on this character\'s Resolve, but lowered by [color=%negative%]-10[/color] per tile distance"
			},
			{
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Has a [color=%positive%]" + bravery + "%[/color] chance to remove [color=#731f39]Charmed[/color], [color=#731f39]Sleeping[/color] or [color=#731f39]Infatuated[/color] from affected targets on cast."
			}
		];

		if (this.getContainer().hasEffect(::Legends.Effect.Rallied)) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not rally others the same turn as being rallied themselves[/color]"
			});
		}

		return tooltip;
	}

	o.getBonus <- function () {
		return ::Math.floor(this.getContainer().getActor().getCurrentProperties().getBravery() * 0.4);
	}

	o.onUse = function (_user, _targetTile) {
		if (!_user.isHiddenToPlayer()) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_user) + " uses " + this.getName() + "!");
		}
		local myTile = _user.getTile();
		local myFaction = _user.getFaction();
		local bravery = this.getBonus();

		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)(_entity.getID() != _user.getID() && myTile.getDistanceTo(_entity.getTile()) <= 4))) {
			local charmed = [::Legends.Effects.get(target, ::Legends.Effect.Charmed), ::Legends.Effects.get(target, ::Legends.Effect.LegendInfatuated)];

			if (charmed.filter(@(_, _charm) target.getFaction() != myFaction && _charm != null && ::MSU.isIn("OriginalFaction", _charm.m) && _charm.m.OriginalFaction != myFaction).len() > 0) {
				continue;
			}

			if (::Legends.Effects.hasAny(target, ::Legends.Effect.Charmed, ::Legends.Effect.LegendInfatuated) && bravery > ::Math.rand(1, 100)) {
				::Legends.Effects.remove(target, ::Legends.Effect.Charmed);
				::Legends.Effects.remove(target, ::Legends.Effect.LegendInfatuated);
				if (!target.isHiddenToPlayer()) {
					::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " breaks free from the hold of hexe's charm!");
				}
			}

			if (::Legends.Effects.has(target, ::Legends.Effect.Sleeping) && bravery > ::Math.rand(1, 100)) {
				::Legends.Effects.remove(target, ::Legends.Effect.Sleeping);
				if (!target.isHiddenToPlayer()) {
					::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(target) + " wakes up!");
				}
			}

			if (target.getFaction() != myFaction || ::Legends.Effects.has(target, ::Legends.Effect.Rallied) || target.getMoraleState() >= ::Const.MoraleState.Steady) {
				//Recheck if charm removal was not successful or other factors that stop the rest of the effect
				continue;
			}

			local fleeing = target.getMoraleState() == ::Const.MoraleState.Fleeing;
			local change = (fleeing ? ::Const.MoraleState.Wavering - ::Const.MoraleState.Fleeing : 1);
			local difficulty = (fleeing ? bravery : (bravery - target.getTile().getDistanceTo(myTile) * 10));
			local moraleBeforeCheck = target.getMoraleState();
			target.checkMorale(change, difficulty, ::Const.MoraleCheckType.Default, "status_effect_56");

			if (moraleBeforeCheck != target.getMoraleState()) {
				::Legends.Effects.grant(target, ::Legends.Effect.Rallied);
			}
		}

		::Legends.Effects.grant(this, ::Legends.Effect.Rallied);
		return true;
	}
});
