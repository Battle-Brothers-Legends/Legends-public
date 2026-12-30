::mods_hookExactClass("entity/world/player_party", function (o) {
	o.m.HaggleMultiplier <- 0.0;
	o.m.AmmoMultiplier <- 0;
	o.m.ArmorPartsMultiplier <- 0;
	o.m.MedsMultiplier <- 0;
	o.m.StashMultiplier <- 0;
	o.m.PauseOnMovementStop <- false;

	local onUpdate = o.onUpdate;
	o.onUpdate = function () {
		local wasMoving = this.m.Destination != null || this.hasPath();
		onUpdate();
		local isMoving = this.m.Destination != null || this.hasPath();
		if (wasMoving && !isMoving) {
			if (::Legends.Mod.ModSettings.getSetting("PauseOnMovementStop").getValue()) {
				this.m.PauseOnMovementStop = true;
			}
		}
	};

	o.setPath <- function (_path) {
		this.party.setPath(::World.Camp.isCamping() ? null : _path);

		if (_path != null && ::Legends.Mod.ModSettings.getSetting("ResumeOnMovementStart").getValue()) {
			if (::World.State.isPaused()) {
				::World.State.setPause(false);
			}
		}
	};

	o.setDestination <- function (_destination) {
		this.party.setDestination(::World.Camp.isCamping() ? null : _destination);
		if (_destination != null && ::Legends.Mod.ModSettings.getSetting("ResumeOnMovementStart").getValue()) {
			if (::World.State.isPaused()) {
				::World.State.setPause(false);
			}
		}
	};

	o.updateStrength = function () {
		this.m.Strength = 0.0;
		local roster = ::World.getPlayerRoster().getAll();

		if (roster.len() > ::World.Assets.getBrothersScaleMax()) {
			roster.sort(this.onLevelCompare);
		}
		if (roster.len() < ::World.Assets.getBrothersScaleMin()) {
			this.m.Strength += 10.0 * roster.len();
		}
		local count = 0;
		foreach (i, bro in roster) {
			if (i >= 25) {
				break;
			}

			if (bro.getSkills().hasPerk(::Legends.Perk.LegendPacifist)) {
				continue;
			}

			this.m.Strength += ::Legends.Difficulty.BroStrengthScaling(bro.getLevel(), count);
			this.m.Strength += ::Legends.Difficulty.BroItemScaling(bro.getItems().getAllItems());
			count++;
		}
	}

	o.getStrength = function () {
		this.updateStrength();
		return this.m.Strength;
	};

	local getVisionRadius = o.getVisionRadius;
	o.getVisionRadius = function () {
		::World.Assets.m.VisionRadiusMult = 1 + ::World.Assets.m.ProfessionEffect.LegendLookout;
		if (::World.Assets.isCamping()) {
			return ::World.Camp.getBuildingByID(::Legends.Camp.CampBuildings.Scout).getVisionRadius();
		}
		return getVisionRadius();
	};

	o.getHaggleMult <- function () {
		return this.m.HaggleMultiplier;
	};

	o.getAmmoModifier <- function () {
		return this.m.AmmoMultiplier;
	};

	o.getArmorPartsModifier <- function () {
		return this.m.ArmorPartsMultiplier;
	};

	o.getMedsModifier <- function () {
		return this.m.MedsMultiplier;
	};

	o.getStashModifier <- function () {
		return this.m.StashMultiplier;
	};

	o.calculateModifiers <- function () {
		if (::World.State.m.AppropriateTimeToRecalc == 1) //Leonion's fix
		{
			::Legends.Professions.recalculateAllProfessions();
			this.calculateHaggleMult();
			this.calculateAmmoModifier();
			this.calculateArmorPartsModifier();
			this.calculateMedsModifier();
			this.calculateStashModifier();
		}
	};

	o.calculateHaggleMult <- function () {
		if (::World.State.m.AppropriateTimeToRecalc != 1) {
			return;
		}

		local haggleMult = 0.0;
		foreach (bro in ::World.getPlayerRoster().getAll()) {
			haggleMult += bro.getHaggleModifier();
		}
		haggleMult += ::World.Assets.m.ProfessionEffect.LegendConvincingProposals;

		if (::World.Assets.getOrigin().getID() == "scenario.trader") {
			haggleMult *= 1.1;
		}

		this.m.HaggleMultiplier = haggleMult;
	};

	o.calculateAmmoModifier <- function () {
		if (::World.State.m.AppropriateTimeToRecalc != 1) {
			return;
		}

		local s = 0;
		foreach (bro in ::World.getPlayerRoster().getAll()) {
			s += bro.getAmmoModifier();
		}
		s += ::World.Assets.m.ProfessionEffect.LegendReserveBundles;
		this.m.AmmoMultiplier = s;
	};

	o.calculateArmorPartsModifier <- function () {
		if (::World.State.m.AppropriateTimeToRecalc != 1) {
			return;
		}

		local s = 0;
		foreach (bro in ::World.getPlayerRoster().getAll()) {
			s += bro.getArmorPartsModifier();
		}
		s += ::World.Assets.m.ProfessionEffect.LegendToolsDrawers;
		this.m.ArmorPartsMultiplier = s;
	};

	o.calculateMedsModifier <- function () {
		if (::World.State.m.AppropriateTimeToRecalc != 1) {
			return;
		}

		local s = 0;
		foreach (bro in ::World.getPlayerRoster().getAll()) {
			s += bro.getMedsModifier();
		}
		s += ::World.Assets.m.ProfessionEffect.LegendBandageBales;
		this.m.MedsMultiplier = s;
	};

	o.calculateStashModifier <- function (_resize = true) {
		if (_resize && ::World.State.m.AppropriateTimeToRecalc == 1) {
			//Leonion's fix
			::Legends.Stash.resize();
		}
		return ::Legends.Stash.getSize();
	};
});
