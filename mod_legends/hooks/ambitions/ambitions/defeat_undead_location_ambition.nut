::mods_hookExactClass("ambitions/ambitions/defeat_undead_location_ambition", function (o) {
	o.onPrepareVariables = function (_vars) {
		local brothers = ::World.getPlayerRoster().getAll();
		local fearful = [];
		local lowborn = [];

		local nonPlayerBros = brothers.filter(@(_, _bro) (!::Legends.Traits.has(_bro, ::Legends.Trait.Player)));
		if (nonPlayerBros.len() > 0) {
			brothers = nonPlayerBros;
		};

		foreach (bro in brothers) {
			if (::Legends.Traits.has(bro, ::Legends.Trait.Superstitious)) {
				fearful.push(bro);
			} else if (bro.getBackground().isBackgroundType(::Const.BackgroundType.Lowborn)) {
				lowborn.push(bro);
			}
		}

		local fear;

		if (fearful.len() != 0) {
			fear = ::Legends.Array.rand(fearful);
		} else if (lowborn.len() != 0) {
			fear = ::Legends.Array.rand(lowborn);
		} else {
			fear = ::Legends.Array.rand(brothers);
		}

		_vars.push([
			"fearful_brother",
			fear.getName()
		]);
		_vars.push([
			"recently_destroyed",
			::World.Statistics.getFlags().get("LastLocationDestroyedName")
		]);
	};
});
