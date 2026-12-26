this.legend_prayer_of_hope_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendPrayerOfHope);
		this.m.Description = "Quote a chant of holy scripture to restore your allies and damage the undead.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/ambience/buildings/temple_prayer", 3, 0);
		this.m.SoundVolume = 1.5;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.Any;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = true;
		this.m.IsAttack = false;
		this.m.IsVisibleTileNeeded = false;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 30;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
	}

	function getTooltip() {
		local bonus = this.getBonus();
		return [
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
				id = 4,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Adjacent undead and granted the [color=%effect%]Disintegrating[/color] effect ",
			},
			{
				id = 5,
				type = "text",
				icon = "ui/icons/health.png",
				text = "Adjacent non-cultist brothers restore [color=%positive%]" + bonus + "[/color] Health on cast.",
			}
		];
	}

	function getBonus() {
		return ::Math.min(10, this.getContainer().getActor().getCurrentProperties().Bravery * 0.2);
	}

	function onUse(_user, _targetTile) {
		local bonus = this.getBonus();
		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity) _entity.getID() != _user.getID() && _user.getTile().getDistanceTo(_entity.getTile()) == 1)) {
			if (target.getFaction() == _user.getFaction()) {
				if (!target.getFlags().has("cultist") && !::Legends.Effects.has(target, ::Legends.Effect.LegendPrayerOfHope)) {
					::Legends.Effects.grant(target, ::Legends.Effect.LegendPrayerOfHope, @(_effect) _effect.setHeal(bonus));
				}
			}

			if (target.getFlags().has("undead") && !target.getFlags().has("ghoul")) {
				::Legends.Effects.grant(target, ::Legends.Effect.LegendDisintegrating);
			}
		}

		return true;
	}
});
