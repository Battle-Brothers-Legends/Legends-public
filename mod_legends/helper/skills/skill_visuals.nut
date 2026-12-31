::Legends.SkillVisuals <- {
	Sprites = {
		Eyes = "legend_skill_eyes",
		Head = "legend_skill_head",
		Aura = "legend_skill_aura"
	},

	// placed like the stunned sprite, which *should* already have offsets for beast/dog/etc. entities
	function show(_actor, _sprite, _brush, _visible) {
		if (!_actor.hasSprite(_sprite)) {
			return;
		}

		local sprite = _actor.getSprite(_sprite);
		_visible = _visible && ::Legends.Mod.ModSettings.getSetting("SkillVisuals").getValue();
		if (sprite.Visible == _visible) {
			return;
		}

		if (_visible) {
			sprite.setBrush(_brush);
			sprite.Scale = _actor.getSprite("status_stunned").Scale;
			_actor.setSpriteOffset(_sprite, _actor.getSpriteOffset("status_stunned"));
		}

		sprite.Visible = _visible;
		_actor.setDirty(true);
	}
};
