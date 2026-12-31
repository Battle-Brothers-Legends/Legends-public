this.legend_bone_plating_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Hits = 1
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendBonePlating);
		this.m.Description = "Completely absorbs the next hits which don\'t ignore armor.";
		this.m.IsRemovedAfterBattle = true;
		this.m.Sound = [
			"sounds/enemies/skeleton_hurt_01.wav",
			"sounds/enemies/skeleton_hurt_02.wav",
			"sounds/enemies/skeleton_hurt_03.wav",
			"sounds/enemies/skeleton_hurt_04.wav",
			"sounds/enemies/skeleton_hurt_06.wav"
		];
	}

	function getName() {
		return this.m.Hits > 1 ? this.m.Name + " (x" + this.m.Hits + ")" : this.m.Name;
	}

	function onBeforeDamageReceived(_attacker, _skill, _hitInfo, _properties) {
		if (_hitInfo.BodyPart == ::Const.BodyPart.Body && _hitInfo.DamageDirect < 1.0) {
			_properties.DamageReceivedTotalMult = 0.0;
			::Tactical.EventLog.logEx("Damage absorbed by Bone Plating");

			this.playSound();
			this.spawnIcon(this.m.Overlay, this.getContainer().getActor().getTile());
			if (--this.m.Hits <= 0) {
				this.removeSelf();
			}
		}
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return this.m.Hits > 1 ? "Completely absorbs the next " + this.m.Hits + " hits" : "Completely absorbs the next hit";
	}
});
