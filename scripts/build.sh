#!/usr/bin/env bash
# Builds game/hex_empire_hexhelper.exe: your copy of the game with Hex Helper added.
# Run scripts/setup.sh first. Your original exe is never modified.
#
# The game's main script (frame 11) defines all the rules and ends with stop();  the advisor
# (advisor/advisor.as) goes in right before that stop(), then FFDec recompiles that one script.
set -euo pipefail
cd "$(dirname "$0")/.."
test -f game/src/scripts/frame_11/DoAction.as || { echo "run scripts/setup.sh first"; exit 1; }

# Compile in isolation so a failed import cannot reuse an old SWF or overwrite
# the working build, and unrelated scripts under game/mods are left alone.
stage=$(mktemp -d game/.build.XXXXXXXX)
trap 'rm -rf -- "$stage"' EXIT
frame=scripts/frame_11/DoAction.as
mkdir -p "$stage/mods/scripts/frame_11"
python3 - "$stage/mods/$frame" <<'PY'
import sys
src = open("game/src/scripts/frame_11/DoAction.as", encoding="utf-8").read().rstrip()
if not src.endswith("stop();") or "_global.HWA_W =" in src:
    sys.exit("expected an unmodified frame_11 script ending with stop();")
adv = open("advisor/advisor.as", encoding="utf-8").read()
out = src[: -len("stop();")] + adv.rstrip() + "\nstop();\n"
open(sys.argv[1], "w", encoding="utf-8").write(out)
PY

echo "Compiling..."
java -Duser.home="$PWD/$stage" -jar tools/ffdec/ffdec.jar -importScript game/original.swf "$stage/hexhelper.swf" "$stage/mods" >/dev/null
java -Duser.home="$PWD/$stage" -jar tools/ffdec/ffdec.jar -export script "$stage/check" "$stage/hexhelper.swf" >/dev/null
grep -q '_global.hwaTick =' "$stage/check/$frame" || { echo "advisor missing after compile" >&2; exit 1; }
python3 scripts/projector.py join game/projector_stub.exe "$stage/hexhelper.swf" "$stage/hex_empire_hexhelper.exe"
mkdir -p game/mods/scripts/frame_11
mv "$stage/mods/$frame" "game/mods/$frame"
mv "$stage/hexhelper.swf" "$stage/hex_empire_hexhelper.exe" game/
echo "Done. Run it with: wine game/hex_empire_hexhelper.exe   (or double-click on Windows)"
