#!/usr/bin/env bash
# Runs tools/install.sh against a fake repo and game folder.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

passed=0
failed=0

check() {
    local description="$1"
    shift
    if "$@"; then
        passed=$((passed + 1))
    else
        failed=$((failed + 1))
        echo "FAIL: $description"
    fi
}

contains() { [[ "$(cat "$1")" == *"$2"* ]]; }
missing() { [[ ! -e "$1" ]]; }
no_leftovers() { [[ -z "$(find "$1" -name '*.sgmod-*' -print -quit)" ]]; }

# A copy of the repo with a test mod and a manifest naming the fake exe built below.
make_repo() {
    local fake_repo="$work/repo"
    rm -rf "$fake_repo"
    mkdir -p "$fake_repo/tools" "$fake_repo/mods/SGInstallTest/scripts"
    cp "$repo/tools/install.sh" "$fake_repo/tools/"
    cp -r "$repo/shared" "$repo/core" "$repo/compat" "$fake_repo/"
    echo 'local sg = require("sgmod")' >"$fake_repo/mods/SGInstallTest/scripts/main.lua"
    local exe_hash
    exe_hash="$(printf 'supported exe' | sha256sum | cut -d' ' -f1)"
    sed -i -E "s/(exe_sha256 = \")[0-9a-f]+/\1$exe_hash/" "$fake_repo/compat/manifest.lua"
    echo "$fake_repo"
}

# A game folder with UE4SS installed and Blueprint hooks off.
make_game() {
    local game="$work/game"
    rm -rf "$game"
    local ue4ss="$game/NinjaGarden/Binaries/Win64/ue4ss"
    mkdir -p "$ue4ss/Mods/shared/UEHelpers" "$ue4ss/UE4SS_Signatures"
    printf '%s' "${1:-supported exe}" >"$game/NinjaGarden/Binaries/Win64/NinjaGarden-Win64-Shipping.exe"
    echo dll >"$ue4ss/UE4SS.dll"
    cat >"$ue4ss/UE4SS-settings.ini" <<'EOF'
[Other]
HookProcessLocalScriptFunction = 7

[Hooks]
HookProcessInternal = 1
HookProcessLocalScriptFunction = 0
HookEngineTick = 1

[Debug]
ConsoleEnabled = 1
EOF
    cat >"$ue4ss/Mods/mods.txt" <<'EOF'
BPModLoaderMod : 0

; Built-in keybinds, do not move up!
Keybinds : 0
EOF
    echo "$game"
}

fake_repo="$(make_repo)"
install="$fake_repo/tools/install.sh"
out="$work/out.txt"

game="$(make_game)"
ue4ss="$game/NinjaGarden/Binaries/Win64/ue4ss"
settings="$ue4ss/UE4SS-settings.ini"
signature="$ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua"

before="$(find "$game" -type f -exec sha256sum {} + | sort)"
"$install" --game "$game" --dry-run SGInstallTest >"$out"
check "dry run changes nothing" [ "$before" == "$(find "$game" -type f -exec sha256sum {} + | sort)" ]
check "dry run lists the signature" contains "$out" "would: install Blueprint-hook signature"

"$install" --game "$game" SGInstallTest >"$out"
check "library installed" [ -f "$ue4ss/Mods/shared/sgmod/sgmod.lua" ]
check "loader installed and enabled" [ -f "$ue4ss/Mods/SGModLoader/scripts/main.lua" -a -f "$ue4ss/Mods/SGModLoader/enabled.txt" ]
check "other shared libraries kept" [ -d "$ue4ss/Mods/shared/UEHelpers" ]
check "mod installed" [ -f "$ue4ss/Mods/SGInstallTest/scripts/main.lua" ]
check "signature installed" cmp -s "$fake_repo/compat/UE4SS_Signatures/ProcessLocalScriptFunction.lua" "$signature"
check "setting enabled in [Hooks]" contains "$settings" $'HookProcessInternal = 1\nHookProcessLocalScriptFunction = 1'
check "same key in another section untouched" contains "$settings" "HookProcessLocalScriptFunction = 7"
check "other sections kept" contains "$settings" "ConsoleEnabled = 1"
check "mod added above Keybinds" [ "$(grep -n 'SGInstallTest : 1' "$ue4ss/Mods/mods.txt" | cut -d: -f1)" -lt "$(grep -n '^Keybinds' "$ue4ss/Mods/mods.txt" | cut -d: -f1)" ]
check "no staging files left" no_leftovers "$game"

