::mods_hookExactClass("items/shields/named/named_lindwurm_shield", function (o) {
	o.create = function () {
		this.named_shield.create();
		this.m.Variants = [7];
		this.m.Variant = 7;
		this.updateVariant();
		this.m.ID = "shield.named_lindwurm";
		this.m.NameList = ::Const.Strings.ShieldNames;
		this.m.Description = "A sturdy wooden frame lays the base for a shimmering heap of rare Lindwurm scales to form a shield impenetrable.";
		this.m.AddGenericSkill = true;
		this.m.ShowOnCharacter = true;
		this.m.MeleeDefense = 25;
		this.m.RangedDefense = 25;
		this.m.StaminaModifier = -14;
		this.m.Condition = 64;
		this.m.ConditionMax = 64;
		this.m.Block = 10;
		this.m.RegularDamage = 15;
		this.m.RegularDamageMax = 40;
		this.m.Value = 2100;
		this.randomizeValues();
	}

	o.getTooltip <- function () {
		local result = this.named_shield.getTooltip();
		result.push({
			id = 6,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Soaks the attacker in acid on getting hit."
		});
		return result;
	}

	o.getIconOverlay <- function () {
		return ::Legends.Items.NamedBeast.getIconOverlay(this);
	}

	o.getIconLargeOverlay <- function () {
		return ::Legends.Items.NamedBeast.getIconOverlay(this, true);
	}

	o.spawnIcon <- function (_brush, _tile) {
		if (!_tile.IsVisibleForPlayer) {
			return;
		}

		::Tactical.spawnIconEffect(_brush, _tile, ::Const.Tactical.Settings.SkillIconOffsetX, ::Const.Tactical.Settings.SkillIconOffsetY, ::Const.Tactical.Settings.SkillIconScale, ::Const.Tactical.Settings.SkillIconFadeInDuration, ::Const.Tactical.Settings.SkillIconStayDuration, ::Const.Tactical.Settings.SkillIconFadeOutDuration, ::Const.Tactical.Settings.SkillIconMovement);
	}

	o.onShieldHit <- function (_attacker, _skill) {
		local actor = this.getContainer().getActor();
		if (::Legends.S.isEntityNullOrDead(_attacker) || _attacker.getFlags().has("lindwurm") || _attacker.getTile().getDistanceTo(actor.getTile()) > 1) {
			return;
		}

		if ((_attacker.getFlags().has("body_immune_to_acid") || _attacker.getArmor(::Const.BodyPart.Body) <= 0) && (_attacker.getFlags().has("head_immune_to_acid") || _attacker.getArmor(::Const.BodyPart.Head) <= 0)) {
			return;
		}

		local poison = ::Legends.Effects.get(_attacker, ::Legends.Effect.LindwurmAcid);

		if (poison == null) {
			::Legends.Effects.grant(_attacker, ::Legends.Effect.LindwurmAcid);
		} else {
			poison.resetTime();
		}

		this.spawnIcon("status_effect_78", _attacker.getTile());
		_attacker.setDirty(true);
	}
});
