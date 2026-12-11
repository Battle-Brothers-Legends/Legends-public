ArenaFightSelectionUIHelper.prototype.updateFightDetailsPanel = function (_element) {
	if (_element !== null && _element.length > 0) {
		var data = _element.data('entry');

		this.mFightImage.attr('src', Path.GFX + data['ImagePath']);
		this.mFightImage.centerImageWithinParent(0, 0, 1.0);

		this.mFightName.html(data['Name']);

		this.mFightConditionsScrollContainer.empty();

		if ('Conditions' in data && data.Conditions !== null) {
			for (var i = 0; i < data.Conditions.length; ++i) {
				this.renderFightCondition(data.Conditions[i]);
			}
		}

		this.mFightTextScrollContainer.empty();
		this.mFightTextScrollContainer.html(data['Text']);

		if ('Composition' in data && data.Composition !== null) {
			for (var entity in data.Composition) {
				this.renderFightComposition(data.Composition[entity]);
			}
		}

		this.mDetailsContainer.removeClass('display-none').addClass('display-block');
	} else {
		this.mDetailsContainer.removeClass('display-block').addClass('display-none');
	}
};

ArenaFightSelectionUIHelper.prototype.renderFightComposition = function (_composition) {
	var compositionRow = $('<div class="fight-condition"/>');
	this.mFightTextScrollContainer.append(compositionRow);

	var image = $('<img/>');
	image.attr('src', Path.GFX + _composition.Icon);
	compositionRow.append(image);

	if ('Text' in _composition && _composition.Text !== null) {
		var text = $('<div class="text text-font-medium font-color-description"/>');
		compositionRow.append(text);

		var parsedText = XBBCODE.process({
			text: _composition.Text,
			removeMisalignedTags: false,
			addInLineBreaks: true
		});
		text.html(parsedText.html);
	}
}