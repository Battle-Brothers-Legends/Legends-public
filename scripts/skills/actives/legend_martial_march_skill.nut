this.legend_martial_march_skill <- this.inherit("scripts/skills/skill", {
	m = {
		AffectedActors = []
	},

	function create() {
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendMartialMarch);
		this.m.Description = "A good marching melody uplifts the company, granting them temporary AP. Targets can only be inspired once per turn, but the second application will attempt to rally them.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/enemies/dlc4/wardrums", 3);
		this.m.SoundVolume = 1.5;
		this.m.Type = ::Const.SkillType.Active;
		this.m.Order = ::Const.SkillOrder.Any;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = false;
		this.m.IsStacking = false;
		this.m.IsAttack = false;
		this.m.IsIgnoredAsAOO = true;
		this.m.IsVisibleTileNeeded = false;
		this.m.ActionPointCost = 9;
		this.m.FatigueCost = 45;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
	}

	function getTooltip() {
		local ret = [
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
				text = "Grants all allied units within 8 tiles [color=%positive%]1[/color] additional Action Point for their next turn"
			},
			{
				id = 8,
				type = "text",
				icon = "ui/icons/special.png",
				text = "The second time this skill is applied it triggers a morale check to rally allies, with a bonus to Resolve of [color=%positive%]+%_bravery%[/color] based on this character\'s Resolve",
				param = [["_bravery", this.getContainer().getActor().getCurrentProperties().getBravery()]]
			}
		];

		if (this.getContainer().getActor().isEngagedInMelee()) {
			ret.push({
				id = 5,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
			});
		}

		return ret;
	}

	function isHoldingInstrument() {
		local mainhand = this.getContainer().getActor().getItems().getItemAtSlot(::Const.ItemSlot.Mainhand);
		return mainhand != null && mainhand.isWeaponType(::Const.Items.WeaponType.Musical);
	}

	function isHidden() {
		return !this.isHoldingInstrument() || this.skill.isHidden();
	}

	function isUsable() {
		if (!::Tactical.isActive()) {
			return false;
		}

		local tile = this.getContainer().getActor().getTile();
		return this.skill.isUsable() && this.isHoldingInstrument() && !tile.hasZoneOfControlOtherThan(this.getContainer().getActor().getAlliedFactions());
	}

	function onUse(_user, _targetTile) {
		local myTile = _user.getTile();
		foreach (ally in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _actor)(_actor.isAlliedWith(_user) && _actor.getTile().getDistanceTo(myTile) <= 8))) {
			::Legends.Effects.grant(ally, ::Legends.Effect.LegendMartialMarch, function (_skill) {
				_skill.m.Bonus = _user.getCurrentProperties().getBravery();
			}.bindenv(this));
		}
		return true;
	}

	function onTurnStart() {
		foreach (actor in this.m.AffectedActors) {
			if (actor == null) {
				continue;
			}
			if ("isNull" in actor && actor.isNull()) {
				continue;
			}
			if (::Legends.S.isEntityNullOrDead(actor)) {
				continue;
			}
			::Legends.Effects.remove(actor.getSkills(), ::Legends.Effect.LegendMartialMarch);
		}
		this.m.AffectedActors = [];
	}

	function onCombatFinished() {
		this.m.AffectedActors = [];
	}

});
