::mods_hookExactClass("ambitions/ambitions/make_nobles_aware_ambition", function(o) {
	o.onUpdateScore = function ()
	{
		if (::World.Assets.getOrigin().getID() == "scenario.legends_noble")
		{
			this.m.IsDone = true;
			return;
		}

		if (::World.Ambitions.getDone() < 2)
		{
			return;
		}

		if (::World.Assets.getBusinessReputation() < 800)
		{
			return;
		}

		if (!::World.Ambitions.getAmbition("ambition.battle_standard").isDone())
		{
			return;
		}

		if (::World.Assets.getBusinessReputation() >= 1050 && ::World.FactionManager.isGreaterEvil())
		{
			this.m.IsDone = true;
			return;
		}

		this.m.Score = 10;
	}

});
