::mods_hookExactClass("ui/screens/tactical/modules/topbar/tactical_screen_topbar_event_log", function (o) {
	local log_newline = o.log_newline;
	o.log_newline = function () {
		return ::Legends.Mod.ModSettings.getSetting("CondensedLogging").getValue() ? null : log_newline();
	}

	local log = o.log;
	o.log = function (_text) {
		return ::Legends.Mod.ModSettings.getSetting("CondensedLogging").getValue() ? this.logEx(_text) : log(_text);
	}
});
