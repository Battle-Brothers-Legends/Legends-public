::mods_hookExactClass("ambitions/ambitions/defeat_undead_ambition", function(o) 
{
	local create = o.create;
	o.create = function () {
		create();
		this.m.SuccessText = "[img]gfx/ui/events/event_73.png[/img]Walking corpses shambling about in rags. The graveyards of every hamlet soon began to vomit them up, yet it was only the beginning. Ancient legions from an age long past awoke. Never tiring, never fearful, they marched on like a cold machine, ever forward. They conquered the known world once, and they may well have done so again, were it not for a tightly-knit band of mercenaries.%SPEECH_ON%Dead men marching, walking bones in foreign armor, things not from this world... I never thought I\'d see such horrors. But we prevailed!%SPEECH_OFF%%bravest_brother% exclaims, holding high %their_bravest_brother% weapon as if to signal a charge.%SPEECH_ON%The %companyname% prevailed even against this enemy! Who would stand against us now?%SPEECH_OFF%Who, indeed?";
	}
	
	o.onUpdateScore = function ()
	{
		if (::World.Assets.getOrigin().getID() == "scenario.legends_inquisition" && ::World.FactionManager.isUndeadScourge())
		{
			this.m.Score = 100; //  effectively guarantee that this ambition is available during the Undead crisis for the Inquisition origin
			return;
		}

		if (!::World.FactionManager.isUndeadScourge())
		{
			return;
		}

		if (!::World.Ambitions.getAmbition("ambition.make_nobles_aware").isDone())
		{
			return;
		}

		if (::World.Assets.getBusinessReputation() < 1500)
		{
			return;
		}

		this.m.Score = 10;
	}

});
