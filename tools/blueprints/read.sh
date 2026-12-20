#!/usr/bin/env bash
# Prints the bytecode of one of the game's Blueprints as pseudo-code.
set -euo pipefail

usage() {
    cat <<'EOF2'
Usage: tools/blueprints/read.sh ASSET [FROM [COUNT]] [FUNCTION]...

ASSET is a Blueprint's file name without its extension, such as BP_Prayer_Statue.
With no FUNCTION, every function is printed. FROM and COUNT print COUNT lines of
each function starting at byte offset FROM, the number a "goto" names.

Environment:
  SG_GAME_DIR  Game folder (default: the Steam install).
  SG_RE_TOOLS  Folder holding retoc/ and game.usmap (default: ../serpents-gaze-mod/tools/re).
  SG_BP_CACHE  Where the decompiler is built and assets are converted (default: ~/.cache/sgmod/blueprints).

Needs nix-shell for the .NET SDK and libstdc++.
EOF2
}

[[ $# -ge 1 && "$1" != "-h" && "$1" != "--help" ]] || { usage; exit 2; }
asset="$1"
shift

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
re_tools="${SG_RE_TOOLS:-$repo/../serpents-gaze-mod/tools/re}"
cache="${SG_BP_CACHE:-$HOME/.cache/sgmod/blueprints}"
analyzer_commit=e8982e99d628c92a43f2109c0f604c0d4061c6dd
library_commit=8a9f3d70d46a010a23cf66eb26f3e9ba7aee2a24

[[ -x "$re_tools/retoc/retoc" && -f "$re_tools/game.usmap" ]] || {
    echo "error: no retoc and game.usmap under $re_tools; set SG_RE_TOOLS" >&2
    exit 2
}
paks="$game/NinjaGarden/Content/Paks"
[[ -d "$paks" ]] || { echo "error: no game paks at $paks; set SG_GAME_DIR" >&2; exit 2; }

analyzer="$cache/kismet-analyzer"
dll="$analyzer/bin/Release/net10.0/kismet-analyzer.dll"
if [[ ! -f "$dll" ]]; then
    mkdir -p "$cache"
    rm -rf "$analyzer"
    git clone -q --recursive https://github.com/trumank/kismet-analyzer.git "$analyzer"
    git -C "$analyzer" checkout -q "$analyzer_commit"
    git -C "$analyzer/UAssetAPI" fetch -q origin
    git -C "$analyzer/UAssetAPI" checkout -q "$library_commit"
    git -C "$analyzer" apply "$here/kismet-analyzer.patch"
    git -C "$analyzer/UAssetAPI" apply "$here/uassetapi.patch"
    nix-shell -p dotnet-sdk_10 --run "cd '$analyzer' && dotnet build -c Release" >"$cache/build.log" 2>&1 ||
        { echo "error: the decompiler did not build; see $cache/build.log" >&2; exit 1; }
fi

# retoc reads every container in one folder, so the game's are linked into one without the mods'.
links="$cache/paks"
mkdir -p "$links"
for file in global.utoc global.ucas NinjaGarden-Windows.utoc NinjaGarden-Windows.ucas NinjaGarden-Windows.pak; do
    ln -sf "$paks/$file" "$links/$file"
done

legacy="$cache/legacy"
mkdir -p "$legacy"
found="$(find "$legacy" -name "$asset.uasset" 2>/dev/null | head -1)"
if [[ -z "$found" ]]; then
    libstdcxx="$(nix-build '<nixpkgs>' -A stdenv.cc.cc.lib --no-out-link 2>/dev/null)/lib"
    (cd "$re_tools/retoc" && LD_LIBRARY_PATH="$libstdcxx" ./retoc to-legacy --no-shaders --version UE5_7 \
        -f "$asset" "$links" "$legacy" >"$cache/retoc.log" 2>&1) ||
        { echo "error: could not convert $asset; see $cache/retoc.log" >&2; exit 1; }
    found="$(find "$legacy" -name "$asset.uasset" | head -1)"
fi
[[ -n "$found" ]] || { echo "error: the game has no asset named $asset" >&2; exit 1; }

decoded="$cache/decoded"
mkdir -p "$decoded"
run() {
    KA_UE58=1 nix-shell -p dotnet-sdk_10 --run \
        "dotnet '$dll' --ue-version VER_UE5_8 -m '$re_tools/game.usmap' $1 '$found'" 2>/dev/null
}
if [[ ! -s "$decoded/$asset.json" || "$found" -nt "$decoded/$asset.json" ]]; then
    run to-json >"$decoded/$asset.json"
    # shellcheck disable=SC2162
    run read | grep '^OFFSETS ' >"$decoded/$asset.offsets"
fi

python3 "$here/print_bytecode.py" "$decoded/$asset.json" "$decoded/$asset.offsets" "$@"
