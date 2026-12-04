local ignoredKeys = [
	"Troops",
	"Unit",
	"TroopsMap"
];

function onCostCompare(_t1, _t2) {
	if (_t1.Cost < _t2.Cost)
		return -1;
	else if (_t1.Cost > _t2.Cost)
		return 1;
	return 0;
}

foreach (k, v in ::Const.World.Spawn) {
	if (::Legends.S.oneOf(k, ignoredKeys))
		continue; // skip non-units definitions in ::Const.World.Spawn namespace

	if (typeof(v) != "table" || !v.rawin("Name") || !v.rawin("Troops"))
		continue; // ensure it's one of troops definitions here

//	::logInfo("Calculating costs for " + k);
	foreach (i, _t in v.Troops) {
		// guard edge cases that could lead to empty rolls
		if (!("MinR" in _t) && ::Legends.Array.all(_t.Types, @(t) "MinR" in t)) {
			_t.MinR <- _t.Types.map(@(t) t.MinR).reduce(@(p, c) ::Math.min(p, c));
		}
		if (!("MaxR" in _t) && ::Legends.Array.all(_t.Types, @(t) "MaxR" in t)) {
			_t.MaxR <- _t.Types.map(@(t) t.MaxR).reduce(@(p, c) ::Math.max(p, c));
		}

		local costMap = {};
		foreach (tt in _t.Types) {
			if (!(tt.Cost in costMap)) {
				costMap[tt.Cost] <- []
			}
			costMap[tt.Cost].append(tt)
		}

		_t.SortedTypes <- [];

		foreach (k, v in costMap) {
			_t.SortedTypes.append({
				Cost = k,
				Types = v
			})
		}

		if (_t.SortedTypes.len() == 1) {
			continue;
		}

		_t.SortedTypes.sort(onCostCompare);

		local count = v.Troops[i].SortedTypes.len() * 1.0;

		local mean = v.Troops[i].SortedTypes
			.map(@(o) o.Cost)
			.reduce(@(p, c) p + c) / count;

		local variance = v.Troops[i].SortedTypes
			.map(@(o) ::Math.pow(o.Cost - mean, 2.0))
			.reduce(@(p, c) p + c) / count;

		local deviation = ::Math.pow(variance, 0.5);

		v.Troops[i].Mean <- mean;
		v.Troops[i].Variance <- variance;
		v.Troops[i].Deviation <- deviation;
		v.Troops[i].MinMean <- v.Troops[i].SortedTypes[0].Cost - deviation;
		v.Troops[i].MaxMean <- v.Troops[i].SortedTypes.top().Cost + deviation;
//		::logInfo(" mean  " + mean + " variance " + variance + " deviation " + deviation + " min " + v.Troops[i].MinMean + " max " + v.Troops[i].MaxMean)
	}
}
