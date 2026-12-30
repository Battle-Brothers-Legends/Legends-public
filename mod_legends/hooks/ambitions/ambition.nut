::mods_hookBaseClass("ambitions/ambition", function (o) {
	o.buildText <- function (_text) {
		local brothers = ::Legends.Roster.getHumans(true);
		local brother1 = ::Math.rand(0, brothers.len() - 1);
		local brother2 = ::Math.rand(0, brothers.len() - 1);

		if (brothers.len() >= 2) {
			while (brother1 == brother2) {
				brother2 = ::Math.rand(0, brothers.len() - 1);
			}
		}

		local vars = [
			[
				"SPEECH_ON",
				"\n\n[color=#bcad8c]\""
			],
			[
				"SPEECH_START",
				"[color=#bcad8c]\""
			],
			[
				"SPEECH_OFF",
				"\"[/color]\n\n"
			],
			[
				"companyname",
				::World.Assets.getName()
			],
			[
				"randombrother",
				brothers.len() < 2 ? "unknown" : brothers[brother1].getName()
			],
			[
				"randombrother2",
				brothers.len() < 2 ? "unknown" : brothers[brother2].getName()
			]
		];

		this.onPrepareVariables(vars);

		::Const.LegendMod.extendVarsWithPronouns(vars, brothers[brother1], "randombrother");
		::Const.LegendMod.extendVarsWithPronouns(vars, brothers[brother2], "randombrother2");

		local veteran = brothers[0];
		local lowestHP = brothers[0];
		local highest_bravery_bro = brothers[0];
		foreach (bro in brothers) {
			if (bro.getHireTime() < veteran.getHireTime()) {
				veteran = bro;
			}

			if (bro.getHitpoints() < lowestHP.getHitpoints()) {
				lowestHP = bro;
			}

			if (bro.getCurrentProperties().getBravery() > highest_bravery_bro.getCurrentProperties().getBravery()) {
				highest_bravery_bro = bro;
			}
		}

		::Const.LegendMod.extendVarsWithPronouns(vars, veteran, "veteranbrother");
		::Const.LegendMod.extendVarsWithPronouns(vars, lowestHP, "lowesthp");
		::Const.LegendMod.extendVarsWithPronouns(vars, highest_bravery_bro, "bravest_brother");

		foreach (key, value in this.m) {
			if (::MSU.isKindOf(value, "actor")) {
				::Const.LegendMod.extendVarsWithPronouns(vars, value, key.tolower());
			}
		}
		return this.buildTextFromTemplate(_text, vars);
	}

	o.getSuccessText <- function () {
		return this.buildText(this.m.SuccessText);
	}
});
