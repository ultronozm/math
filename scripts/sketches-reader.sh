#!/bin/bash
# Build the sketches reader (NOTE-reader/) for a note with sketches, when
# SKETCHES_PYTHON names the python of an environment with sketches_html
# installed (https://github.com/ultronozm/sketches).  Without it, do nothing.
# Run by tex-site after each successful conversion (config.json
# build.afterConvert).
set -eo pipefail
file=$1
if [ -n "$SKETCHES_PYTHON" ] && grep -q '\\begin{sketch' "$file"; then
    "$SKETCHES_PYTHON" -m sketches_html --engine pandoc --aux "${file%.tex}.aux" --output "${file%.tex}-reader" "$file"
fi
