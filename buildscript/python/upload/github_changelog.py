import sys
import subprocess
from pathlib import Path

from ..utils.version_extractor import VersionExtractor

class GithubChangelog:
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
		current_version = self.version_extractor.extract_version()
		parts = current_version.split(".")
		previous_version = f"{'.'.join(parts[:-1])}.{int(parts[-1]) - 1}"

		return f"""
# {current_version} - {self.version_extractor.extract_build_name()}

`SAVE COMPATIBLE WITH {self.version_extractor.get_base_version()}+`
`DO NOT UNZIP YOUR MOD FILES`
`REMOVE ALL YOUR PREVIOUS OFFICIAL LEGENDS PATCHES AND VERSIONS`

Replace the `mod_legends-{previous_version}.zip` with `{self.version_extractor.artifact_name_mod()}`
You need `{self.version_extractor.artifact_name_assets()}` to play. If you don't have it - download it from [here](https://github.com/Battle-Brothers-Legends/Legends-public/releases/tag/{self.version_extractor.get_legends_assets_version()}).

## Fixes
{self.commits(previous_version)}
		""".strip()

	def generate_release(self):
		current_version = self.version_extractor.extract_version()
		parts = current_version.split(".")
		previous_version = f"{'.'.join(parts[:-1])}.{int(parts[-1]) - 1}"

		return f"""
# {current_version} - {self.version_extractor.extract_build_name()}

`SAVE COMPATIBLE WITH {self.version_extractor.get_base_version()}+`
`DO NOT UNZIP YOUR MOD FILES`
`REMOVE ALL YOUR PREVIOUS OFFICIAL LEGENDS PATCHES AND VERSIONS`

Replace the `mod_legends-{previous_version}.zip` with `{self.version_extractor.artifact_name_mod()}`
You need `{self.version_extractor.artifact_name_assets()}` to play. Download both zips.

## Fixes
{self.commits(previous_version)}
		""".strip()
