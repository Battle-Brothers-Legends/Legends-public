this.legend_full_draw_skill <- this.inherit("scripts/skills/actives/aimed_shot", {
	m = {
		Prepared = false,
		TargetTile = null,
		SecondTargetTiles = [],
		SoundResumeOnUse = ::Legends.S.setSounds("sounds/combat/quick_shot", 3)
	}
	function create() {
		this.aimed_shot.create();
		::Legends.Actives.onCreate(this, ::Legends.Active.LegendFullDraw);
		this.m.Description = "Take full advantage of the draw weight of your bow to deliver a devastating and accurate shot. Will target a zone around the target and if the tile is empty it'll pick a random tile from those around it. Can not be used while engaged in melee.";
		this.m.SoundOnUse = ::Legends.S.setSounds("sounds/combat/aimed", 3);
		this.m.FatigueCost = 25;
		this.m.MinRange = 3;
		this.m.ActionPointCost = 9;
		this.m.DirectDamageMult = 0.5;
		this.m.IsTargetingActor = false;
		this.m.BlockBypass = 0.5;
		this.m.IsShowingBlockedTiles = false;
		this.m.MinRange = 1;
		this.m.MaxRange = 99; // as far as this character can see, the target tile still has to be visible to him
	}

	function getTooltip() {
		local tooltip = this.getDefaultTooltip();

		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Aim at a tile and release an arrow with a delay",
		});
		tooltip.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "If the tile is empty, you will attack a random target from the surrounding tiles",
		});

		local actor = this.getContainer().getActor();
		if (!::Legends.Weapons.isCharacterWeaponSpecialized(actor.getCurrentProperties(), this.getItem())) {
			tooltip.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Releases the shot on the following turn"
			});
		} else {
			tooltip.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = (!::Tactical.isActive() || actor.isAbleToWait()) ? "Releases the shot at the end of the current round of combat": "Releases the shot at the beginning of your next turn",
			});
		}

		local ammo = this.getAmmo();
		if (ammo > 0) {
			tooltip.push({
				id = 8,
				type = "text",
				icon = "ui/icons/ammo.png",
				text = "Has [color=%positive%]%_ammo%[/color] arrows left",
				param = [
					["_ammo", ammo]
				]
			});
		} else {
			tooltip.push({
				id = 8,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Needs a non-empty quiver of arrows equipped[/color]"
			});
		}

		if (this.getContainer().getActor().isEngagedInMelee()) {
			tooltip.push({
				id = 9,
				type = "text",
				icon = "ui/tooltips/warning.png",
				text = "[color=%negative%]Can not be used because this character is engaged in melee[/color]"
			});
		}

		return tooltip;
	}

	function onTargetSelected( _targetTile )
	{
		local affectedTiles = [];
		affectedTiles.push(_targetTile);

		for( local i = 0; i != 6; i = ++i )
		{
			if (!_targetTile.hasNextTile(i))
			{
			}
			else
			{
				local tile = _targetTile.getNextTile(i);
				affectedTiles.push(tile);
			}
		}

		foreach( t in affectedTiles )
		{
			this.Tactical.getHighlighter().addOverlayIcon(this.Const.Tactical.Settings.AreaOfEffectIcon, t, t.Pos.X, t.Pos.Y);
		}
	}

	function onResumeUse() {
		this.m.Prepared = false;
		local actor = this.getContainer().getActor();
		::Sound.play(this.m.SoundResumeOnUse[::Math.rand(0, this.m.SoundResumeOnUse.len() - 1)], 1.0, actor.getPos());
		local targetTile = this.m.TargetTile;
		this.m.TargetTile = null;
		targetTile.clear(::Const.Tactical.DetailFlag.SpecialOverlay);
		this.consumeAmmo();
		foreach (tile in this.m.SecondTargetTiles) {
			tile.clear(::Const.Tactical.DetailFlag.SpecialOverlay);
		}

		if (!targetTile.IsOccupiedByActor) {
			local filteredTiles = [];
			foreach (tile in this.m.SecondTargetTiles) {
				if (tile.IsOccupiedByActor) {
					filteredTiles.push(tile);
				}
			}
			this.m.SecondTargetTiles = [];
			if (filteredTiles.len() > 0) {
				targetTile = filteredTiles[::Math.rand(0, filteredTiles.len() - 1)];
			}
			else {
				return false;
			}
		}

		if (!actor.isHiddenToPlayer() || targetTile.IsVisibleForPlayer) {
			this.getContainer().setBusy(true);
			local tag = {
				Skill = this,
				User = actor,
				TargetTile = targetTile
			};
			::Time.scheduleEvent(::TimeUnit.Virtual, this.m.Delay, this.onPerformAttack, tag);

			if (!actor.isPlayerControlled() && targetTile.getEntity().isPlayerControlled()) {
				actor.getTile().addVisibilityForFaction(::Const.Faction.Player);
			}

			return true;
		} else {
			return this.attackEntity(actor, targetTile.getEntity());
		}
	}

	function onPerformAttack(_tag) {
		if (::Legends.S.isEntityNullOrDead(_tag.User)) {
			return false;
		}

		_tag.User.getSkills().setBusy(false);

		if (::Legends.S.isNull(_tag.Skill.getContainer()) || !_tag.TargetTile.IsOccupiedByActor) {
			return false;
		}

		return _tag.Skill.attackEntity(_tag.User, _tag.TargetTile.getEntity());
	}

	function onUse(_user, _targetTile) {
		this.m.Prepared = true;
		this.m.TargetTile = _targetTile;
		this.m.SecondTargetTiles = []

		for( local i = 0; i != 6; i = ++i ) {
			if (_targetTile.hasNextTile(i)) {
				this.m.SecondTargetTiles.push(_targetTile.getNextTile(i));
				_targetTile.getNextTile(i).spawnDetail("mortar_target_02", ::Const.Tactical.DetailFlag.SpecialOverlay, false, true);
			}
		}
		::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(_user) + " draws the bow to it's maximum and prepares a shot");
		local actor = this.getContainer().getActor();
		if (actor.isPlayerControlled()) {
			if (actor.getCurrentProperties().IsSpecializedInBows && ::Tactical.TurnSequenceBar.canEntityWait(actor)) {
				::Tactical.TurnSequenceBar.entityWaitTurn(actor);
			} else {
				actor.m.IsTurnDone = true;
			}
			::Tactical.State.updateCurrentEntity();
		} else {
			actor.setActionPoints(0);
		}
		return true;
	}

	function onTurnStart() {
		if (this.m.Prepared) {
			this.onResumeUse();
		}
	}

	function onResumeTurn() {
		local actor = this.getContainer().getActor();
		if (this.m.Prepared && actor.getCurrentProperties().IsSpecializedInBows) {
			this.onResumeUse();
			if (actor.isPlayerControlled()) {
				// actor.m.IsTurnDone = true;
				::Tactical.State.updateCurrentEntity();
			} else {
				actor.setActionPoints(0);
			}
		}
	}

	function onAfterUpdate(_properties) {
		this.aimed_shot.onAfterUpdate(_properties);
		if (_properties.IsSpecializedInBows) {
			this.m.BlockBypass += 0.25;
			this.m.DirectDamageMult = 0.6;
		}
		this.m.MaxRange = this.m.Item.getRangeMax() + (_properties.IsSpecializedInBows ? 2 : 1);
	}

	function onAnySkillUsed(_skill, _targetEntity, _properties) {
		if (_skill == this) {
			local bonus = this.m.Item.getAdditionalAccuracy();
			_properties.RangedSkill += this.addHitChanceBonus(bonus);
			_properties.HitChanceAdditionalWithEachTile -= 2;
			_properties.DamageRegularMult *= 1.3;
		}
	}

	function onUpdate(_properties) {
		local actor = this.getContainer().getActor();
		if (actor.m.MoraleState == ::Const.MoraleState.Fleeing) {
			if (this.m.TargetTile != null) {
				this.m.TargetTile.clear(::Const.Tactical.DetailFlag.SpecialOverlay);
				this.m.TargetTile = null;
			}
			this.m.Prepared = false;
		}
	}

	function onDeath(_fatalityType) {
		if (this.m.TargetTile != null) {
			this.m.TargetTile.clear(::Const.Tactical.DetailFlag.SpecialOverlay);
			this.m.TargetTile = null;
		}
		this.m.Prepared = false;
	}

	function onCombatStarted() {
		this.aimed_shot.onCombatStarted();
		this.m.TargetTile = null;
		this.m.Prepared = false;
	}

	function onCombatFinished() {
		this.aimed_shot.onCombatFinished();
		this.m.TargetTile = null;
		this.m.Prepared = false;
	}
});
