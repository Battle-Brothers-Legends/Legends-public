import math
from collections import defaultdict
from dataclasses import dataclass, field, replace
from functools import reduce
from typing import Optional

from antlr.ast.AstUtils import AstUtils
from antlr.ast.SquirrelAstVisitor import SquirrelAstVisitor
from antlr.ast.nodes import Newslot, TableConstruction, Literal, ArrayConstruction, DotAccess, BasicTableSlot, \
	StringLiteral, AssignOp, MultiplyOp, FloatLiteral, BooleanLiteral
from antlr.crawlers import Crawler


@dataclass(frozen=True)
class FixedTroop:
	type: Optional[str] = None
	weight: Optional[int] = None
	max_r: Optional[int] = None
	min_r: Optional[int] = None
	max_count: Optional[int] = None
	min_count: Optional[int] = None
	cost: Optional[int] = None
	roll: Optional[bool] = False


@dataclass(frozen=True)
class TroopType:
	type: Optional[str] = None
	max_r: Optional[int] = None
	min_r: Optional[int] = None
	max_count: Optional[int] = None
	cost: Optional[int] = None
	roll: Optional[bool] = False

@dataclass(frozen=True)
class SortedCostGroup:
	cost: Optional[int] = None
	types: list[TroopType] = field(default_factory=list)

@dataclass(frozen=True)
class Troop:
	weight: Optional[int] = 0
	max_r: Optional[int] = None
	min_r: Optional[int] = None
	types: Optional[list[TroopType]] = field(default_factory=list)
	roll: Optional[bool] = None
	# dynamic fields not parsed
	sorted_types: list[SortedCostGroup] = field(default_factory=list)
	mean: Optional[float] = None
	variance: Optional[float] = None
	deviation: Optional[float] = None
	min_mean: Optional[float] = None
	max_mean: Optional[float] = None


@dataclass(frozen=True)
class SpawnList:
	const: Optional[str] = None
	name: Optional[str] = None
	max_r: Optional[int] = None
	min_r: Optional[int] = None
	fixed: Optional[list[Troop]] = field(default_factory=list)
	troops: Optional[list[Troop]] = field(default_factory=list)


