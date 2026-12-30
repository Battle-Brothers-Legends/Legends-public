::mods_hookExactClass("items/shields/named/named_rider_on_horse_shield", function(o) {
	o.randomizeValues <- function ()
	{
		this.m.Condition = 50;
		this.m.ConditionMax = 50;
		this.m.Block = 10;
		this.m.RegularDamage = 20;
		this.m.RegularDamageMax = 40;
		this.m.Value = 1500;
		this.named_shield.randomizeValues();
	}
});
