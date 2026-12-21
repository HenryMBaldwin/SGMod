#!/usr/bin/env bash
# Builds core/paks: SGMod's string tables and its edited copies of game Blueprints.
set -euo pipefail

usage() {
    cat <<'EOF2'
Usage: tools/build_core_paks.sh

Cooks the string tables from core/make_tables.py, applies each edit in
core/edits/ to its game Blueprint, and writes the containers to core/paks/ and
the edited copies' entries to shared/sgmod/overrides.json. Run it again after a
game update.

Needs Unreal Engine 5.8 (UE_ROOT, default ~/UnrealEngine-5.8.1), a built
sgmod tool (SGMOD_BIN, default target/release/sgmod) and what
tools/blueprints/read.sh needs.
EOF2
}

[[ $# -eq 0 ]] || { usage; exit 2; }

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
sgmod="${SGMOD_BIN:-$repo/target/release/sgmod}"
engine="${UE_ROOT:-$HOME/UnrealEngine-5.8.1}"
editor="$engine/Engine/Binaries/Linux/UnrealEditor-Cmd"
[[ -x "$sgmod" ]] || { echo "error: no sgmod tool at $sgmod; run cargo build -p sgmod --release" >&2; exit 2; }
[[ -x "$editor" ]] || { echo "error: no Unreal editor at $editor; set UE_ROOT" >&2; exit 2; }

work="$(mktemp -d "${TMPDIR:-/tmp}/sgmod-core-paks.XXXXXX")"
trap 'rm -rf "$work"' EXIT
project="$work/SGMod"
mkdir -p "$project"
cat >"$project/manifest.json" <<'EOF2'
{ "name": "SGMod", "version_number": "0.0.0", "website_url": "", "description": "SGMod's own assets.", "dependencies": [] }
EOF2

cd "$project"
"$sgmod" unreal >/dev/null
# The first run builds the project's editor modules, which the script below needs; it has nothing to cook yet.
UE_ROOT="$engine" "$sgmod" pak >"$work/build.log" 2>&1 || true
"$editor" "$project/unreal/NinjaGarden.uproject" -run=pythonscript \
    -script="$repo/core/make_tables.py" -unattended -nosplash -nullrhi >"$work/table.log" 2>&1 ||
    { tail -30 "$work/table.log" >&2; exit 1; }
UE_ROOT="$engine" "$sgmod" pak >"$work/pak.log" 2>&1 || { tail -30 "$work/pak.log" >&2; exit 1; }

out="$repo/core/paks"
rm -rf "$out"
mkdir -p "$out"
cp "$project"/paks/SGMod_P.* "$out/"
: >"$work/entries.txt"
edited_copy() {
    "$repo/tools/blueprints/write.sh" "$1" "$repo/core/edits/$2.py" "$out/$3.utoc" >"$work/write.log" ||
        { cat "$work/write.log" >&2; exit 1; }
    grep -E '^\s*\{ "asset"' "$work/write.log" >>"$work/entries.txt"
}
edited_copy W_UnlockView unlock_view SGModUnlockView_P
edited_copy BP_Prayer_Statue prayer_statue SGModPrayerStatue_P
edited_copy BP_SeedChoice_Base seed_chest SGModSeedChest_P
edited_copy W_ItemChoice item_choice SGModItemChoice_P
edited_copy W_BlessingChoice blessing_choice SGModBlessingChoice_P
edited_copy W_BlessingChoice_Item blessing_card SGModBlessingCard_P
python3 -c 'import json, sys
entries = [json.loads(line) for line in open(sys.argv[1])]
json.dump(entries, open(sys.argv[2], "w"), indent=4)
open(sys.argv[2], "a").write("\n")' "$work/entries.txt" "$repo/shared/sgmod/overrides.json"
ls "$out"
