import json
import os
import re
import shutil
from dataclasses import asdict

from antlr import Antlr4Runner
from antlr.crawlers.perk_defs_crawler import PerkDef, PerkDefsCrawler
from antlr.crawlers.perk_strings_crawler import PerkStringsCrawler
from antlr.crawlers.perk_tree_crawler import PerkTreeCrawler, PerkTreeDef
from wiki.generator import Generator


# noinspection method-may-be-static
class PerkTreeGenerator(Generator):
	PERK_FILES = (
		"z_perks_tree_class.nut",
		"z_perks_tree_defense.nut",
		"z_perks_tree_enemy_armor.nut",
		"z_perks_tree_enemy_traits.nut",
		"z_perks_tree_magic.nut",
		# "z_perks_tree_profession.nut", # todo, what happened to it?
		"z_perks_tree_traits.nut",
		"z_perks_tree_weapons.nut",
	)

	TEMPLATE_TITLE_ROW = """
<tr>
  <td colspan="2"><img src="{icon}"/><b>{text}</b></td>
</tr>
""".strip()
	TEMPLATE_HEADER_ROW = """
<tr align="center">
  <td>Tier</td>
  <td>Perk</td>
</tr>
""".strip()

	TEMPLATE_PERK_ROW = """
<tr align="center">
  <td>{tier}</td>
  <td>{perk}</td>
</tr>
""".strip()

	def __init__(self, root, output_path):
		self.root = root
		self.output_path = output_path

	def process(self):
		perks = self._get_perks()
		self._generate_perks(perks)
		self._generate_perk_trees(perks)

	def _generate_perks(self, perks: list[PerkDef]):
		output = [
			f"## Perks"
		]

		for perk in sorted(perks, key=lambda tree: tree.name):
			if not perk.description:
				continue
			output.append(f"### {perk.name}\n")
			output.append(f"<img src=\"{perk.icon}\"/>\n\n")
			output.append(perk.description)

			if perk != perks[-1]:
				output.append("\n---")

		print("Perk icons copied")

		gfx_dir = self.root / "gfx"
		for perk in perks:
			if not perk.icon:
				continue
			icon = gfx_dir / perk.icon
			if icon.exists():
				shutil.copy(icon, self.root / "wiki" / perk.icon)

		os.makedirs(self.root / self.output_path, exist_ok=True)
		with open((self.root / self.output_path / "Perks.md").resolve(), "w", encoding="utf-8") as f:
			f.write("\n".join(output))
		print("Perk.md generated")

	def _generate_perk_trees(self, perks: list[PerkDef]):
		perks = {p.target: p for p in perks}
		trees: list[PerkTreeDef] = [tree for f in self.PERK_FILES for tree in self._get_trees(f)]

		output = [
			f"## Perk trees"
		]

		for tree in sorted(trees, key=lambda tree: tree.name):
			output.append(f"### {tree.name}\n")
			output.append(self.TABLE_START)
			output.append(self.TEMPLATE_TITLE_ROW.format(icon=tree.icon, text=tree.name))
			output.append(self.TEMPLATE_HEADER_ROW)
			for perk in tree.tree:
				name = perks.get(f'::Legends.Perk.{perk.name}', None).name
				anchor = str(name).lower().replace(" ", "-")
				link = f'<a href="Perks#{anchor}">{perk.name}</a>'
				output.append(self.TEMPLATE_PERK_ROW.format(perk=link, tier=perk.tier + 1))
			output.append(self.TABLE_END)

		print("Perk Tree icons copied")

		gfx_dir = self.root / "gfx"
		for tree in trees:
			if not tree.icon:
				continue
			icon = gfx_dir / tree.icon
			if icon.exists():
				shutil.copy(icon, self.root / "wiki" / tree.icon)

		os.makedirs(self.root / self.output_path, exist_ok=True)
		with open((self.root / self.output_path / "Perk Trees.md").resolve(), "w", encoding="utf-8") as f:
			f.write("\n".join(output))
		print("Perk Trees.md generated")

	def _get_trees(self, file) -> list[PerkTreeDef]:
		return Antlr4Runner.run(
			self.get_content((self.root / f"mod_legends/config/{file}").resolve()), PerkTreeCrawler()
		)

	def _get_perks(self) -> list[PerkDef]:
		perks = Antlr4Runner.run(
			self.get_content((self.root / "mod_legends/!!config/perks_defs.nut").resolve()), PerkDefsCrawler()
		)
		perks = Antlr4Runner.run(
			self.get_content((self.root / "mod_legends/!!config/perk_strings.nut").resolve()), PerkStringsCrawler(perks)
		)
		perks = Antlr4Runner.run(
			self.get_content((self.root / "mod_legends/hooks/config/perk_strings.nut").resolve()), PerkStringsCrawler(perks)
		)
		# for perk in perks:
		# 	if not perk.description:
		# 		print(json.dumps(asdict(perk), indent=2))
		return perks

	def _anchor_slug(self, name: str) -> str:
		slug = name.lower().strip()
		slug = re.sub(r"[^\w\s-]", "", slug)
		slug = re.sub(r"[\s_]+", "-", slug)
		slug = re.sub(r"-+", "-", slug).strip("-")
		return slug
