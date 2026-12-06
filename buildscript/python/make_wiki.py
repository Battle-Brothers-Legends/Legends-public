from pathlib import Path

from wiki.background_generator import BackgroundGenerator
from wiki.perk_tree_generator import PerkTreeGenerator

if __name__ == "__main__":
	ROOT_DIR = Path(__file__).resolve().parent.parent.parent

	PerkTreeGenerator(ROOT_DIR, "wiki").process()
	BackgroundGenerator(ROOT_DIR, "wiki").process()
