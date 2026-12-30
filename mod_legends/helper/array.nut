::Legends.Array <- {};

/**
* Returns true if AT LEAST ONE element matches the predicate
* @param _predicate - lambda, anonymous function or reference to function
*/
::Legends.Array.any <- function (_array, _predicate) {
	foreach (item in _array) {
		if (_predicate(item)) {
			return true;
		}
	}
	return false;
};

/**
* Returns true only if EVERY element matches the predicate
* @param _predicate - lambda, anonymous function or reference to function
*/
::Legends.Array.all <- function (_array, _predicate) {
	foreach (item in _array) {
		if (!_predicate(item)) {
			return false;
		}
	}
	return true; // empty array will also be true
};

::Legends.Array.extend <- @(_array, _item, _count = 1) _array.extend(array(_count, _item));

/**
* Shuffles array with weights in mind using Efraimidis-Spirakis random weight sort,
* @param _array [[weight, item], ...], where `weigth` > 0
* @return [item0, item1, ...]
*/
::Legends.Array.shuffleWeighted <- function (_array) {
	local scored = [];
	foreach (pair in _array.filter(@(_, _entry) _entry[0] > 0)) {
		local rng = ::Math.rand(1, 32767).tofloat() / 32767.0;
		local key = ::Math.pow(rng, 1.0 / pair[0].tofloat());
		scored.push([key, pair[1]]);
	}
	scored.sort(function(a, b) {
		if (a[0] > b[0]) return -1;
		if (a[0] < b[0]) return 1;
		return 0;
	});
	return scored.map(@(_entry) _entry[1]);
};

::Legends.Array.rollWeighted <- function (_array) {
	local candidates = _array.filter(@(_, t) t[0] > 0);
	if (!candidates.len())
		return null;
	local totalWeight = candidates.map(@(t) t[0]).reduce(@(p, c) p + c);
	local r = ::Math.rand(0, totalWeight);
	local selected = candidates.filter(@(_, t)(r -= t[0]) <= 0);
	if (!selected.len())
		return null;
	return selected[0];
};

::Legends.Array.rand <- @(_array) (_array.len() > 0 ? _array[::Math.rand(0, _array.len() - 1)] : null);
