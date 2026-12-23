# Configuration commune à toutes les versions : le contenu vient de la branche de chaque version (construire.sh).
import json
import os
from pathlib import Path

_versions = json.loads(Path(__file__).with_name("versions.json").read_text(encoding="utf-8"))
_langues = json.loads(Path(__file__).with_name("langues.json").read_text(encoding="utf-8"))
# Français à la racine de la branche ; chaque traduction dans son dossier, construite à part.
_langue = os.environ.get("LMP_LANGUE", "fr")
_presentes = [code for code in _langues if code == "fr" or Path(__file__).with_name(code).is_dir()]

project = "Liturgical Music Planner"
author = "Contributeurs de LMP"
copyright = "Contributeurs de LMP, licence AGPL-3.0"
version = release = os.environ["LMP_VERSION"]
language = _langue
extensions = ["myst_parser"]
myst_heading_anchors = 3
myst_enable_extensions = ["deflist"]
exclude_patterns = ["_build", "README.md", "LICENSE", *(code for code in _langues if code != "fr")]
templates_path = ["_templates"]
html_theme = "sphinx_rtd_theme"
html_show_sourcelink = False
html_context = {
    "versions": _versions,
    "courante": next(v for v in _versions if v["version"] == version),
    "textes": _langues[_langue],
    "langue": _langue,
    "langues": {code: _langues[code]["nom"] for code in _presentes},
    # Chemin de la racine d'une langue à la racine du site.
    "racine": "../" if _langue == "fr" else "../../",
}
