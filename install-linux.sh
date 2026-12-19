#!/bin/sh
# Installs or upgrades the SGMod mod manager and the sgmod tool for the current user, with an app menu entry.
set -eu

download="${SGMOD_DOWNLOAD:-https://github.com/HenryMBaldwin/SGMod/releases/latest/download}"
bin_dir="${XDG_BIN_HOME:-$HOME/.local/bin}"
applications="${XDG_DATA_HOME:-$HOME/.local/share}/applications"

fetch() {
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$1" -o "$2"
    elif command -v wget >/dev/null 2>&1; then
        wget -q "$1" -O "$2"
    else
        echo "error: install curl or wget, then run this again" >&2
        exit 1
    fi
}

mkdir -p "$bin_dir" "$applications"
for name in sgmod-manager sgmod; do
    echo "downloading $name"
    fetch "$download/$name-linux" "$bin_dir/$name.download"
    chmod +x "$bin_dir/$name.download"
    mv "$bin_dir/$name.download" "$bin_dir/$name"
done

cat >"$applications/sgmod-manager.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=SGMod Manager
Comment=Install, update and order Serpent's Gaze mods
Exec="$bin_dir/sgmod-manager"
Icon=applications-games
Terminal=false
Categories=Game;
EOF

echo "installed sgmod-manager and sgmod in $bin_dir"
echo "open SGMod Manager from your app menu, or run sgmod-manager"
case ":$PATH:" in
    *":$bin_dir:"*) ;;
    *) echo "note: $bin_dir is not on your PATH, so type $bin_dir/sgmod to use the tool" ;;
esac
