mason := env("HOME") / ".local/share/nvim/mason/bin"
default_mods := "SGConstraintCheck"

# List recipes
default:
    @just --list

# Install SGMod and the given mods into the game
install *mods=default_mods:
    tools/install.sh {{ mods }}

# Show what install would change
dry-run *mods=default_mods:
    tools/install.sh --dry-run {{ mods }}

# Run the unit tests and the installer test
test: test-lua test-install

# Run the Lua unit tests
test-lua:
    nix-shell -p lua5_4 --run 'lua tests/run.lua'

# Run the installer against a fake repo and game folder
test-install:
    tests/install_test.sh

# Format Lua and Markdown
fmt:
    {{ mason }}/stylua shared tests mods compat
    {{ mason }}/prettier --prose-wrap always --ignore-path .prettierignore --write plan.md
    {{ mason }}/markdownlint --fix plan.md

# Check types and docs with lua-language-server
check:
    {{ mason }}/lua-language-server --check="$PWD" --checklevel=Hint --logpath="${TMPDIR:-/tmp}/sgmod-luals"
