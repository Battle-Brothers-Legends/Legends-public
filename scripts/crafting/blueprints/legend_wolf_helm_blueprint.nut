this.legend_wolf_helm_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},

	function create() {
		::Legends.Blueprints.onCreate(this, ::Legends.Blueprint.LegendWolfHelm);
		this.blueprint.create();
	}
});
