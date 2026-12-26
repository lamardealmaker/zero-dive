#!/bin/bash
set -euo pipefail

[ "$(uname -s)" = Darwin ] || { echo 'This installer requires macOS.' >&2; exit 1; }
[ "$(id -u)" != 0 ] || { echo 'Run without sudo.' >&2; exit 1; }

repository=${ZERODIVE_REPOSITORY:-lamardealmaker/zero-dive}
ref=${ZERODIVE_REF:-main}
folder=${ZERODIVE_DIR:-$HOME/ZeroDive}
archive=$(mktemp -t zerodive-archive)
trap 'rm -f "$archive"' EXIT

printf 'Downloading %s (%s)\n' "$repository" "$ref"
curl --fail --location --show-error --proto '=https' --tlsv1.2 \
  "https://codeload.github.com/$repository/tar.gz/$ref" -o "$archive"
mkdir -p "$folder"
tar -xzf "$archive" -C "$folder" --strip-components 1
[ -f "$folder/mac/install.sh" ] || { echo 'Archive is missing mac/install.sh.' >&2; exit 1; }

# Running the existing installer from disk makes it use this downloaded fork.
bash "$folder/mac/install.sh"
