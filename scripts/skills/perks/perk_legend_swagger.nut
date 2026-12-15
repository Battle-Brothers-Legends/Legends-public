this.perk_legend_swagger <- this.inherit("scripts/skills/skill", {
	m = {
		ArmorAdded = 0,
		HelmetAdded = 0
	},

	function create() {
		::Legends.Perks.onCreate(this, ::Legends.Perk.LegendSwagger);
		this.m.Type = ::Const.SkillType.Perk | ::Const.SkillType.StatusEffect;
	}

	function getTooltip() {
		local tooltip = this.skill.getTooltip();
		tooltip.extend(this.getDynamicTooltip());
		return tooltip;
	}

	function getDynamicTooltip(_actor = null) {
		local bonus = this.getBonus(_actor);
		local ret = [];
		if (::Math.floor(bonus) > 0) {
			ret.extend([
				{
					id = 10,
					type = "text",
					icon = "ui/icons/armor_body.png",
					text = "[color=%positive%]+" + ::Math.floor(bonus) + "[/color] armor condition added at start of combat"
				},
				{
					id = 11,
					type = "text",
					icon = "ui/icons/armor_head.png",
					text = "[color=%positive%]+" + ::Math.floor(bonus / 2) + "[/color] helmet condition added at start of combat"
				}
			]);
		} else {
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/warning.png",
				text = "This character is not wearing armor or their armor is too cheap to gain a bonus"
			});
		}

		return ret;
	}

	function onCombatStarted() {
		this.m.ArmorAdded = ::Math.floor(this.getBonus());
		this.m.HelmetAdded = ::Math.floor(this.getBonus() / 2);
	}

	function onUpdate(_properties) {
		if (("State" in ::Tactical) && ::Tactical.State != null) {
			_properties.Armor[::Const.BodyPart.Body] += this.m.ArmorAdded;
			_properties.Armor[::Const.BodyPart.Head] += this.m.HelmetAdded;
			_properties.ArmorMax[::Const.BodyPart.Body] += this.m.ArmorAdded;
			_properties.ArmorMax[::Const.BodyPart.Head] += this.m.HelmetAdded;
		}
	}

	function onCombatFinished() {
		this.m.ArmorAdded = 0;
		this.m.HelmetAdded = 0;
	}

	function getBonus(_actor = null) {
		local actor = _actor != null ? _actor : this.getContainer().getActor();
		local bonus = ::Math.max(actor.getCurrentProperties().getBravery() / 2, 1);
		local mood = actor.getMood();
		if (mood == ::Const.MoodState.Concerned || mood == ::Const.MoodState.Disgruntled || mood == ::Const.MoodState.Angry) {
			return 0;
		}
		else if (mood == ::Const.MoodState.InGoodSpirit) {
			bonus *= 1.1;
		}
		else if (mood == ::Const.MoodState.Eager) {
			bonus *= 1.2;
		}
		else if (mood == ::Const.MoodState.Euphoric) {
			bonus *= 1.3;
		}
		return ::Math.floor(bonus);
	}

	function getActorHoverTooltip(_activeEntity, _stacks = 1) {
		local bonus = this.getBonus();
		return (bonus > 0 ? ("[color=%positive%]+" + ::Math.floor(bonus) + "[/color] " + ::Legends.Text.inlineIcons("armor_body") + ", [color=%positive%]+" + ::Math.floor(bonus / 2) + "[/color] " + ::Legends.Text.inlineIcons("armor_head")) : null);
	}
});
