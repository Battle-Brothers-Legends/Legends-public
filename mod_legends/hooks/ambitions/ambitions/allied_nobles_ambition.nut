::mods_hookExactClass("ambitions/ambitions/allied_nobles_ambition", function(o) {
	o.m.NamedItems <- [
		"named_axe",
		"named_crossbow",
		"named_flail",
		"named_fencing_sword",
		"named_greatsword",
		"named_mace",
		"named_sword",
		"named_warbow",
		"named_warhammer",
		"legend_named_flamberge",
		"legend_named_glaive",
		"legend_named_northern_sling",
		"legend_named_swordstaff",
	];

	o.onReward = function ()
	{
		local allies = ::World.FactionManager.getAlliedFactions(::Const.Faction.Player);
		local banner = 1;

		foreach( a in allies )
		{
			local f = ::World.FactionManager.getFaction(a);

			if (f != null && f.getType() == ::Const.FactionType.NobleHouse && f.getPlayerRelation() >= 90.0)
			{
				banner = f.getBanner();
				break;
			}
		}

		local item;
		local stash = ::World.Assets.getStash();
		item = this.new("scripts/items/weapons/named/" + ::Legends.Array.rand(this.m.NamedItems));
		stash.add(item);
		this.m.SuccessList.push({
			id = 10,
			icon = "ui/items/" + item.getIcon(),
			text = "You gain " + ::Const.Strings.getArticle(item.getName()) + item.getName()
		});
	}
});
