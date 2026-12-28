import re
from pathlib import Path
from .build_error import BuildError

class VersionExtractor:
	"""Class for extracting version information from Legends files"""

	def __init__(self, current_dir=None):
		self.current_dir = Path(current_dir) if current_dir else Path.cwd()
		self.register_file = self.current_dir / "scripts" / "!mods_preload" / "register_legends.nut"
		if not self.register_file.exists():
			raise BuildError("Could not find register_legends.nut to extract version")


	def extract_build_name(self):
		"""Extract build name from register_legends.nut"""
		with open(self.register_file, 'r') as f:
			content = f.read()
			match = re.search(r'BuildName\s*=\s*\"([^\"]+)\"', content)
			if match:
				return match.group(1)
		raise BuildError("Could not extract build name from register_legends.nut")

	def extract_version(self):
		"""Extract current version from register_legends.nut"""
		with open(self.register_file, 'r') as f:
			content = f.read()
			match = re.search(r'Version\s*=\s*"([0-9]+\.[0-9]+\.[0-9]+(?:-[^"]+)?)"', content)
			if match:
				return match.group(1)
		raise BuildError("Could not extract version from register_legends.nut")

	def get_legends_assets_version(self):
		"""Extract legends assets version from register_legends.nut"""
		with open(self.register_file, 'r') as f:
			content = f.read()
			match = re.search(r'mod_legends_assets\(>=([0-9]+\.[0-9]+\.[0-9]+(?:-[^)]+)?)\)', content)
			if match:
				return match.group(1)
		raise BuildError("Could not extract assets version from register_legends.nut")

	def get_base_version(self):
		"""Returns base version with .0 relative to current"""
		parts = self.get_legends_assets_version().split('.')
		return f"{parts[0]}.{parts[1]}.0"

	def artifact_name_mod(self):
		"""Generate mod artifact name"""
		version = self.extract_version()
		return f"mod_legends-{version}.zip"

	def artifact_name_assets(self):
		"""Generate assets artifact name"""
		assets_version = self.get_legends_assets_version()
		return f"mod_legends-assets-{assets_version}.zip"

	def build_assets_script(self):
		"""Build asset mod script dynamically"""
		assets_version = self.get_legends_assets_version()
		script_content = f"""::LegendsAssets <- {{
	ID = "mod_legends_assets",
	Version = "{assets_version}",
	Name = "Legends assets"
}};
::mods_registerMod(::LegendsAssets.ID, ::LegendsAssets.Version, ::LegendsAssets.Name);"""
		return script_content
