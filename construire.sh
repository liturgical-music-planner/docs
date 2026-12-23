#!/bin/sh
# Construit dans _build chaque version de versions.json : contenu de sa branche, outils d'ici.
# Seul ce qui est commité dans les branches de version est construit.
set -eu
cd "$(dirname "$0")"
versions=$(python3 -c 'import json; print(*(v["version"] for v in json.load(open("versions.json"))))')
recommandee=$(python3 -c 'import json; print(next(v["version"] for v in json.load(open("versions.json")) if v.get("recommandee")))')

langues=$(python3 -c 'import json; print(*(l for l in json.load(open("langues.json")) if l != "fr"))')

sources=$(mktemp -d)
trap 'rm -rf "$sources"' EXIT
for v in $versions; do
    # Branche locale, sinon celle du dépôt distant (clone neuf).
    ref=$(git rev-parse -q --verify "refs/heads/$v" || git rev-parse --verify "refs/remotes/origin/$v")
    mkdir "$sources/$v"
    git archive -o "$sources/$v.tar" "$ref"
    tar -xf "$sources/$v.tar" -C "$sources/$v"
    cp -r conf.py versions.json langues.json requirements.txt _templates "$sources/$v/"
done

rm -rf _build
mkdir _build
docker run --rm -v "$sources":/src:ro -v "$PWD/_build":/out -e HOME=/tmp -e PYTHONDONTWRITEBYTECODE=1 python:3.13-slim sh -c "
    set -e
    trap 'chown -R $(id -u):$(id -g) /out' EXIT
    pip install -q --root-user-action=ignore -r /src/$recommandee/requirements.txt
    for v in $(echo $versions); do
        LMP_VERSION=\$v sphinx-build -q -W --keep-going -d /tmp/doctrees/\$v /src/\$v /out/\$v
        for l in $(echo $langues); do
            [ -d /src/\$v/\$l ] || continue
            LMP_VERSION=\$v LMP_LANGUE=\$l sphinx-build -q -W --keep-going -c /src/\$v -d /tmp/doctrees/\$v-\$l /src/\$v/\$l /out/\$v/\$l
        done
    done
    cp -r /out/$recommandee /out/actuelle
"
printf '<!DOCTYPE html>\n<meta charset="utf-8">\n<meta http-equiv="refresh" content="0; url=%s/">\n<a href="%s/">Documentation %s</a>\n' \
    "$recommandee" "$recommandee" "$recommandee" > _build/index.html
