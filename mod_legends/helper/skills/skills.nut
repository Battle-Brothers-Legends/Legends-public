if (!("Skills" in ::Legends)) {
    ::Legends.Skills <- {};
};

::Legends.Skills.spawnIcon <- function (_brush, _tile) {
    if (_tile.IsVisibleForPlayer) {
        ::Tactical.spawnIconEffect(_brush, _tile, ::Const.Tactical.Settings.SkillIconOffsetX, ::Const.Tactical.Settings.SkillIconOffsetY, ::Const.Tactical.Settings.SkillIconScale, ::Const.Tactical.Settings.SkillIconFadeInDuration, ::Const.Tactical.Settings.SkillIconStayDuration, ::Const.Tactical.Settings.SkillIconFadeOutDuration, ::Const.Tactical.Settings.SkillIconMovement);
    }
};
