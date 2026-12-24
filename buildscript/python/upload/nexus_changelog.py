import sys
import subprocess
from pathlib import Path

from ..utils.version_extractor import VersionExtractor

class NexusChangelog:
	def __init__(self, ve: VersionExtractor):
		self.version_extractor = ve

	@classmethod
	def commits(cls, tag: str) -> str:
		if tag.endswith(".-1"):
			return "\n"
		messages = subprocess.check_output(["git", "log", f"{tag}..HEAD", "--no-merges", "--format=%s", "--reverse"], encoding="utf-8").strip()
		lines = [m.split("     ")[0] for m in messages.split("\n")]
		return "\n".join([f"- {m}" for m in lines])

	def generate_patch(self):
		return f"""
REQUIRES VERSION 1.5.2.2+ OF VANILLA GAME

SAVE COMPATIBLE WITH {self.version_extractor.get_base_version()}+

DO NOT UNZIP YOUR MOD FILES

You need {self.version_extractor.artifact_name_assets()} to play!

To install: drop into 'data' Battle Brothers folder
		""".strip()

	def generate_assets(self):
		return f"""
This is an asset library required to play the Legends mod.

It can be installed by just dropped it into data. DO NOT UNZIP.
		""".strip()
