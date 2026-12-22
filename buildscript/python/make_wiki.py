import shutil
from pathlib import Path

from wiki.background_generator import BackgroundGenerator
from wiki.perk_tree_generator import PerkTreeGenerator

if __name__ == "__main__":
	ROOT_DIR = Path(__file__).resolve().parent.parent.parent
	print("Building wiki")
	PerkTreeGenerator(ROOT_DIR, "wiki").process()
	BackgroundGenerator(ROOT_DIR, "wiki").process()

	WIKI_REPO = ROOT_DIR.parent / "Legends-public.wiki"
	src_wiki = ROOT_DIR / "wiki"

	if WIKI_REPO.exists():
		shutil.copytree(src_wiki, WIKI_REPO, dirs_exist_ok=True)
		print("Moved to", WIKI_REPO.absolute())
