this.legend_goblin_direwolf_rider_high <- this.inherit("scripts/entity/tactical/enemies/legend_goblin_direwolf_rider", {
	function onInit() {
		this.legend_goblin_direwolf_rider.onInit();
		this.m.GoblinScript = "scripts/entity/tactical/enemies/legend_goblin_harrier";
	}
});
