import os
import uuid
from pathlib import Path
from python.upload.github_changelog import GithubChangelog
from python.utils.version_extractor import VersionExtractor

if __name__ == "__main__":
	version_extractor = VersionExtractor(Path(__file__).parent.parent)
	output_path = os.environ.get("GITHUB_OUTPUT")
	changelog = GithubChangelog(version_extractor).generate_patch()
	if output_path:
		delimiter = f"EOF_{uuid.uuid4().hex}"
		with open(output_path, "a", encoding="utf-8") as f:
			f.write(f"changelog<<{delimiter}\n{changelog}\n{delimiter}\n")
