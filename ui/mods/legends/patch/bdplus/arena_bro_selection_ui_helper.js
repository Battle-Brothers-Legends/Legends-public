var ArenaBroSelectionUIHelper_createRowsDIV = ArenaBroSelectionUIHelper.prototype.createRowsDIV;
ArenaBroSelectionUIHelper.prototype.createRowsDIV = function(_definitions, _parentDiv) {
	if ('CrushingDamage' in _definitions) {
		_definitions.CrushingDamage.IconPath = Path.GFX + Asset.ICON_BLOCK;
		_definitions.CrushingDamage.TooltipId = TooltipIdentifier.CharacterStats.Block;
	}
	ArenaBroSelectionUIHelper_createRowsDIV.call(this, _definitions, _parentDiv);
};

var ArenaBroSelectionUIHelper_setProgressbarValues = ArenaBroSelectionUIHelper.prototype.setProgressbarValues;
ArenaBroSelectionUIHelper.prototype.setProgressbarValues = function(_data) {
	ArenaBroSelectionUIHelper_setProgressbarValues.call(this, _data);
	this.setProgressbarValue(this.mRightStatsRows.CrushingDamage.Progressbar, _data, 'block', 'blockMax', 'blockLabel');
};

// the portrait is shown at its real size, fitting it into the box shrinks bros with tall or wide gear
var ArenaBroSelectionUIHelper_createBroSelectionRightColumnDiv = ArenaBroSelectionUIHelper.prototype.createBroSelectionRightColumnDiv;
ArenaBroSelectionUIHelper.prototype.createBroSelectionRightColumnDiv = function(_container) {
	ArenaBroSelectionUIHelper_createBroSelectionRightColumnDiv.call(this, _container);
	this.mBroImage.load(function() {
		$(this).centerImageWithinParent(0, 0, 1.0, false);
	});
};

var ArenaBroSelectionUIHelper_updateBroDetailsPanel = ArenaBroSelectionUIHelper.prototype.updateBroDetailsPanel;
ArenaBroSelectionUIHelper.prototype.updateBroDetailsPanel = function(_element) {
	ArenaBroSelectionUIHelper_updateBroDetailsPanel.call(this, _element);
	if (_element !== null && _element.length > 0) {
		this.mBroImage.centerImageWithinParent(0, 0, 1.0, false);
	}
};
