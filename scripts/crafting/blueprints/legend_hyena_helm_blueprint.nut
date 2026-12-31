this.legend_hyena_helm_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},

	function create() {
		::Legends.Blueprints.onCreate(this, ::Legends.Blueprint.LegendHyenaHelm);
		this.blueprint.create();
	}
});
