#!/usr/bin/env bash
# One-time setup from your copy of Hex Empire (hex_empire.exe, the 2009 Flash projector).
#   scripts/setup.sh /path/to/hex_empire.exe [--with-node]
#
# - splits the projector into the Flash Player stub and the game SWF        -> game/
# - downloads JPEXS FFDec (Flash decompiler/compiler, GPL)                  -> tools/ffdec/
# - decompiles the game's ActionScript (needed by build.sh and the tests)   -> game/src/
# - with --with-node: downloads a Node.js LTS for the tests if none is found -> tools/node/
# This checkout tracks script exports. Review changes under game/src after setup.
# Requires: python3, java (11+), curl, unzip.
set -euo pipefail
EXE=${1:?usage: scripts/setup.sh /path/to/hex_empire.exe [--with-node]}
EXE=$(python3 -c 'from pathlib import Path; import sys; print(Path(sys.argv[1]).resolve())' "$EXE")
cd "$(dirname "$0")/.."
FFDEC_VERSION=26.3.0

for cmd in python3 java curl unzip; do
  command -v "$cmd" >/dev/null || { echo "missing: $cmd"; exit 1; }
done

mkdir -p game tools
stage=$(mktemp -d game/.setup.XXXXXXXX)
trap 'rm -rf -- "$stage"' EXIT
python3 scripts/projector.py split "$EXE" "$stage/projector_stub.exe" "$stage/original.swf"

if [ ! -f tools/ffdec/ffdec.jar ]; then
  echo "Downloading FFDec $FFDEC_VERSION..."
  curl -fsSL -o tools/ffdec.zip "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version$FFDEC_VERSION/ffdec_$FFDEC_VERSION.zip"
  mkdir -p tools/ffdec && unzip -q -o tools/ffdec.zip -d tools/ffdec && rm tools/ffdec.zip
fi

echo "Decompiling game scripts..."
java -Duser.home="$PWD/$stage" -jar tools/ffdec/ffdec.jar -export script "$stage/src" "$stage/original.swf" >/dev/null
frame="$stage/src/scripts/frame_11/DoAction.as"
if ! grep -q '_global.generateMap =' "$frame" || grep -q '_global.HWA_W =' "$frame"; then
  echo "Expected an unmodified Hex Empire projector with frame 11." >&2
  exit 1
fi
# Only refresh the exported files after validation, preserving unrelated files.
mkdir -p game/src
cp -R "$stage/src/." game/src/
mv "$stage/projector_stub.exe" "$stage/original.swf" game/

if [ "${2:-}" = "--with-node" ] && ! command -v node >/dev/null && [ ! -x tools/node/bin/node ]; then
  echo "Downloading Node.js LTS..."
  V=$(curl -fsS https://nodejs.org/dist/index.json | python3 -c "import json,sys;print([r['version'] for r in json.load(sys.stdin) if r['lts']][0])")
  curl -fsSL -o tools/node.tar.xz "https://nodejs.org/dist/$V/node-$V-linux-x64.tar.xz"
  tar xf tools/node.tar.xz -C tools && rm tools/node.tar.xz && mv "tools/node-$V-linux-x64" tools/node
fi

echo "Setup done. Next: scripts/build.sh"
