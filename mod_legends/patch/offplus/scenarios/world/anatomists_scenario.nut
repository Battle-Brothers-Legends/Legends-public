::mods_hookExactClass("scenarios/world/anatomists_scenario", function (as) {
	local onActorKilled = ::mods_getMember(as, "onActorKilled");

	::mods_override(as, "onActorKilled", function (_actor, _killer, _combatID) {
		onActorKilled(_actor, _killer, _combatID);

		if (_actor.getType() == ::Const.EntityType.SkeletonBoss) {
			::World.Statistics.getFlags().set("shouldDropConquererPotion", false);
		}
	});
});
