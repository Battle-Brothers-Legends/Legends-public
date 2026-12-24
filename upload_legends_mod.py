import subprocess
import build_legends_mod

from pathlib import Path
from buildscript.lib import load_config
from buildscript.python.upload import NexusUploadTask, GithubUploadTask, ApiError
from buildscript.python.utils.version_extractor import VersionExtractor
from buildscript.upload.github_changelog import GithubChangelog
from buildscript.upload.nexus_changelog import NexusChangelog


def main():
	config = load_config(Path(__file__).parent / ".build_config.py")
	version_extractor = VersionExtractor(Path.cwd())

	base_version = version_extractor.get_base_version()
	current_version = version_extractor.extract_version()

	bb_dir = Path(config.BB_DIR)

	file = bb_dir / version_extractor.artifact_name_mod()
	assets_file = bb_dir / version_extractor.artifact_name_assets()

	build_legends_mod.main()

	if config.NEXUS_TOKEN is not None:
		nexus_task = NexusUploadTask(config.NEXUS_TOKEN, 60)
		changelog = NexusChangelog(version_extractor)
		try:
			nexus_task.run(assets_file, changelog.generate_assets())
			nexus_task.run(file, changelog.generate_patch())
		except ApiError as e:
			print(e.message)
	else:
		print("NEXUS_TOKEN not found in config, skipping upload")

	if config.GITHUB_TOKEN is not None:
		build_name = version_extractor.extract_build_name()
		github_task = GithubUploadTask(config.GITHUB_TOKEN, owner="Battle-Brothers-Legends", repo="Legends-public")
		try:
			github_task.run(
				files=[assets_file, file],
				description=GithubChangelog(version_extractor).generate_release(),
				branch=f"release/{base_version}",
				releaseName=f"{build_name} {current_version}",
				openBrowserWithRelease=config.GITHUB_OPEN_RELEASE
			)
		except ApiError as e:
			print(e.message)
	else:
		print("GITHUB_TOKEN not found in config, skipping upload")


if __name__ == "__main__":
	main()