class SpawnListCrawler(Crawler[list[SpawnList]]):
	IGNORED_SPAWN_KEYS = {"Troops", "Unit", "TroopsMap"}

	@staticmethod
	def get_content(file):
		try:
			with open(file, 'r', encoding='utf-8') as file:
				return file.read()
		except:
			raise Exception("File not found")


	@classmethod
	def filter(cls, field, target):
		return lambda s: s.name == field and s.parent == target


	def run(self, code: str) -> list[SpawnList]:
		result = []
		tree = SquirrelAstVisitor.parse(code)

		tables = AstUtils.find(
			tree, TableConstruction,
			lambda t: isinstance(t.parent, Newslot) or isinstance(t.parent, AssignOp)
		)

		for table in tables:
			data = SpawnList()
			if (isinstance(table.parent, AssignOp) or isinstance(table.parent, Newslot)) and isinstance(table.parent.lhs, DotAccess):
				data = replace(data, const=AstUtils.qualified_name(table.parent.lhs))

			if "::Const.World.Spawn." not in data.const:
				continue

			if value := AstUtils.find_first(table, BasicTableSlot, self.filter("Name", table)):
				if isinstance(value.expr, StringLiteral):
					data = replace(data, name=value.expr.value.strip('"'))

			if value := AstUtils.find_first(table, BasicTableSlot, self.filter("MinR", table)):
				if (real_value := self.parse_int(value.expr)) is not None:
					data = replace(data, min_r=real_value)
				else:
					print("non int MinR detected", data.const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, self.filter("MaxR", table)):
				if (real_value := self.parse_int(value.expr)) is not None:
					data = replace(data, max_r=real_value)
				else:
					print("non int MaxR detected", data.const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, self.filter("Troops", table)):
				if isinstance(value.expr, ArrayConstruction):
					data = replace(data, troops=self.parse_troops(data.const, value.expr))

			if value := AstUtils.find_first(table, BasicTableSlot, self.filter("Fixed", table)):
				if isinstance(value.expr, ArrayConstruction):
					data = replace(data, fixed=self.parse_fixed_troops(data.const, value.expr))

			if data.name:
				result.append(data)
		return self.calculate_spawn_costs(result)

	@classmethod
	def parse_fixed_troops(cls, const:str|None, array: ArrayConstruction):
		result = []

		for table in array.expressions:
			data = FixedTroop()
			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Type", table)):
				if isinstance(value.expr, DotAccess):
					data = replace(data, type=AstUtils.qualified_name(value.expr))

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Weight", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, weight=real_value)
				else:
					print("non int Weight detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MaxR", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, max_r=real_value)
				else:
					print("non int MaxR detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MinR", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, min_r=real_value)
				else:
					print("non int MinR detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MaxCount", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, max_count=real_value)
				else:
					print("non int MaxCount detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MinCount", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, min_count=real_value)
				else:
					print("non int MinCount detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Cost", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, cost=real_value)
				else:
					print("non int Cost detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Roll", table)):
				if (real_value := cls.parse_bool(value.expr)) is not None:
					data = replace(data, roll=real_value)
				else:
					print("non bool Roll detected", const, value)

			result.append(data)
		return result

	@classmethod
	def parse_troops(cls, const:str|None, array: ArrayConstruction):
		result = []
		for table in array.expressions:
			data = Troop()
			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Weight", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, weight=real_value)
				else:
					print("non int Weight detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MaxR", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, max_r=real_value)
				else:
					print("non int MaxR detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MinR", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					data = replace(data, min_r=real_value)
				else:
					print("non int MinR detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Roll", table)):
				if (real_value := cls.parse_bool(value.expr)) is not None:
					data = replace(data, roll=real_value)
				else:
					print("non bool Roll detected", const, value)

			if array := AstUtils.find_first(table, BasicTableSlot, cls.filter("Types", table)):
				if isinstance(array.expr, ArrayConstruction):
					data = replace(data, types=cls.parse_types(const, array.expr))

			result.append(data)
		return result

	@classmethod
	def parse_types(cls, const:str|None, array: ArrayConstruction) -> list[TroopType]:
		result = []
		for table in array.expressions:
			troop = TroopType()

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Cost", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					troop = replace(troop, cost=real_value)
				else:
					print("non int Cost detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MaxR", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					troop = replace(troop, max_r=real_value)
				else:
					print("non int MaxR detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MinR", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					troop = replace(troop, min_r=real_value)
				else:
					print("non int MinR detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("MaxCount", table)):
				if (real_value := cls.parse_int(value.expr)) is not None:
					troop = replace(troop, max_count=real_value)
				else:
					print("non int MaxCount detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Roll", table)):
				if (real_value := cls.parse_bool(value.expr)) is not None:
					troop = replace(troop, roll=real_value)
				else:
					print("non bool Roll detected", const, value)

			if value := AstUtils.find_first(table, BasicTableSlot, cls.filter("Type", table)):
				if isinstance(value.expr, DotAccess):
					troop = replace(troop, type=AstUtils.qualified_name(value.expr))

			result.append(troop)
		return result

	@classmethod
	def calculate_spawn_costs(cls, spawn_lists: list[SpawnList]) -> list[SpawnList]:
		updated_spawn_lists: list[SpawnList] = []

		for spawn_list in spawn_lists:
			if spawn_list.const in cls.IGNORED_SPAWN_KEYS or spawn_list.name is None or not spawn_list.troops:
				updated_spawn_lists.append(spawn_list)
				continue

			updated_troops: list[Troop] = []

			for troop in spawn_list.troops:
				if not troop.types:
					updated_troops.append(troop)
					continue

				cost_map: dict[int, list[TroopType]] = defaultdict(list)
				for tt in troop.types:
					cost = tt.cost if tt.cost is not None else 0
					cost_map[cost].append(tt)

				sorted_types = [
					SortedCostGroup(cost=cost, types=types)
					for cost, types in sorted(cost_map.items(), key=lambda item: item[0])
				]

				if len(sorted_types) == 1:
					updated_troops.append(replace(troop, sorted_types=sorted_types))
					continue

				count = float(len(sorted_types))

				mean = reduce(lambda p, c: p + c, list(map(lambda o: o.cost, sorted_types))) / count

				variance = list(map(lambda o: math.pow(o.cost - mean, 2.0), sorted_types))
				variance = reduce(lambda p, c: p + c, variance) / count
				deviation = math.pow(variance, 0.5)

				min_mean = sorted_types[0].cost - deviation
				max_mean = sorted_types[-1].cost + deviation

				updated_troops.append(
					replace(
						troop,
						sorted_types=sorted_types,
						mean=mean,
						variance=variance,
						deviation=deviation,
						min_mean=min_mean,
						max_mean=max_mean,
					)
				)

			updated_spawn_lists.append(replace(spawn_list, troops=updated_troops))

		return updated_spawn_lists

	@classmethod
	def parse_int(cls, node):
		if isinstance(node, Literal):
			return node.real_value
		if isinstance(node, MultiplyOp):
			return cls.parse_int(node.lhs) * cls.parse_int(node.rhs)
		print("not handled node for parse_int:", node)
		return None

	@classmethod
	def parse_bool(cls, node):
		if isinstance(node, Literal):
			return node.real_value
		if isinstance(node, BooleanLiteral):
			return node.real_value
		print("not handled node for parse_bool:", node)
		return None
