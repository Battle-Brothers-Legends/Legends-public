::mods_hookExactClass("skills/actives/corpse_explosion_skill", function (o) {
	o.m.MinBaseDamage <- 30;
	o.m.MaxBaseDamage <- 60;
	o.m.MinNextBaseDamage <- 25;
	o.m.MaxNextBaseDamage <- 50;
	o.m.DamageArmor <- 0.75;
	o.m.DamageDirect <- 0.2;

	local create = o.create;
	o.create = function () {
		create();
		::Legends.Actives.onCreate(this, ::Legends.Active.CorpseExplosion);
		this.m.Description = "Detonate a corpse dealing damage and releasing poisonous Miasma";
	}

	o.getResolveScaling <- function () {
		return ::Math.maxf(1.0, this.getContainer().getActor().getCurrentProperties().getBravery() / 100);
	}

	o.getTooltip = function () {
		local ret = this.getDefaultUtilityTooltip();

		local tooltipArray = [
			{
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "Inflicts [color=%damage%]" + ::Math.round(this.getResolveScaling() * this.m.MinBaseDamage) + "[/color] - [color=%damage%]" + ::Math.round(this.getResolveScaling() * this.m.MaxBaseDamage) + "[/color] to targets in the center tile"
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/regular_damage.png",
				text = "Inflicts [color=%damage%]" + ::Math.round(this.getResolveScaling() * this.m.MinNextBaseDamage) + "[/color] - [color=%damage%]" + ::Math.round(this.getResolveScaling() * this.m.MaxNextBaseDamage) + "[/color] to targets in the surrounding tiles"
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/direct_damage.png",
				text = "[color=%damage%]" + (this.m.DamageDirect * 100) + "%[/color] effective against armor"
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/armor_damage.png",
				text = "[color=%damage%]" + (this.m.DamageArmor * 100) + "%[/color] effective against armor"
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Releases a Miasma cloud in one tile radius"
			},
			{
				id = 4,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Damage increased by high Resolve of the user"
			}
		];

		foreach (i, tooltip in tooltipArray) {
			ret.insert(i + 3, tooltip);
		}

		return ret;
	}

	o.onApply = function (_data) {
		this.spawnBloodbath(_data.TargetTile);
		local isFleshCradle = _data.TargetTile.getEntity() != null && _data.TargetTile.getEntity().getType() == ::Const.EntityType.FleshCradle && !_data.TargetTile.getEntity().getIsDestroyed();

		if (!_data.User.isHiddenToPlayer() || _data.TargetTile.IsVisibleForPlayer) {
			::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(_data.User) + (isFleshCradle ? " causes a flesh cradle to explode!" : " causes a corpse to explode!"));

			if (this.m.SoundOnUse.len() != 0) {
				::Sound.play(this.m.SoundOnUse[::Math.rand(0, this.m.SoundOnUse.len() - 1)], ::Const.Sound.Volume.Skill * 1.2, _data.User.getPos());
			}
		}

		local targets = [_data.TargetTile];
		targets.extend([0, 1, 2, 3, 4, 5].filter(@(_, _direction) _data.TargetTile.hasNextTile(_direction)).map(@(_direction) _data.TargetTile.getNextTile(_direction)));

		foreach (targetTile in targets) {
			local particles = targetTile.ID == _data.TargetTile.ID ? ::Const.Tactical.CorpseExplosionParticles : ::Const.Tactical.CorpseExplosionOuterParticles;
			for (local i = 0; i < particles.len(); i++) {
				local effect = particles[i];
				::Tactical.spawnParticleEffect(false, effect.Brushes, targetTile, effect.Delay, effect.Quantity, effect.LifeTimeQuantity, effect.SpawnRate, effect.Stages, this.createVec(0, 0));
			}
			if (targetTile.IsOccupiedByActor) {
				local entity = targetTile.getEntity();
				if (!entity.getSkills().hasTrait(::Legends.Trait.RacialGrandDiviner) && entity.getType() != ::Const.EntityType.FleshCradle) {
					local hitInfo = clone ::Const.Tactical.HitInfo;
					hitInfo.DamageRegular = targetTile.isSameTileAs(_data.TargetTile) ? ::Math.rand(::Math.round(this.getResolveScaling() * this.m.MinBaseDamage), ::Math.round(this.getResolveScaling() * this.m.MaxBaseDamage)) : ::Math.rand(::Math.round(this.getResolveScaling() * this.m.MinNextBaseDamage), ::Math.round(this.getResolveScaling() * this.m.MaxNextBaseDamage));
					hitInfo.DamageArmor = hitInfo.DamageRegular * this.m.DamageArmor;
					hitInfo.DamageDirect = this.m.DamageDirect;
					hitInfo.BodyPart = 0;
					hitInfo.FatalityChanceMult = 0.0;
					hitInfo.Injuries = ::Const.Injury.BurningAndPiercingBody;
					entity.onDamageReceived(null, this, hitInfo);
				}
			}

			::Tactical.State.spawnMiasmaOnTile(targetTile, _data.User);
		}
	}

	o.onVerifyTarget = function (_originTile, _targetTile) {
		if (!this.skill.onVerifyTarget(_originTile, _targetTile)) {
			return false;
		}
		local isFleshCradle = _targetTile.getEntity() != null && _targetTile.IsOccupiedByActor && _targetTile.getEntity().getType() == this.Const.EntityType.FleshCradle && !_targetTile.getEntity().getIsDestroyed();

		if ((!_targetTile.IsCorpseSpawned || !_targetTile.Properties.get("Corpse").IsConsumable) && !isFleshCradle) {
			return false;
		}

		return true;
	}
});
