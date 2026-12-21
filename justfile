mason := env("HOME") / ".local/share/nvim/mason/bin"
default_mods := "SGConstraintCheck"

# List recipes
default:
    @just --list

# Install SGMod and the given mods into the game
install *mods=default_mods:
    tools/install.sh {{ mods }}

# Remove mods from the game, with their mods.txt lines and gameplay tag files
uninstall +mods:
    tools/install.sh --uninstall {{ mods }}

# Show what install would change
dry-run *mods=default_mods:
    tools/install.sh --dry-run {{ mods }}

# Run every test and check that generated game data matches its spec
test: test-lua test-install test-gen test-tool test-end-to-end

# Run the Lua unit tests
test-lua:
    nix-shell -p lua5_4 --run 'lua tests/run.lua'

# Run the installer against a fake repo and game folder
test-install:
    tests/install_test.sh

# Test the game data generators and check generated files match gamedata/spec.toml
test-gen:
    python3 tests/test_gen_paths.py
    python3 tests/test_gen_deities.py
    python3 tests/test_gen_bones.py
    python3 tests/test_gen_types.py
    python3 tests/test_gen_standins.py
    python3 tests/test_gen_blueprint_standins.py
    python3 tests/test_edit_bytecode.py
    python3 tests/test_package.py
    python3 tools/gen_paths.py --check
    python3 tools/gen_deities.py --check
    python3 tools/gen_bones.py --check
    python3 tools/gen_attributes.py --check

# Regenerate every checked-in game-data artifact from the latest capture.
gen-game-data:
    python3 tools/gen_paths.py
    python3 tools/gen_deities.py
    python3 tools/gen_bones.py
    python3 tools/gen_attributes.py
    python3 tools/gen_types.py

# Generate LuaLS item-id aliases from SGGameUpdate's catalog capture.
gen-types *catalog:
    python3 tools/gen_types.py {{ if catalog == "" { "" } else { "--catalog " + catalog } }}

# Regenerate deity presentation data from the game's gameplay tags.
gen-deities *tags:
    python3 tools/gen_deities.py {{ if tags == "" { "" } else { "--tags " + tags } }}

# Capture game data unattended through SGGameUpdate and regenerate everything derived from it
game-update *args:
    tools/game_update.sh {{ args }}

# Generate the game's LuaLS types into types/game (launches the game unattended)
types *args:
    tools/gen_game_types.sh {{ args }}

# Rebuild the ModKit's stand-ins for the game's C++ classes (launches the game unattended; needs Unreal Engine 5.8)
standins *args:
    tools/gen_standins.sh {{ args }}

# Print the code of one of the game's Blueprints, such as: just blueprint BP_Prayer_Statue Init
blueprint *args:
    tools/blueprints/read.sh {{ args }}

# Build a container with an edited copy of a game Blueprint: just blueprint-edit ASSET EDITS.py OUT.utoc
blueprint-edit *args:
    tools/blueprints/write.sh {{ args }}

# Run a research probe mod unattended and print where its capture was copied
probe mod *args:
    tools/run_unattended.sh {{ args }} {{ mod }}

# Regenerate game paths from a UE4SS object dump (default: the game's ue4ss folder)
gen-paths *dump:
    python3 tools/gen_paths.py {{ if dump == "" { "" } else { "--dump " + dump } }}

# Install SGMod and two mods into a mock game with the sgmod tool and run the installed loader
test-end-to-end:
    cargo build -p sgmod --release --quiet
    nix-shell -p lua5_4 --run 'tests/end_to_end.sh'

# Run the sgmod tool's tests
test-tool:
    cargo test --workspace --quiet

# Build release zips of the library and the examples into dist/
package:
    python3 tools/package.py
    cargo build -p sgmod --release --quiet
    for example in examples/*/; do (cd "$example" && ../../target/release/sgmod package) && cp "$example"dist/*.zip dist/; done

# Format Lua and Markdown
fmt:
    {{ mason }}/stylua shared tests mods examples compat tool/template
    cargo fmt --all
    {{ mason }}/prettier --prose-wrap always --ignore-path .prettierignore --write plan.md
    {{ mason }}/markdownlint --fix plan.md

# Check types and docs with lua-language-server
check:
    {{ mason }}/lua-language-server --check="$PWD" --checklevel=Hint --logpath="${TMPDIR:-/tmp}/sgmod-luals"
    cargo clippy --workspace --all-targets --quiet -- -D warnings
