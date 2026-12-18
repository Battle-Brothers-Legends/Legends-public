this.legend_bronze_ingot_01_blueprint <- this.inherit("scripts/crafting/legend_trading_good_blueprint", {
	m = {},

	function create() {
		::Legends.Blueprints.onCreate(this, ::Legends.Blueprint.LegendBronzeIngot01);
		this.blueprint.create();
	}
});
