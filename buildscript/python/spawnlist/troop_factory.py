import math
import random
from dataclasses import dataclass
from typing import Optional

from spawnlist.spawnlist_crawler import SpawnList, Troop, TroopType, FixedTroop


class BoxMuller:
	def __init__(self) -> None:
		self.use_last = False
		self.next_value = 0.0

	def generate(self) -> float:
		if self.use_last:
			self.use_last = False
			return self.next_value

		s = 0.0
		v1 = 0.0
		v2 = 0.0
		while s >= 1.0 or s == 0.0:
			v1 = 2.0 * random.randint(0, 999) / 1000.0 - 1.0
			v2 = 2.0 * random.randint(0, 999) / 1000.0 - 1.0
			s = v1 * v1 + v2 * v2

		factor = math.sqrt(-2.0 * math.log(s) / s)
		self.next_value = v2 * factor
		self.use_last = True
		return v1 * factor

	def box_muller(self, mean: float, deviation: float) -> float:
		return mean + self.generate() * deviation

	def next(self, min_val: float, max_val: float) -> float:
		deviations = 3.5
		midpoint = min_val + (max_val - min_val) / 2.0
		std_dev = (max_val - min_val) / 2.0 / deviations
		r = max_val + 1.0
		while r > max_val or r < min_val:
			r = self.box_muller(midpoint, std_dev)
		return r

_BoxMuller = BoxMuller()


@dataclass
class SpawnedTroop:
	type: Optional[str] = None
	num: Optional[int] = None
	credits: Optional[int] = None

class TroopFactory:
	@classmethod
	def sort_random_weight(cls, pairs) -> list:
		scored = []
		for weight, item in pairs:
			if weight is None or weight <= 0:
				continue
			u = random.random()
			key = u ** (1.0 / weight)
			scored.append((key, item))
		scored.sort(key=lambda entry: entry[0], reverse=True)
		return [item for _, item in scored]

	@classmethod
	def get_credits(cls, template: SpawnList, resources):
		credits = resources
		if template.min_r:
			credits = max(template.min_r, credits)
		return credits

	@classmethod
	def get_scale(cls, template: SpawnList, resources):
		if template.max_r:
			return float(resources) / float(template.max_r)
		return 1.0

	@classmethod
	def selectDynamicTroops(cls, template:SpawnList, resources: int, scale:float, troop_map:dict[str, SpawnedTroop], _credits: int, limit: int):
		credits = _credits
		if template.troops and len(template.troops) > 0:
			tries = limit
			while credits > 0 and tries > 0:
				credits = cls.dynamicSelectTroop(template.troops, resources, scale, troop_map, credits)
				tries -= 1
		return credits

	@classmethod
	def dynamicSelectTroop(cls, troops:list[Troop], resources:int, scale:float, _map:dict[str, SpawnedTroop], credits:int):
		def fails_roll(t:TroopType|FixedTroop, number):
			if callable(t.roll):
				return not t.roll(number)
			chance = 1.0 / (1.0 + (number * 0.5)) * 100
			return random.randint(1, 100) > chance

		candidates:list[tuple[int, Troop]] = []
		T:list[Troop] = []
		total_weight = 0

		for t in troops:
			if t.max_r and resources > t.max_r:
				continue

			if t.min_r and resources < t.min_r:
				continue

			if t.weight == 0 or t.weight is None:
				T.append(t)
				continue

			total_weight += t.weight
			candidates.append((t.weight, t))

		T.extend(cls.sort_random_weight(candidates))

		for troop in T:
			if isinstance(troop, FixedTroop):
				key = troop.type
				if key not in _map:
					_map[str(key)] = SpawnedTroop(troop.type, 0)

				if troop.roll and fails_roll(troop, _map[str(key)].num):
					continue

				count = 1
				if troop.min_count:
					count = troop.min_count

				credits -= troop.cost * count
				_map[str(key)].num += count

				if troop.max_count:
					for i in range(count, troop.max_count):
						if credits <= 0:
							break
						weight = 100
						if troop.weight:
							weight = troop.weight
						if random.randint(0, 99) < weight:
							credits -= troop.cost
							_map[str(key)].num += 1

				continue

			if not troop.sorted_types or len(troop.sorted_types) == 0:
				continue

			points = troop.sorted_types[0].cost
			if len(troop.sorted_types) > 1:
				mean_scaled = troop.min_mean + scale * (troop.max_mean - troop.min_mean)
				points = max(points, _BoxMuller.box_muller(mean_scaled, troop.deviation))

			for sorted_type in reversed(troop.sorted_types):
				if sorted_type.cost > points:
					continue

				index = random.randint(0, len(sorted_type.types) - 1)
				troop_type = sorted_type.types[index]
				if troop_type.max_r and resources > troop_type.max_r:
					continue

				if troop_type.min_r and resources < troop_type.min_r:
					continue

				key = troop_type.type
				if key not in _map:
					_map[str(key)] = SpawnedTroop(troop_type.type, 0)

				if troop_type.max_count and _map[str(key)].num >= troop_type.max_count:
					continue

				if hasattr(troop, 'roll') and troop.roll:
					if fails_roll(troop, _map[str(key)].num):
						continue
				elif troop_type.roll:
					if fails_roll(troop_type, _map[str(key)].num):
						continue
				# print("picked", troop_type.type, "with cost:", troop_type.cost)
				credits -= troop_type.cost
				_map[str(key)].num += 1
				return credits
		return credits

	@classmethod
	def buildDynamicTroopList(cls, template:SpawnList, resources: int) -> list[SpawnedTroop]:
		credits = cls.get_credits(template, resources)
		scale = cls.get_scale(template, resources)
		troop_map = dict[str, SpawnedTroop]()

		if template.fixed:
			credits = cls.dynamicSelectTroop(template.fixed, resources, scale, troop_map, credits)

		count = 0
		for k, v in troop_map.items():
			count += v.num

		party_size_limit = 200 - count

		credits = max(0, cls.selectDynamicTroops(template, resources, scale, troop_map, credits, party_size_limit))

		T = []
		for k, v in troop_map.items():
			v.credits = credits
			T.append(v)

		return T
