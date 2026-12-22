#!/usr/bin/env bash
# Installs SGMod and the chosen mods into a Serpent's Gaze install that already has UE4SS.
set -euo pipefail

usage() {
    cat <<'EOF'
Usage: tools/install.sh [--dry-run] [--game DIR] [--uninstall] [MOD...]

Installs the SGMod library to ue4ss/Mods/shared/sgmod, its loader to
ue4ss/Mods/SGModLoader, its paks to Content/Paks/~mods/SGMod, and each named mod from
mods/ to ue4ss/Mods/<MOD>, adding it to mods.txt. On a supported game build it
also installs the Blueprint-hook signature and enables
HookProcessLocalScriptFunction.

  --dry-run    Show every change without making it.
  --game DIR   The game folder (default: $SG_GAME_DIR, then the Steam default).
  --uninstall  Remove each named mod: its folder (config and state included),
               its mods.txt line and its gameplay tag file. The library and loader stay.
EOF
}

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
steam_game="$HOME/.steam/steam/steamapps/common/Serpent's Gaze"
game="${SG_GAME_DIR:-$steam_game}"
dry_run=0
uninstall=0
mods=()

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dry-run) dry_run=1 ;;
        --uninstall) uninstall=1 ;;
        --game)
            game="$2"
            shift
            ;;
        -h | --help)
            usage
            exit 0
            ;;
        -*)
            echo "unknown option: $1" >&2
            usage >&2
            exit 2
            ;;
        *) mods+=("$1") ;;
    esac
    shift
done

say() { echo "$@"; }
change() {
    if [[ $dry_run -eq 1 ]]; then
        echo "would: $*"
    else
        echo "$*"
    fi
}
fail() {
    echo "error: $*" >&2
    exit 1
}

win64="$game/NinjaGarden/Binaries/Win64"
[[ -d "$win64" ]] || win64="$game"
ue4ss="$win64/ue4ss"
exe="$win64/NinjaGarden-Win64-Shipping.exe"
settings="$ue4ss/UE4SS-settings.ini"
mods_txt="$ue4ss/Mods/mods.txt"
tags_directory="$win64/../../Config/Tags"
manifest="$repo/compat/manifest.lua"

[[ -f "$exe" ]] || fail "game not found at $game (pass --game DIR or set SG_GAME_DIR)"
[[ -f "$ue4ss/UE4SS.dll" && -f "$settings" && -f "$mods_txt" ]] || fail "UE4SS is not installed in $win64"

for mod in "${mods[@]}"; do
    [[ "$mod" =~ ^[A-Za-z0-9_-]+$ ]] || fail "mod names may contain only letters, digits, _ and -: $mod"
    [[ $uninstall -eq 1 || -f "$repo/mods/$mod/scripts/main.lua" ]] || fail "no mod named $mod in mods/"
done

manifest_value() {
    sed -nE "s/^[[:space:]]*$1[[:space:]]*=[[:space:]]*\"([^\"]*)\".*/\1/p" "$manifest"
}

