this.legend_nightvision_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendNightvision);
		this.m.Description = "Use your superior vision to pick out enemies in the dark and point them out to your mercenaries.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/shaman_skill_nightvision", 3);
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.BeforeLast;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.ActionPointCost = 6;
		this.m.FatigueCost = 20;
		this.m.MinRange = 0;
		this.m.MaxRange = 0;
	}

	function getTooltip() {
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
				id = 6,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Removes night penalties from all allies within [color=%positive%]4[/color] tiles"
			}
		];
	}

	function onUse(_user, _targetTile) {
		local myTile = _user.getTile();
		foreach (actor in ::Tactical.Entities.getInstancesOfFaction(_user.getFaction()).filter(@(_, _ally)(myTile.getDistanceTo(_ally.getTile()) <= 4))) {

			if (::Legends.Effects.has(actor, ::Legends.Effect.Night)) {
				this.spawnIcon("status_effect_98", actor.getTile());
				::Legends.Effects.remove(actor, ::Legends.Effect.Night);
			}
		}
		_user.getSkills().update();
		_user.updateVisibility(_user.getTile(), _user.getCurrentProperties().getVision(), _user.getFaction());
		_user.setDirty(true);

		return true;
	}
});