"$install" --game "$game" SGInstallTest >"$out"
check "rerun reports up to date" contains "$out" "up to date: $ue4ss/Mods/SGInstallTest"
check "rerun does not duplicate the mods.txt line" [ "$(grep -c 'SGInstallTest' "$ue4ss/Mods/mods.txt")" -eq 1 ]

sed -i 's/^SGInstallTest : 1$/SGInstallTest : 0/' "$ue4ss/Mods/mods.txt"
"$install" --game "$game" SGInstallTest >"$out"
check "install switches a disabled mod back on" grep -qx 'SGInstallTest : 1' "$ue4ss/Mods/mods.txt"
check "switching on does not duplicate the line" [ "$(grep -c 'SGInstallTest' "$ue4ss/Mods/mods.txt")" -eq 1 ]
check "switching on is reported" contains "$out" "switch SGInstallTest on in mods.txt"

echo 'return { key = "F9" }' >"$ue4ss/Mods/SGInstallTest/config.lua"
echo 'return {}' >"$ue4ss/Mods/SGInstallTest/state.lua"
echo log >"$ue4ss/Mods/SGInstallTest/SGInstallTest.log"
touch "$ue4ss/Mods/SGInstallTest/scripts/stale.lua"
"$install" --game "$game" SGInstallTest >"$out"
check "config kept" contains "$ue4ss/Mods/SGInstallTest/config.lua" "F9"
check "state kept" [ -f "$ue4ss/Mods/SGInstallTest/state.lua" ]
check "log kept" [ -f "$ue4ss/Mods/SGInstallTest/SGInstallTest.log" ]
check "stale script removed" missing "$ue4ss/Mods/SGInstallTest/scripts/stale.lua"

echo "-- someone else's signature" >"$signature"
"$install" --game "$game" >"$out"
check "a different signature is backed up" contains "$(find "$ue4ss/sgmod-backups" -name ProcessLocalScriptFunction.lua | head -n1)" "someone else's signature"

# Key missing from [Hooks] is added there.
sed -i '/^HookProcessLocalScriptFunction = 1$/d' "$settings"
"$install" --game "$game" >"$out"
check "missing key added inside [Hooks]" contains "$settings" $'HookProcessLocalScriptFunction = 1\n\n[Debug]'

# An interrupted copy leaves the installed mod as it was.
echo "-- new version" >>"$fake_repo/mods/SGInstallTest/scripts/main.lua"
mkdir -p "$work/bin"
real_rsync="$(command -v rsync)"
cat >"$work/bin/rsync" <<EOF
#!/usr/bin/env bash
for argument in "\$@"; do [[ "\$argument" == --dry-run ]] && exec "$real_rsync" "\$@"; done
exit 1
EOF
chmod +x "$work/bin/rsync"
if PATH="$work/bin:$PATH" "$install" --game "$game" SGInstallTest >"$out" 2>&1; then
    check "interrupted install exits with an error" false
fi
check "interrupted install keeps the old mod" [ "$(grep -c 'new version' "$ue4ss/Mods/SGInstallTest/scripts/main.lua")" -eq 0 ]
check "interrupted install keeps config" contains "$ue4ss/Mods/SGInstallTest/config.lua" "F9"
check "interrupted install cleans staging" no_leftovers "$game"

# Unknown builds keep settings and signature, and say so.
game="$(make_game "updated exe")"
ue4ss="$game/NinjaGarden/Binaries/Win64/ue4ss"
cp "$fake_repo/compat/UE4SS_Signatures/ProcessLocalScriptFunction.lua" "$ue4ss/UE4SS_Signatures/"
sed -i 's/^HookProcessLocalScriptFunction = 0$/HookProcessLocalScriptFunction = 1/' "$ue4ss/UE4SS-settings.ini"
"$install" --game "$game" >"$out"
check "unknown build is reported" contains "$out" "unknown game build"
check "unknown build mentions the earlier signature" contains "$out" "a signature from an earlier build is installed"
check "unknown build leaves the setting" contains "$ue4ss/UE4SS-settings.ini" $'HookProcessInternal = 1\nHookProcessLocalScriptFunction = 1'

