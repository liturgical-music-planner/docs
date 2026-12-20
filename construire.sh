#!/bin/sh
# Construit la documentation dans _build.
set -eu
cd "$(dirname "$0")"
docker run --rm -v "$PWD":/src -w /src -e HOME=/tmp python:3.13-slim sh -c \
    "pip install -q --root-user-action=ignore -r requirements.txt && sphinx-build -q -W --keep-going -d /tmp/doctrees . _build && chown -R $(id -u):$(id -g) _build"
