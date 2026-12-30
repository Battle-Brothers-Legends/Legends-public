::mods_hookExactClass("factions/stronghold_enemy_faction", function (o) {
	local onSerialize = o.onSerialize;
	o.onSerialize = function (_out) {
		local music = this.m.CombatMusic;
		this.m.CombatMusic = "";
		onSerialize(_out);
		this.m.CombatMusic = music;
	}

	o.getLooksSource <- function () {
		local ret = null;

		foreach (f in ::World.FactionManager.getFactions()) {
			if (f == null || f.getID() == this.getID() || f.m.TacticalBase != this.m.TacticalBase) {
				continue;
			}

			if (f.m.Banner == this.m.Banner) {
				return f;
			}

			if (ret == null) {
				ret = f;
			}
		}

		return ret;
	}

	o.getCombatMusic <- function () {
		if (typeof this.m.CombatMusic != "array") {
			local source = this.getLooksSource();
			this.m.CombatMusic = source != null && typeof source.m.CombatMusic == "array" ? source.m.CombatMusic : ::Const.Music.BeastsTracks;
		}

		return this.m.CombatMusic;
	}
});
