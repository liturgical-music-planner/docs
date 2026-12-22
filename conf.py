# Configuration commune à toutes les versions : le contenu vient de la branche de chaque version (construire.sh).
import json
import os
from pathlib import Path

_versions = json.loads(Path(__file__).with_name("versions.json").read_text(encoding="utf-8"))

project = "Liturgical Music Planner"
author = "Contributeurs de LMP"
copyright = "Contributeurs de LMP, licence AGPL-3.0"
version = release = os.environ["LMP_VERSION"]
language = "fr"
extensions = ["myst_parser"]
myst_heading_anchors = 3
myst_enable_extensions = ["deflist"]
exclude_patterns = ["_build", "README.md", "LICENSE"]
templates_path = ["_templates"]
html_theme = "sphinx_rtd_theme"
html_show_sourcelink = False
html_context = {
    "versions": _versions,
    "courante": next(v for v in _versions if v["version"] == version),
}
