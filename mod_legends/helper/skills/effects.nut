if (!("Effects" in ::Legends)) {
	::Legends.Effects <- {};
}

::Legends.Effects.getContainer <- function (_target, _onError = "") {
	local container = null;
	if (_target == null) {
		::logError("_target == null " + _onError);
		throw "_target == null";
	}
	if (::MSU.isKindOf(_target, "skill")) {
		return _target.getContainer();
	}
	if (::MSU.isKindOf(_target, "skill_container")) {
		return _target;
	}
	if (::MSU.isKindOf(_target, "actor")) {
		return _target.getSkills();
	}
	if (::MSU.isKindOf(_target, "character_background")) {
		return _target.getContainer();
	}
	if (::MSU.isKindOf(_target, "item")) {
		return ::Legends.Effects.getContainer(_target.getContainer().getActor());
	}
	::logError("Unsupported _target class " + _onError);
	throw "Unsupported _target class";
};

/**
 * Helper function, that checks existence of effect on _target, adds it if needed,
 * with optional lambda to modify effect on the fly.
 * Can be used to modify existing effects too.
 *
 * Example here:
 *
 * ::Legends.Effects.grant(this, ::Legends.Effect.LegendBaffled, function (_effect) {
 *		_effect.m.Field = false;
 *	}.bindenv(this));
 *
 * bindenv is optional, if not used `this` inside function points to ::Legends.Effects table
 *
 * Returns newly added effect
 */
::Legends.Effects.grant <- function (_target, _def, _applyFn = null) {
	local container = ::Legends.Effects.getContainer(_target, "on grant");
	local effectDef = ::Legends.Effects.EffectDefObjects[_def];
	local skill = ::isKindOf(_target, "item") || !container.hasSkill(effectDef.ID) ? ::new(effectDef.Script) : container.getSkillByID(effectDef.ID);
	// Prevents an issue when deserializing dual wield weapons and having ambidextrous
	// which grants double swing active - not sure how to fix it properly yet
	if (skill == null) {
		return null;
	}
	// A stacking effect needs a new instance for every stack, otherwise all stacks share one state
	if (skill.m.IsStacking && skill.getContainer() != null) {
		skill = ::new(effectDef.Script);
	}
	if (_applyFn != null) {
		_applyFn(skill);
	}
	// When granting to an item, always create a new skill instance so each weapon
	// has its own skill in m.SkillPtrs. This handles dual wielding (both identical
	// weapons and different weapons that share skills).
	if (::isKindOf(_target, "item")) {
		_target.addSkill(skill);
		skill.setContainer(container);
	} else {
		container.add(skill);
	}
	return skill;
};

::Legends.Effects.getID <- function (_def) {
	return ::Legends.Effects.EffectDefObjects[_def].ID;
};

::Legends.Effects.get <- function (_target, _def) {
	local container = ::Legends.Effects.getContainer(_target, "on get");
	local id = ::Legends.Effects.getID(_def);
	if (container.hasSkill(id)) {
		return container.getSkillByID(id);
	}
	return null;
};

::Legends.Effects.has <- function (_target, _def) {
	return ::Legends.Effects.getContainer(_target, "on has").hasSkill(::Legends.Effects.getID(_def));
};

::Legends.Effects.hasAny <- function (_target, ...) {
	local arr = vargv;
	if (typeof vargv[0] == "array") {
		arr = vargv[0];
	}
	return ::Legends.Array.any(arr, @(_def) ::Legends.Effects.has(_target, _def));
};

::Legends.Effects.remove <- function (_target, _def) {
	local container = ::Legends.Effects.getContainer(_target, "on remove");
	container.removeByID(::Legends.Effects.getID(_def));
};

::Legends.Effects.new <- function (_def) {
	return ::new(::Legends.Effects.EffectDefObjects[_def].Script);
};

::Legends.Effects.onCreate <- function (_target, _def) {
	local defs = ::Legends.Effects.EffectDefObjects[_def];
	_target.m.ID = defs.ID;
	_target.m.Name = defs.Name;
	_target.m.Icon = defs.Icon;
	_target.m.IconMini = defs.IconMini;
	_target.m.Overlay = defs.Overlay;
	_target.m.Type = ::Const.SkillType.StatusEffect;
};

::Legends.Effects.Immunities <- {
	IsImmuneToBleeding = "Bleeding",
	IsImmuneToDamageReflection = "Damage Reflection",
	IsImmuneToDaze = "Daze",
	IsImmuneToDisarm = "Disarm",
	IsImmuneToFire = "Fire",
	IsImmuneToHeadshots = "Headshots",
	IsImmuneToInsects = "Insects",
	IsImmuneToKnockBackAndGrab = "Knockback",
	IsImmuneToOverwhelm = "Overwhelm",
	IsImmuneToPoison = "Poison",
	IsImmuneToRoot = "Root",
	IsImmuneToRotation = "Rotation",
	IsImmuneToStun = "Stun",
	IsImmuneToSurrounding = "Surrounding",
	IsImmuneToTaunt = "Taunt",
};

::Legends.Effects.applyAuras <- function (_actor) {
	// currently just placed into a simple config here, perhaps could be normalized later so they aren't half perks half effects
	local auras = [
		{
			Source = ::Legends.Effect.LegendRssRadiance,
			Container = ::Legends.Effects
		},
		{
			Source = ::Legends.Perk.Captain
			Container = ::Legends.Perks
		},
		{
			Source = ::Legends.Effect.LegendDemonHoundAuraSource,
			Container = ::Legends.Effects
		},
		{
			Source = ::Legends.Perk.InspiringPresence,
			Container = ::Legends.Perks
		}
	];
	foreach (aura in auras.filter(@(_, _aura)(_aura.Container.has(_actor, _aura.Source)))) {
		aura.Container.get(_actor, aura.Source).applyAura();
	}
};
