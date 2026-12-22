from dataclasses import dataclass, replace, asdict
from typing import Optional

from antlr.ast.AstUtils import AstUtils
from antlr.ast.SquirrelAstVisitor import SquirrelAstVisitor
from antlr.ast.SquirrelNode import SquirrelNode
from antlr.ast.nodes import Newslot, TableConstruction, Literal, BasicTableSlot
from antlr.crawlers import Crawler
from antlr.crawlers.def_helpers import DefsHelpers


@dataclass
class PerkDef:
	target: Optional[str] = None
	name: Optional[str] = None
	icon: Optional[str] = None
	description: Optional[str] = None


class PerkDefsCrawler(Crawler[list[PerkDef]]):
	@classmethod
	def filter_perk_defs(cls, node: SquirrelNode):
		if not isinstance(node.parent, Newslot):
			return False
		return "::Legends.Perk" == str(AstUtils.qualified_name(node.parent.lhs))

	def run(self, code: str) -> list[PerkDef]:
		tree = SquirrelAstVisitor.parse(code)

		result = []

		defs = AstUtils.find_first(tree, TableConstruction, self.filter_perk_defs)
		if not defs:
			print("::Legends.Perk table not found.")
			return result

		for slot in AstUtils.find(defs, BasicTableSlot, direct_child=True):
			data = PerkDef()

			data.target = f"{AstUtils.qualified_name(slot.parent.parent.lhs)}.{slot.name}"

			if not isinstance(slot.expr, TableConstruction):
				continue

			properties = dict()
			for innerSlot in slot.expr.slots:
				if literal := AstUtils.find_first(innerSlot, Literal):
					properties[innerSlot.key] = literal.real_value

			data = replace(data,
			   name=properties.get("Name", DefsHelpers.convert_to_display_name(slot.key)),
			   icon=properties.get("Icon", f"ui/perks/{DefsHelpers.convert_to_snake_case(slot.key)}.png"),
		    )

			if data.target:
				result.append(data)

		return result
