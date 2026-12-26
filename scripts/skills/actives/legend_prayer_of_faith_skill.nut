this.legend_prayer_of_faith_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendPrayerOfFaith);
		this.m.Description = "Quote a chant of holy scripture to reinforce your allies and confuse the unfaithful.";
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
		local bonus = ::Math.floor(this.getContainer().getActor().getBravery() * 0.2);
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
				text = "Adjacent undead and cultists are [color=%effect%]Baffled[/color]",
			},
			{
				id = 5,
				type = "text",
				icon = "ui/icons/melee_defense.png",
				text = "Grants [color=%positive%]+" + bonus + "[/color] Melee Defense to other adjacent brothers",
			},
			{
				id = 6,
				type = "text",
				icon = "ui/icons/ranged_defense.png",
				text = "Grants [color=%positive%]+" + bonus + "[/color] Ranged Defense to other adjacent brothers"
			}
		];
	}

	function onUse(_user, _targetTile) {

		foreach (target in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity) _entity.getID() != _user.getID() && _user.getTile().getDistanceTo(_entity.getTile()) == 1)) {
			if (((target.getFlags().has("undead") && !target.getFlags().has("ghoul")) || target.getFlags().has("cultist"))) {
				if (!target.getCurrentProperties().IsImmuneToDaze) {
					::Legends.Effects.grant(target, ::Legends.Effect.LegendBaffled);
				}
			} else if (target.getFaction() == _user.getFaction()) {
				::Legends.Effects.grant(target, ::Legends.Effect.LegendPrayerOfFaith, function (_effect) {
					_effect.m.Resolve = this.getContainer().getActor().getBravery();
				}.bindenv(this));
			}
		}

		return true;
	}
});
