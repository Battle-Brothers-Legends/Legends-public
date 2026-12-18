import re

from antlr.ast.AstUtils import AstUtils
from antlr.ast.SquirrelAstVisitor import SquirrelAstVisitor
from antlr.ast.nodes import Newslot, TableConstruction
from antlr.crawlers import Crawler
from antlr.crawlers.perk_defs_crawler import PerkDef

class PerkStringsCrawler(Crawler[list[PerkDef]]):
	def __init__(self, perks: list[PerkDef]):
		self.perks = perks
		self._by_target = {p.target: p for p in perks}

	def run(self, code: str) -> list[PerkDef]:
		tree = SquirrelAstVisitor.parse(code)

		slots = AstUtils.find(tree, Newslot)

		if not slots:
			print("No perk strings found")

		for slot in slots:
			if perk := self._by_target.get(f"::Legends.Perk.{slot.lhs.name}", None):
				perk.description = self._fix_pls(slot.rhs.value.removeprefix('@"').removesuffix('"').strip())

		return self.perks

	@classmethod
	def _fix_pls(cls, text: str) -> str:
		text = re.sub(r"\[/?color(?:=[^\]]*)?\]", "", text)
		text = text.replace("[u]", "<u>").replace("[/u]", "</u>")
		text = text.replace("[b]", "**").replace("[/b]", "**")
		text = text.replace("[i]", "*").replace("[/i]", "*")
		text = text.replace("\n• ", "\n- ")
		return text
