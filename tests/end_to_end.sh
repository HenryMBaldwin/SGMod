#!/usr/bin/env bash
# Installs SGMod and two mods, one with a pak, into a mock game with the sgmod tool, then runs the installed loader under Lua.
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
lua="${LUA:-lua}"
sgmod="${SGMOD:-$repo/target/release/sgmod}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

fail() {
    echo "end to end failed: $*" >&2
    exit 1
}

export SG_GAME_DIR="$work/game"
win64="$SG_GAME_DIR/NinjaGarden/Binaries/Win64"
mkdir -p "$win64/ue4ss/Mods" "$work/projects"

python3 "$repo/tools/package.py" --out "$work/dist" >/dev/null
game_paks="$SG_GAME_DIR/NinjaGarden/Content/Paks"
mkdir -p "$game_paks"
echo "a mock game's files" >"$game_paks/NinjaGarden-Windows.utoc"
"$sgmod" setup "$work"/dist/SGMod-*.zip >"$work/setup.txt"
[[ -f "$win64/ue4ss/Mods/SGModLoader/scripts/main.lua" ]] || fail "setup did not install the loader"
[[ -f "$game_paks/~mods/SGMod/SGMod_P.utoc" ]] || fail "setup did not install SGMod's paks"
grep -q "left out the edited copy of /Game/UI/Unlocks/W_UnlockView" "$work/setup.txt" ||
    fail "setup did not report the edited copy made from other game files"
[[ ! -e "$game_paks/~mods/SGMod/SGModUnlockView_P.utoc" ]] || fail "setup installed an edited copy made from other game files"

cd "$work/projects"
"$sgmod" new Base >/dev/null
rm -r Base/scripts
cat >Base/content.json <<'JSON'
{ "items": [ { "id": "Steady", "from": "seed:TemporaryHeals", "name": "Steady Relief" } ] }
JSON
"$sgmod" new Addon >/dev/null
cat >Addon/content.json <<'JSON'
{ "items": [ { "id": "Swift", "from": "seed:TemporaryHeals", "name": "Swift Relief",
  "rarity": "legendary", "effect_from": "attribute:Swiftness" } ] }
JSON
python3 - Addon/manifest.json <<'PY'
import json, sys
path = sys.argv[1]
manifest = json.load(open(path))
manifest["dependencies"] = ["someone-Base-0.1.0"]
open(path, "w").write(json.dumps(manifest, indent=2) + "\n")
PY
mkdir -p Addon/paks
printf 'pak' >Addon/paks/Addon_P.pak
(cd Base && "$sgmod" package >/dev/null)
(cd Addon && "$sgmod" package >/dev/null)

output="$("$sgmod" install Addon/dist/Addon-0.1.0.zip)"
grep -q "needs someone-Base-0.1.0, which is not installed" <<<"$output" || fail "no missing-dependency warning: $output"
"$sgmod" install Base/dist/Base-0.1.0.zip >/dev/null
paks="$SG_GAME_DIR/NinjaGarden/Content/Paks/~mods"
[[ "$(cat "$paks/Addon/Addon_P.pak")" == pak ]] || fail "install did not put the mod's pak in ~mods"
tags="$SG_GAME_DIR/NinjaGarden/Config/Tags"
before="$(cat "$tags"/*.ini | sha256sum)"

(cd "$win64" && "$lua" "$repo/tests/end_to_end.lua" "$repo/tests")
[[ "$(cat "$tags"/*.ini | sha256sum)" == "$before" ]] || fail "the runtime changed the tag files sgmod install wrote"

listed="$("$sgmod" list)"
grep -qx "Addon 0.1.0" <<<"$listed" && grep -qx "Base 0.1.0" <<<"$listed" || fail "list is missing a mod: $listed"
"$sgmod" remove Addon >/dev/null
[[ ! -e "$win64/ue4ss/Mods/Addon" && ! -e "$tags/SGMod_Addon.ini" && ! -e "$paks/Addon" ]] ||
    fail "remove left the folder, tag file or paks"
[[ -e "$tags/SGMod_Base.ini" ]] || fail "remove took another mod's tag file"
echo "end to end: passed"
