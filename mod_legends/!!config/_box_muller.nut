::Legends.BoxMuller <- {
	UseLast = false,
	NextValue = 0.0,

	generate = function () {
		if (this.UseLast) {
			this.UseLast = false;
			return this.NextValue;
		}
		local s = 0.0;
		local v1 = 0.0;
		local v2 = 0.0;
		while (s >= 1.0 || s == 0.0) {
			v1 = 2.0 * ::Math.rand(0, 1000) / 1000 - 1.0;
			v2 = 2.0 * ::Math.rand(0, 1000) / 1000 - 1.0;
			s = v1 * v1 + v2 * v2;
		}

		s = ::Math.pow(-2.0 * log(s) / s, 0.5);
		this.NextValue = v2 * s;
		this.UseLast = true;
		return v1 * s;
	}

	BoxMuller = function (_mean, _deviation) {
		local g = this.generate();
		return _mean + g * _deviation;
	}

	Next = function (_min, _max) {
		local deviations = 3.5;
		local r = _max + 1; //so we iterate at least once
		while (r > _max || r < _min) {
			r = this.BoxMuller(_min + (_max - _min) / 2.0, (_max - _min) / 2.0 / deviations);
		}
		return r;
	}
}
