#!/usr/bin/env bash
# Builds a mod container holding an edited copy of one of the game's Blueprints.
set -euo pipefail

usage() {
    cat <<'EOF2'
Usage: tools/blueprints/write.sh ASSET EDITS.py OUT.utoc

ASSET is a Blueprint's file name without its extension. EDITS.py defines
edit(blueprint); see edit_bytecode.py. OUT.utoc is written with its .ucas and
.pak beside it; put the three in a mod's paks/ folder. Takes read.sh's
environment variables.
EOF2
}

[[ $# -eq 3 ]] || { usage; exit 2; }
asset="$1"
edits="$(realpath "$2")"
out="$(realpath -m "$3")"

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
re_tools="${SG_RE_TOOLS:-$repo/../serpents-gaze-mod/tools/re}"
cache="${SG_BP_CACHE:-$HOME/.cache/sgmod/blueprints}"

# read.sh builds the decompiler and decodes the asset into the cache.
"$here/read.sh" "$asset" 0 0 >/dev/null
original="$(find "$cache/legacy" -name "$asset.uasset" | head -1)"
dll="$cache/kismet-analyzer/bin/Release/net10.0/kismet-analyzer.dll"
work="$(mktemp -d "${TMPDIR:-/tmp}/sgmod-blueprint.XXXXXX")"
trap 'rm -rf "$work"' EXIT

python3 "$here/edit_bytecode.py" apply "$cache/decoded/$asset.json" "$cache/decoded/$asset.offsets" "$edits" \
    "$work/edited.json"

relative="${original#"$cache/legacy/"}"
edited="$work/legacy/$relative"
mkdir -p "$(dirname "$edited")"
analyzer() {
    KA_UE58=1 KA_RAW_FROM="$original" nix-shell -p dotnet-sdk_10 --run \
        "dotnet '$dll' --ue-version VER_UE5_8 -m '$re_tools/game.usmap' $1"
}
analyzer "from-json '$edited' < '$work/edited.json'" >"$work/write.log" 2>&1 ||
    { cat "$work/write.log" >&2; exit 1; }
analyzer "read '$edited'" 2>/dev/null | grep '^OFFSETS ' >"$work/edited.offsets"
python3 "$here/edit_bytecode.py" verify "$cache/decoded/$asset.offsets" "$work/edited.offsets"

mkdir -p "$(dirname "$out")"
libstdcxx="$(nix-build '<nixpkgs>' -A stdenv.cc.cc.lib --no-out-link 2>/dev/null)/lib"
(cd "$re_tools/retoc" && LD_LIBRARY_PATH="$libstdcxx" ./retoc to-zen --version UE5_7 "$work/legacy" "$out" \
    >"$work/retoc.log" 2>&1) || { cat "$work/retoc.log" >&2; exit 1; }
echo "wrote $out"

game_path="/Game/${relative#NinjaGarden/Content/}"
build="$(sed -n 's/.*game_build = "\([^"]*\)".*/\1/p' "$repo/compat/manifest.lua")"
files_hash="$(sha256sum "$cache/paks/NinjaGarden-Windows.utoc" | cut -d' ' -f1)"
cat <<EOF
manifest.json entry for "overrides":
  { "asset": "${game_path%.uasset}", "pak": "$(basename "$out" .utoc)", "game_build": "$build", "game_files_sha256": "$files_hash" }
EOF
