if (!("Roster" in ::Legends)) {
	::Legends.Roster <- {};
}

::Legends.Roster.getNonDonkeys <- @() ::World.getPlayerRoster().getAll().filter(@(_, _bro) (!_bro.getSkills().hasSkill(::Legends.Backgrounds.getID(::Legends.Background.LegendDonkey))));

::Legends.Roster.getHumans <- function (_returnFullRosterIfEmpty = false) {
	local roster = ::World.getPlayerRoster().getAll().filter(@(_, _bro) (::Legends.Roster.isHuman(_bro)));
	return (roster.len() == 0 && _returnFullRosterIfEmpty) ? ::World.getPlayerRoster().getAll() : roster;
};

::Legends.Roster.isHuman <- @(_bro) (!_bro.getFlags().get("donkey") && !_bro.getFlags().get("PlayerZombie") && !::MSU.isKindOf(_bro, "legend_player_legion"));

::Legends.Roster.isCultist <- @(_bro) (_bro.getBackground().isBackgroundType(::Const.BackgroundType.ConvertedCultist | ::Const.BackgroundType.Cultist));