# The value of a key in the [Hooks] section of UE4SS-settings.ini, or nothing.
setting_value() {
    awk -v key="$1" '
        /^[[:space:]]*\[/ { in_hooks = ($0 ~ /^[[:space:]]*\[Hooks\][[:space:]]*$/); next }
        in_hooks && $0 ~ "^[[:space:]]*" key "[[:space:]]*=" {
            value = $0; sub(/^[^=]*=[[:space:]]*/, "", value); sub(/[^0-9].*$/, "", value); print value; exit
        }' "$settings"
}

staged=()
cleanup() {
    local path
    for path in "${staged[@]}"; do
        if [[ -e "$path.sgmod-old" && ! -e "$path" ]]; then
            mv "$path.sgmod-old" "$path"
        fi
        rm -rf "$path.sgmod-staging" "$path.sgmod-old" "$path.sgmod-tmp"
    done
}
trap cleanup EXIT

# Replaces a file with the output of a command run on it, through a temporary file and a rename.
rewrite_file() {
    local file="$1"
    shift
    staged+=("$file")
    "$@" "$file" >"$file.sgmod-tmp"
    mv "$file.sgmod-tmp" "$file"
}

# Copies a folder through a staging copy that is swapped in at the end, keeping the player's config, state and logs.
sync_folder() {
    local source="$1" target="$2"
    local excludes=(--exclude config.lua --exclude state.lua --exclude capture --exclude '*.log' --exclude .keep)
    local itemized
    itemized="$(rsync -a --delete --itemize-changes --dry-run "${excludes[@]}" "$source/" "$target/")"
    if [[ -z "$itemized" ]]; then
        say "up to date: $target"
        return
    fi
    change "sync $source -> $target ($(wc -l <<<"$itemized") changes)"
    [[ $dry_run -eq 1 ]] && return
    staged+=("$target")
    rm -rf "$target.sgmod-staging" "$target.sgmod-old"
    if [[ -d "$target" ]]; then
        cp -a "$target" "$target.sgmod-staging"
    else
        mkdir -p "$target.sgmod-staging"
    fi
    rsync -a --delete "${excludes[@]}" "$source/" "$target.sgmod-staging/"
    if [[ -d "$target" ]]; then
        mv "$target" "$target.sgmod-old"
    fi
    mv "$target.sgmod-staging" "$target"
    rm -rf "$target.sgmod-old"
}

# Prints the settings file with key set inside [Hooks]: replaced in place, or added after the section's last line.
hooks_setting_rewriter() {
    awk -v key="$1" -v value="$2" '
        function flush_blanks() { printf "%s", blanks; blanks = "" }
        /^[[:space:]]*\[/ {
            if (in_hooks && !done) { print key " = " value; done = 1 }
            flush_blanks()
            in_hooks = ($0 ~ /^[[:space:]]*\[Hooks\][[:space:]]*$/)
            seen_hooks = seen_hooks || in_hooks
            print; next
        }
        in_hooks && /^[[:space:]]*$/ { blanks = blanks $0 "\n"; next }
        in_hooks && $0 ~ "^[[:space:]]*" key "[[:space:]]*=" {
            flush_blanks()
            if (!done) { print key " = " value; done = 1 }
            next
        }
        { flush_blanks(); print }
        END {
            if (!seen_hooks) { print "[Hooks]" }
            if (!done) { print key " = " value }
            flush_blanks()
        }' "$3"
}

set_setting() {
    local name="$1" value="$2"
    local current
    current="$(setting_value "$name")"
    if [[ "$current" == "$value" ]]; then
        say "already set: $name = $value"
        return
    fi
    change "set $name = $value in UE4SS-settings.ini (was ${current:-unset})"
    [[ $dry_run -eq 1 ]] && return
    rewrite_file "$settings" hooks_setting_rewriter "$name" "$value"
}

mods_txt_adder() {
    awk -v line="$1 : 1" '
        !done && /^; Built-in keybinds/ { print line; print ""; done = 1 }
        { print }
        END { if (!done) print line }' "$2"
}

mods_txt_enabler() {
    sed -E "s/^([[:space:]]*$1[[:space:]]*:[[:space:]]*)0([[:space:]]*)\$/\\11\\2/" "$2"
}

# Adds "Name : 1" above the built-in Keybinds entry, which must stay last, or switches an existing entry on.
add_to_mods_txt() {
    local mod="$1"
    if grep -qE "^[[:space:]]*$mod[[:space:]]*:[[:space:]]*1[[:space:]]*$" "$mods_txt"; then
        say "already on in mods.txt: $mod"
        return
    fi
    if grep -qE "^[[:space:]]*$mod[[:space:]]*:" "$mods_txt"; then
        change "switch $mod on in mods.txt"
        [[ $dry_run -eq 1 ]] && return
        rewrite_file "$mods_txt" mods_txt_enabler "$mod"
        return
    fi
    change "add '$mod : 1' to mods.txt"
    [[ $dry_run -eq 1 ]] && return
    rewrite_file "$mods_txt" mods_txt_adder "$mod"
}

mods_txt_remover() {
    awk -v mod="$1" '$0 !~ "^[[:space:]]*" mod "[[:space:]]*:"' "$2"
}

uninstall_mod() {
    local mod="$1"
    if grep -qE "^[[:space:]]*$mod[[:space:]]*:" "$mods_txt"; then
        change "remove $mod from mods.txt"
        [[ $dry_run -eq 1 ]] || rewrite_file "$mods_txt" mods_txt_remover "$mod"
    fi
    if [[ -d "$ue4ss/Mods/$mod" ]]; then
        change "remove $ue4ss/Mods/$mod"
        [[ $dry_run -eq 1 ]] || rm -rf "$ue4ss/Mods/$mod"
    fi
    if [[ -f "$tags_directory/SGMod_$mod.ini" ]]; then
        change "remove the gameplay tag file SGMod_$mod.ini"
        [[ $dry_run -eq 1 ]] || rm -f "$tags_directory/SGMod_$mod.ini"
    fi
}

# Installs the bundled signature, keeping a copy of a different file that was already there.
install_signature() {
    local source="$repo/compat/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
    local target="$ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua"
    if cmp -s "$source" "$target"; then
        say "up to date: $target"
        return
    fi
    if [[ -f "$target" ]]; then
        local backup
        backup="$ue4ss/sgmod-backups/$(date +%Y%m%d-%H%M%S)/ProcessLocalScriptFunction.lua"
        change "back up the existing signature to $backup"
        if [[ $dry_run -eq 0 ]]; then
            mkdir -p "$(dirname "$backup")"
            cp "$target" "$backup"
        fi
    fi
    change "install Blueprint-hook signature to $target"
    [[ $dry_run -eq 1 ]] && return
    mkdir -p "$(dirname "$target")"
    staged+=("$target")
    cp "$source" "$target.sgmod-tmp"
    mv "$target.sgmod-tmp" "$target"
}

# Installs SGMod's own paks, leaving out an edited copy made from other game files than this game has.
install_core_paks() {
    local source="$repo/core/paks" paks="$game/NinjaGarden/Content/Paks"
    local list="$repo/shared/sgmod/overrides.json" container="$paks/NinjaGarden-Windows.utoc"
    [[ -d "$source" && -f "$list" && -f "$container" ]] || return 0
    local current picked pak asset made_from
    current="$(sha256sum "$container" | cut -d' ' -f1)"
    picked="$(mktemp -d "${TMPDIR:-/tmp}/sgmod-core-paks.XXXXXX")"
    cp "$source"/* "$picked/"
    while read -r pak asset made_from; do
        [[ "$made_from" == "$current" ]] && continue
        say "warning: left out the edited copy of $asset: the game's files differ from the ones it was made from"
        rm -f "$picked/$pak".*
    done < <(python3 -c 'import json, sys
for entry in json.load(open(sys.argv[1])):
    print(entry["pak"], entry["asset"], entry["game_files_sha256"])' "$list")
    sync_folder "$picked" "$paks/~mods/SGMod"
    rm -rf "$picked"
}

[[ $dry_run -eq 1 ]] && say "dry run: nothing will be changed"
say "game: $win64"

if [[ $uninstall -eq 1 ]]; then
    for mod in "${mods[@]}"; do
        uninstall_mod "$mod"
    done
    say "done"
    exit 0
fi

exe_hash="$(sha256sum "$exe" | cut -d' ' -f1)"
dll_hash="$(sha256sum "$ue4ss/UE4SS.dll" | cut -d' ' -f1)"
supported_exe="$(manifest_value exe_sha256)"
supported_dll="$(manifest_value ue4ss_dll_sha256)"

if [[ "$dll_hash" != "$supported_dll" ]]; then
    say "warning: UE4SS.dll differs from the tested revision $(manifest_value ue4ss_revision)"
fi

sync_folder "$repo/shared/sgmod" "$ue4ss/Mods/shared/sgmod"
sync_folder "$repo/core/SGModLoader" "$ue4ss/Mods/SGModLoader"
install_core_paks
if [[ "$win64" == */Binaries/Win64 && ! -d "$tags_directory" ]]; then
    change "create NinjaGarden/Config/Tags for gameplay tags registered by mods"
    [[ $dry_run -eq 1 ]] || mkdir -p "$tags_directory"
fi
for mod in "${mods[@]}"; do
    if [[ -f "$repo/mods/$mod/content.json" ]]; then
        change "write the gameplay tags and generated paks for $mod's content.json"
        if [[ $dry_run -eq 0 ]]; then
            (cd "$repo/mods/$mod" && cargo run --quiet --release --manifest-path "$repo/tool/Cargo.toml" -- prepare --game "$game") \
                || fail "could not write the gameplay tags and generated paks for $mod"
        fi
    fi
    sync_folder "$repo/mods/$mod" "$ue4ss/Mods/$mod"
done

if [[ "$exe_hash" == "$supported_exe" ]]; then
    say "game build $(manifest_value game_build): supported"
    install_signature
    set_setting HookProcessLocalScriptFunction 1
else
    say "warning: unknown game build (exe sha256 $exe_hash); Blueprint-hook signature not installed"
    if [[ -f "$ue4ss/UE4SS_Signatures/ProcessLocalScriptFunction.lua" ]]; then
        say "         a signature from an earlier build is installed and is untested on this build;"
        say "         Blueprint hooks may fail or be unsafe until SGMod ships an updated signature"
    elif [[ "$(setting_value HookProcessLocalScriptFunction)" == "1" ]]; then
        say "warning: HookProcessLocalScriptFunction = 1 without a signature uses UE4SS's generic resolver,"
        say "         which crashes this game; set it to 0 in $settings"
    fi
fi

if [[ "$(setting_value HookEngineTick)" != "1" ]]; then
    say "note: HookEngineTick is off; frame timers (sg.timer.*_frames) will not run"
fi

for mod in "${mods[@]}"; do
    add_to_mods_txt "$mod"
done

say "done"
