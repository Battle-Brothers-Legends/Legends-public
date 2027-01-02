::Legends <- {
	ID = "mod_legends",
	Version = "20.0.15",
	Name = "Legends Mod",
	BuildName = "Professions & Protectors",
	IsStartingNewCampaign = false
};

::mods_registerMod(::Legends.ID, ::Legends.Version, ::Legends.Name);
::include("mod_legends/compat_defs.nut");
local queue = [
	"mod_legends_assets(>=20.0.11)",
	"mod_msu(>=1.9.0)",
	"vanilla(>=1.5.2-3)",
	"vanilla(<1.5.3)",
	"dlc_lindwurm",
	"dlc_unhold",
	"dlc_wildmen",
	"dlc_desert",
	"dlc_paladins",
	//"mod_events_delayed_fix_legends",
	">blazing_deserts_plus(>=0.12)",
	">of_flesh_and_faith_plus(>=4.0.6)",
	"!mod_tooltip_extension(<=1.01)"
];
foreach (mod in ::Legends.Compat.HardIncompat.List)
	queue.push("!" + mod.ID + (mod.Version == null ? "" : "(<=" + mod.Version + ")"));
::mods_queue(::Legends.ID, queue.reduce(@(p, n) ::format("%s, %s", p, n)), function () {
	::Legends.Mod <- ::MSU.Class.Mod(::Legends.ID, ::Legends.Version, ::Legends.Name);
	::Legends.Mod.Registry.addModSource(::MSU.System.Registry.ModSourceDomain.GitHub, "https://github.com/Battle-Brothers-Legends/Legends-public");
	::Legends.Mod.Registry.setUpdateSource(::MSU.System.Registry.ModSourceDomain.GitHub);
	// loading mod files
	::include("mod_legends/load.nut");

	if (::mods_getRegisteredMod("blazing_deserts_plus") != null) {
		::logInfo("Blazing Desert Plus detected, loading compatibility patch");
		foreach (file in ::IO.enumerateFiles("mod_legends/patch/bdplus/"))
			::include(file);
	}

	if (::mods_getRegisteredMod("of_flesh_and_faith_plus") != null) {
		::logInfo("Of Flesh and Faith Plus detected, loading compatibility patch");
		foreach (file in ::IO.enumerateFiles("mod_legends/patch/offplus/"))
			::include(file);
	}

	if (::mods_getRegisteredMod("mod_stronghold") != null) {
		::logInfo("Stronghold detected, loading compatibility patch");
		foreach (file in ::IO.enumerateFiles("mod_legends/patch/stronghold/"))
			::include(file);
	}
});

// some mods can be easily 'fixed' by loading after legends, that what it is for
::mods_registerMod(::Legends.ID + "_load_order_fix", ::Legends.Version, ::Legends.Name + " - Load order fix");
::mods_queue(::Legends.ID + "_load_order_fix", [
	">mod_legends", // mods listed here will be forced to load after legends
	"<mod_prepare_carefully",
	"<mod_stronghold",
].reduce(@(p, n) ::format("%s, %s", p, n)), function () {});

// compat mod
::mods_registerMod(::Legends.ID + "_compat_check", ::Legends.Version, ::Legends.Name + " - Compat");
::mods_queue(::Legends.ID + "_compat_check", ">mod_legends, >mod_stronghold", function () {
	::include("mod_legends/compat.nut");

	// patches that wrap what the other mod hooks, so they have to load after it
	// I don't really know how else to do this so it's a little ugly but works ig
	if (::mods_getRegisteredMod("mod_stronghold") != null) {
		foreach (file in ::IO.enumerateFiles("mod_legends/patch_late/stronghold/"))
			::include(file);
	}
});