rm "$ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
"$install" --game "$game" >"$out"
check "unknown build without a signature warns about the crash" contains "$out" "which crashes this game"

check "missing mod is an error" bash -c "! '$install' --game '$game' NoSuchMod 2>/dev/null"
check "unsafe mod name is an error" bash -c "! '$install' --game '$game' '../SGInstallTest' 2>/dev/null"
check "regex characters in a mod name are an error" bash -c "! '$install' --game '$game' 'SG.*' 2>/dev/null"

check "install creates the gameplay tag folder" test -d "$game/NinjaGarden/Config/Tags"

game="$(make_game)"
game_paks="$game/NinjaGarden/Content/Paks"
mkdir -p "$game_paks"
echo "this build" >"$game_paks/NinjaGarden-Windows.utoc"
rm -rf "$fake_repo/core/paks"
mkdir -p "$fake_repo/core/paks"
touch "$fake_repo/core/paks/SGMod_P.utoc" "$fake_repo/core/paks/SGModScreen_P.utoc" "$fake_repo/core/paks/SGModScreen_P.ucas"
core_overrides() {
    printf '[{ "asset": "/Game/UI/W_Screen", "pak": "SGModScreen_P", "game_build": "1", "game_files_sha256": "%s" }]\n' "$1" \
        >"$fake_repo/shared/sgmod/overrides.json"
}
core_overrides "$(sha256sum "$game_paks/NinjaGarden-Windows.utoc" | cut -d' ' -f1)"
"$install" --game "$game" >"$out"
check "the library's paks are installed" [ -f "$game_paks/~mods/SGMod/SGMod_P.utoc" -a -f "$game_paks/~mods/SGMod/SGModScreen_P.ucas" ]
core_overrides "0000"
"$install" --game "$game" >"$out"
check "an edited copy made from other game files is left out" missing "$game_paks/~mods/SGMod/SGModScreen_P.utoc"
check "the left out copy is reported" contains "$out" "left out the edited copy of /Game/UI/W_Screen"
check "the library's other paks stay" [ -f "$game_paks/~mods/SGMod/SGMod_P.utoc" ]

"$install" --game "$game" SGInstallTest >/dev/null
printf '[/Script/GameplayTags.GameplayTagsList]\n' >"$game/NinjaGarden/Config/Tags/SGMod_SGInstallTest.ini"
printf '[/Script/GameplayTags.GameplayTagsList]\n' >"$game/NinjaGarden/Config/Tags/SGMod_Other.ini"
"$install" --game "$game" --dry-run --uninstall SGInstallTest >"$out"
check "uninstall dry run changes nothing" [ -d "$ue4ss/Mods/SGInstallTest" ]
check "uninstall dry run lists the tag file" contains "$out" "would: remove the gameplay tag file SGMod_SGInstallTest.ini"
"$install" --game "$game" --uninstall SGInstallTest >/dev/null
check "uninstall removes the mod folder" missing "$ue4ss/Mods/SGInstallTest"
check "uninstall removes the mods.txt line" bash -c "! grep -q SGInstallTest '$ue4ss/Mods/mods.txt'"
check "uninstall keeps the Keybinds line" grep -q '^Keybinds' "$ue4ss/Mods/mods.txt"
check "uninstall removes the mod's tag file" missing "$game/NinjaGarden/Config/Tags/SGMod_SGInstallTest.ini"
check "uninstall keeps other tag files" [ -f "$game/NinjaGarden/Config/Tags/SGMod_Other.ini" ]
check "uninstall keeps the library" [ -f "$ue4ss/Mods/shared/sgmod/sgmod.lua" ]
check "uninstall keeps the loader" [ -f "$ue4ss/Mods/SGModLoader/scripts/main.lua" ]
check "uninstall of a mod not in the repo works" "$install" --game "$game" --uninstall NotInRepo

