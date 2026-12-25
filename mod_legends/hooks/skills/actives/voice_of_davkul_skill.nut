::mods_hookExactClass("skills/actives/voice_of_davkul_skill", function (o) {
	o.onUse = function (_user, _targetTile) {
		foreach (cultist in ::Tactical.Entities.getAllInstancesAsArray().filter(@(_, _entity)((_entity.getID() != _user.getID()) && _entity.getFatigue() != 0 && (_entity.getType() == ::Const.EntityType.Cultist || (::MSU.isKindOf(_entity, "player") && !::Legends.S.isNull(_entity.getBackground()) && ::Legends.Roster.isCultist(_entity)))))) {
			::Legends.Effects.grant(cultist, ::Legends.Effect.VoiceOfDavkul);
		}

		return true;
	}
});
