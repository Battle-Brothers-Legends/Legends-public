this.legend_scroll_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},

	function create() {
		::Legends.Blueprints.onCreate(this, ::Legends.Blueprint.LegendScroll);
		this.blueprint.create();
	}

	function onCraft(_stash) {
		_stash.add(::new("scripts/items/misc/legend_scroll_item"));
	}
});
