::mods_hookExactClass("items/trade/copper_ingots_item", function(o) {
	local create = o.create;
	o.create = function ()
	{
		create();
		this.m.Description = "Copper smolten and cast into ingots for easy transportation. Used together with Tin to make Bronze.";
		this.m.ResourceValue = 1;
	}
});