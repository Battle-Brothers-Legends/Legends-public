::mods_hookExactClass("skills/effects/lone_wolf_effect", function (o) {
	o.m.HasMoved <- true;

	o.onUpdate = function (_properties) {
		if (!this.getContainer().getActor().isPlacedOnMap()) {
			this.m.IsHidden = true;
			::Legends.SkillVisuals.show(this.getContainer().getActor(), ::Legends.SkillVisuals.Sprites.Aura, "bust_lone_wolf", false);
			return;
		}

		local actor = this.getContainer().getActor();
		local myTile = actor.getTile();
		local isAlone = (::Tactical.Entities.getInstancesOfFaction(actor.getFaction()).filter(@(_, _ally)(_ally.getID() != actor.getID() && _ally.isPlacedOnMap() && _ally.getTile().getDistanceTo(myTile) <= 2)).len() == 0);

		::Legends.SkillVisuals.show(actor, ::Legends.SkillVisuals.Sprites.Aura, "bust_lone_wolf", isAlone);
		if (isAlone) {
			this.m.IsHidden = false;
			_properties.MeleeSkillMult *= 1.15;
			_properties.RangedSkillMult *= 1.15;
			_properties.MeleeDefenseMult *= 1.15;
			_properties.RangedDefenseMult *= 1.15;
			_properties.BraveryMult *= 1.15;
		} else {
			this.m.IsHidden = true;
		}
	}

	o.onTurnStart <- function () {
		local actor = this.getContainer().getActor();
		local myTile = actor.getTile();
		this.m.HasMoved = !myTile.hasZoneOfControlOtherThan(actor.getAlliedFactions());
	}

	o.getActorHoverTooltip <- function (_activeEntity, _stacks = 1) {
		return "[color=%positive%]+15%[/color] " + ::Legends.Text.inlineIcons(["melee_skill", "ranged_skill", "melee_defense", "ranged_defense", "bravery"]);
	}
});
