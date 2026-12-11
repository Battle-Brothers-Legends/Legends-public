::mods_hookExactClass("skills/effects/possessing_undead_effect", function (o) {
	o.m.IsControlledByPlayer <- false;

	o.getDescription <- function () {
		return "Concentrating on possessing an undead.";
	}

	o.setPlayerControlled <- function (_v) {
		this.m.IsControlledByPlayer = _v;
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "Possessing an undead";
	}

	o.onRemoved = function () {
		if (this.getContainer() != null) {
			local actor = this.getContainer().getActor();

			if (actor.hasSprite("permanent_injury_4")) {
				actor.getSprite("permanent_injury_4").fadeOutAndHide(1500);

				if (this.m.IsAlive) {
					::Time.scheduleEvent(::TimeUnit.Real, 1800, function (_d) {
						if (!::Legends.S.isEntityNullOrDead(_d)) {
							_d.setDirty(true);
						}
					}, actor);
				}
			}
		}

		if (this.m.Possessed != null && !this.m.Possessed.isNull() && this.m.Possessed.isAlive()) {
			local skill = this.m.Possessed.getSkills().getSkillByID("effects.possessed_undead");

			if (skill != null) {
				skill.setPossessor(null);
				this.m.Possessed.getSkills().remove(skill);
			}
		}
	}
});