# The unattended updater can prepare a fresh capture without launching Steam.
game="$(make_game)"
ue4ss="$game/NinjaGarden/Binaries/Win64/ue4ss"
mkdir -p "$ue4ss/Mods/SGGameUpdate/scripts"
echo "-- user version" >"$ue4ss/Mods/SGGameUpdate/scripts/main.lua"
sed -i '/^BPModLoaderMod/a SomeOtherMod : 1' "$ue4ss/Mods/mods.txt"
cp "$ue4ss/Mods/mods.txt" "$work/mods-before.txt"
"$repo/tools/game_update.sh" --game "$game" --no-launch >"$out"
check "game-update restores its prior mod folder" contains "$ue4ss/Mods/SGGameUpdate/scripts/main.lua" "user version"
check "game-update restores mods.txt" cmp -s "$work/mods-before.txt" "$ue4ss/Mods/mods.txt"
check "game-update no-launch reports preparation" contains "$out" "prepared capture"

# A leftover enabled update mod is restored disabled.
game="$(make_game)"
ue4ss="$game/NinjaGarden/Binaries/Win64/ue4ss"
mkdir -p "$ue4ss/Mods/SGGameUpdate/scripts"
echo "-- leftover" >"$ue4ss/Mods/SGGameUpdate/scripts/main.lua"
sed -i '/^BPModLoaderMod/a SGGameUpdate : 1' "$ue4ss/Mods/mods.txt"
"$repo/tools/game_update.sh" --game "$game" --no-launch >"$out"
check "game-update leaves its mod disabled" grep -qx "SGGameUpdate : 0" "$ue4ss/Mods/mods.txt"

# Any mod can run unattended; an unknown one is an error.
game="$(make_game)"
ue4ss="$game/NinjaGarden/Binaries/Win64/ue4ss"
cp "$ue4ss/Mods/mods.txt" "$work/mods-before.txt"
"$repo/tools/run_unattended.sh" --game "$game" --no-launch SGTypes >"$out"
check "unattended run prepares a probe" contains "$out" "SGTypes/capture"
check "unattended run restores mods.txt" cmp -s "$work/mods-before.txt" "$ue4ss/Mods/mods.txt"
check "unattended run removes a mod it installed" test ! -e "$ue4ss/Mods/SGTypes"
tags="$game/NinjaGarden/Config/Tags"
"$repo/tools/install.sh" --game "$game" SGCheckRegistrationItem >/dev/null
echo 'GameplayTagList=(Tag="Item.Seed.Kept")' >"$tags/SGMod_SGCheckRegistrationItem.ini"
cp "$ue4ss/Mods/mods.txt" "$work/mods-before.txt"
"$repo/tools/run_unattended.sh" --game "$game" --no-launch --with SGCheckRegistrationItem --with SGGameUpdate SGTypes >"$out"
check "a --with run restores mods.txt" cmp -s "$work/mods-before.txt" "$ue4ss/Mods/mods.txt"
check "a --with run keeps a --with mod that was installed" test -f "$ue4ss/Mods/SGCheckRegistrationItem/scripts/main.lua"
check "a --with run restores that mod's tag file" contains "$tags/SGMod_SGCheckRegistrationItem.ini" "Item.Seed.Kept"
check "a --with run removes a --with mod it installed" test ! -e "$ue4ss/Mods/SGGameUpdate"
check "a --with mod must exist" bash -c "! '$repo/tools/run_unattended.sh' --game '$game' --no-launch --with NoSuchMod SGTypes 2>/dev/null"
"$repo/tools/gen_game_types.sh" --game "$game" --no-launch >"$out"
check "types run prepares SGTypes" contains "$out" "SGTypes/capture"
check "types run removes SGTypes" test ! -e "$ue4ss/Mods/SGTypes"
check "unattended run needs a known mod" bash -c "! '$repo/tools/run_unattended.sh' --game '$game' --no-launch NoSuchMod 2>/dev/null"

echo "$passed passed, $failed failed"
[[ $failed -eq 0 ]]
