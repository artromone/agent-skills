"""Check the published catalog and its local links. Run from any directory."""

import json
import re
from pathlib import Path
from urllib.parse import unquote

root = Path(__file__).resolve().parents[1]
readme = (root / "README.md").read_text()
skills = sorted((root / "skills").glob("*/SKILL.md"))


def require(condition, message):
    if not condition:
        raise SystemExit(message)


for path in skills:
    name = path.parent.name
    body = path.read_text()
    header = re.match(r"^---\n(.*?)\n---\n", body, re.S)
    require(header and f"name: {name}" in header[1].splitlines(), f"Invalid skill name in {path}")
    require(re.search(r"^description: \S", header[1], re.M), f"Missing description in {path}")
    require(f"({path.relative_to(root)})" in readme, f"Missing catalog entry for {name}")

config = json.loads(readme.split("```json\n", 1)[1].split("\n```", 1)[0])
allowed = {rule["resource"] for rule in config["permissions"] if rule["effect"] == "allow"}
require(skills and allowed == {path.parent.name for path in skills}, "Check the README allowlist")
docs = [root / "README.md", *skills, *root.glob("instructions/*.md"), *root.glob("maintenance/*.md")]
for doc in docs:
    for target in re.findall(r"\]\(([^\s)]+)\)", doc.read_text()):
        path = unquote(target.split("#", 1)[0])
        if path and "://" not in path:
            require((doc.parent / path).is_file(), f"Broken link in {doc.name}: {target}")

print(f"Checked {len(skills)} skills, their configuration example and local documentation links.")
