::mods_hookExactClass("ui/screens/tactical/modules/topbar/tactical_screen_topbar_event_log", function (o) {
	local log_newline = o.log_newline;
	o.log_newline = function () {
		if (this.m.JSHandle != null) {
			return ::Legends.Mod.ModSettings.getSetting("CondensedLogging").getValue() ? null : log_newline();
		}
	}

	local logEx = o.logEx;
	o.logEx = function (_text) {
		if (this.m.JSHandle != null) {
			return logEx(_text);
		}
	}

	local log = o.log;
	o.log = function (_text) {
		if (this.m.JSHandle != null) {
			return ::Legends.Mod.ModSettings.getSetting("CondensedLogging").getValue() ? this.logEx(_text) : log(_text);
		}
	}

	local clear = o.clear;
	o.clear = function () {
		if (this.m.JSHandle != null) {
			return clear();
		}
	}
});
