this.legend_raging_hyena_potion_effect <- this.inherit("scripts/skills/skill", {
	m = {
		FreeSlotTypes = [
			::Const.Items.ArmorUpgrades.Tabard,
			::Const.Items.ArmorUpgrades.Cloak,
			::Const.Items.HelmetUpgrades.Vanity
		]
	},

	function create() {
		::Legends.Effects.onCreate(this, ::Legends.Effect.LegendRagingHyenaPotion);
		this.m.Description = "Mutated muscles allow %them% to carry looser attire without much bother. Seems to have developed an unexpected interest in mirrors, too.";
		this.m.Order = ::Const.SkillOrder.Perk;
	}

	function getTooltip() {
		local ret = [
			{
				id = 1,
				type = "title",
				text = this.getName()
			},
			{
				id = 2,
				type = "description",
				text = this.getDescription()
			},
			{
				id = 11,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Tabards, cloaks and helmet vanity layers weigh nothing. This impacts [color=%perk%]Nimble[/color] and [color=%perk%]Lithe[/color]."
			},
			{
				id = 12,
				type = "hint",
				icon = "ui/tooltips/warning.png",
				text = "Further mutations will cause a longer period of sickness"
			}
		];
		return ret;
	}

	function onDeath(_fatalityType) {
		if (_fatalityType != ::Const.FatalityType.Unconscious) {
			::World.Statistics.getFlags().set("isRagingHyenaPotionAcquired", false);
		}
	}

	function onDismiss() {
		::World.Statistics.getFlags().set("isRagingHyenaPotionAcquired", false);
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		return "Tabards, cloaks and helmet vanity layers weigh nothing";
	}
});
