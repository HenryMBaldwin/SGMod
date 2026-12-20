#!/usr/bin/env python3
"""Builds the ModKit's stand-ins for the game's C++ classes from UE4SS's header dump.

Usage: gen_standins.py --dump <UHTHeaderDump> --engine <Unreal Engine root> --build <game build> [--work <dir>]

The dump comes from mods/SGProbeHeaders. The result replaces modkit/template/Source/<module> for the
game's module and each module it needs that the engine lacks.
"""

import argparse
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile

REPO = pathlib.Path(__file__).resolve().parent.parent
TEMPLATE = REPO / "modkit" / "template"
GAME_MODULE = "NinjaGarden"
MAX_BUILDS = 8

BUILD_SCRIPTS = {
    "linux": ("Engine/Build/BatchFiles/Linux/Build.sh", "Linux", ["-NoUBA"]),
    "win32": ("Engine/Build/BatchFiles/Build.bat", "Win64", []),
}

# Engine interfaces whose pure virtual functions a class that inherits them has to define.
INTERFACE_BODIES = {
    "IGameplayTagAssetInterface": "    virtual void GetOwnedGameplayTags(FGameplayTagContainer& TagContainer) const override {}\n",
    "ITickableAttributeSetInterface": (
        "    virtual void Tick(float DeltaTime) override {}\n"
        "    virtual bool ShouldTick() const override { return false; }\n"
    ),
}

# Modules a stand-in module links against beyond the ones the dump lists.
EXTRA_DEPENDENCIES = {
    "NinjaGarden": ["OnlineSubsystem", "Slate"],
    "GameSettings": ["Slate", "SlateCore"],
}

# (file, text to find, replacement) for generated code no rule below covers.
ONE_OFFS = [
    (
        "NinjaGarden/Public/NG_AbilitySystemInterface.h",
        '#include "NG_TeamId.h"',
        '#include "NG_TeamId.h"\n#include "NG_AbilitySystemComponent.h"',
    ),
    (
        "NinjaGarden/Public/NG_HealthBarWidget.h",
        "TEnumAsByte<ETeamAttitude::Type> OldAttitude, TEnumAsByte<ETeamAttitude::Type> NewAttitude",
        "ETeamAttitude::Type OldAttitude, ETeamAttitude::Type NewAttitude",
    ),
    ("NinjaGarden/Private/NG_LootSettings.cpp", "return Common;", "return TEnumAsByte<EItemRarity>();"),
    (
        "NinjaGarden/Private/NG_AITask_MoveTo.cpp",
        "return EPathFollowingResult::Success;",
        "return TEnumAsByte<EPathFollowingResult::Type>();",
    ),
    (
        "NinjaGarden/Private/NG_ConversationParticipantComponent.cpp",
        ": Super(ObjectInitializer)",
        ": Super()",
    ),
    (
        "GameSettings/Private/GameSetting.cpp",
        '#include "GameSetting.h"',
        '#include "GameSetting.h"\n#include "Components/SlateWrapperTypes.h"',
    ),
]

CROSS_MODULE = re.compile(r"^//CROSS-MODULE INCLUDE V2: -ModuleName=(\S+) -ObjectName=(\S+) -FallbackName=(\S+)\s*$")
CLASS_BODY = "    GENERATED_BODY()\npublic:\n"


def include_path(header):
    """The path an #include names for an engine header: the part after Public or Classes."""
    parts = header.parts
    for marker in ("Public", "Classes"):
        if marker in parts:
            index = len(parts) - 1 - parts[::-1].index(marker)
            return "/".join(parts[index + 1 :])
    return header.name


class Engine:
    """Finds modules and the headers that declare types in an engine's sources."""

    def __init__(self, root, cache):
        self.root = pathlib.Path(root) / "Engine"
        self.cache = cache
        self.module_dirs = {}
        for base in (self.root / "Source", self.root / "Plugins"):
            for directory, _, files in os.walk(base):
                for file in files:
                    if file.endswith(".Build.cs"):
                        self.module_dirs.setdefault(file[: -len(".Build.cs")], pathlib.Path(directory))
        self.found = {}
        self.class_headers = None

    def plugin_of(self, module):
        """The engine plugin that holds a module, or None for a module of the engine itself."""
        directory = self.module_dirs.get(module)
        while directory and directory != self.root:
            plugins = list(directory.glob("*.uplugin"))
            if plugins:
                return plugins[0].stem
            directory = directory.parent
        return None

    def header_declaring(self, module, name):
        """The include path of the header in a module that declares a type, or None."""
        key = (module, name)
        if key in self.found:
            return self.found[key]
        result = None
        directory = self.module_dirs.get(module)
        if directory:
            pattern = re.compile(
                r"^\s*(?:class|struct|enum(?:\s+class)?|namespace)\s+(?:[A-Z0-9_]+_API\s+)?[UAFEIT]?"
                + re.escape(name)
                + r"\b(?!\s*;)",
                re.M,
            )
            headers = [
                pathlib.Path(folder) / file
                for folder, _, files in os.walk(directory)
                if "/Private" not in folder
                for file in files
                if file.endswith(".h")
            ]
            headers.sort(key=lambda header: (header.stem != name, len(str(header))))
            for header in headers:
                if pattern.search(header.read_text(errors="replace")):
                    result = include_path(header)
                    break
        self.found[key] = result
        return result

    def header_of_class(self, name):
        """The include path of the header that declares a UObject class anywhere in the engine, or None."""
        if self.class_headers is None:
            self.class_headers = self.index_classes()
        return self.class_headers.get(name)

    def index_classes(self):
        if self.cache.exists():
            return json.loads(self.cache.read_text())
        index = {}
        declaration = re.compile(r"^\s*class\s+(?:[A-Z0-9_]+_API\s+)?([UA][A-Z]\w+)\b[^;]*$", re.M)
        for base in (self.root / "Source" / "Runtime", self.root / "Plugins"):
            for folder, _, files in os.walk(base):
                if "/Private" in folder or "/Editor/" in folder or "/Developer/" in folder:
                    continue
                for file in files:
                    if not file.endswith(".h"):
                        continue
                    header = pathlib.Path(folder) / file
                    text = header.read_text(errors="replace")
                    if "UCLASS" not in text:
                        continue
                    for name in declaration.findall(text):
                        index.setdefault(name, include_path(header))
        self.cache.write_text(json.dumps(index))
        return index


def dependencies(build_file):
    return re.findall(r'^\s*"(\w+)",\s*$', build_file.read_text(), re.M)


def modules_to_generate(dump, engine):
    """The game's module and, recursively, the modules it needs that the engine does not have."""
    modules, queue = [], [GAME_MODULE]
    while queue:
        module = queue.pop()
        if module in modules:
            continue
        modules.append(module)
        for dependency in dependencies(dump / module / f"{module}.Build.cs"):
            if dependency not in engine.module_dirs:
                if not (dump / dependency).is_dir():
                    sys.exit(f"{module} needs {dependency}, which is in neither the engine nor the dump")
                queue.append(dependency)
    return sorted(modules)


def rewrite(path, change):
    text = path.read_text()
    new = change(text)
    if new != text:
        path.write_text(new)
        return True
    return False


def fix_headers(source, modules, engine):
    """Fixes that need only the generated sources."""
    static_functions = {}
    for module in modules:
        api = module.upper() + "_API"
        for header in (source / module / "Public").glob("*.h"):

            def change(text):
                lines = []
                for line in text.split("\n"):
                    match = CROSS_MODULE.match(line)
                    if match and match.group(1) in modules:
                        line = f'#include "{match.group(2)}.h"'
                    elif match:
                        found = engine.header_declaring(match.group(1), match.group(2))
                        line = f'#include "{found}"' if found else line
                    lines.append(line)
                text = "\n".join(lines)
                text = re.sub(r"MinimalAPI,\s*|,\s*MinimalAPI|MinimalAPI", "", text)
                text = re.sub(
                    r"^(class|struct) ([UAFI]\w+)( : | \{)",
                    lambda found: f"{found.group(1)} {api} {found.group(2)}{found.group(3)}",
                    text,
                    flags=re.M,
                )
                for interface, body in INTERFACE_BODIES.items():
                    if re.search(r"class \w+ \w+ : [^{]*public " + interface + r"\b", text) and body not in text:
                        text = text.replace(CLASS_BODY, CLASS_BODY + body, 1)
                for name in re.findall(r"\bstatic [^;\n]*?(\w+)\([^;\n]*\)\s*const;", text):
                    static_functions.setdefault(header.stem, set()).add(name)
                return re.sub(r"(\bstatic [^;\n]*\))\s*const;", r"\1;", text)

            rewrite(header, change)

    local_headers = {header.stem for module in modules for header in (source / module / "Public").glob("*.h")}
    identifier = re.compile(r"\b([UA][A-Z]\w+)\b")
    for module in modules:
        for unit in (source / module / "Private").glob("*.cpp"):

            def change(text):
                for name in static_functions.get(unit.stem, ()):
                    text = re.sub(r"(::" + name + r"\([^)]*\)) const", r"\1", text)
                includes = []
                for name in sorted(set(identifier.findall(text))):
                    if name[1:] in local_headers:
                        include = f'#include "{name[1:]}.h"'
                    elif engine.header_of_class(name):
                        include = f'#include "{engine.header_of_class(name)}"'
                    else:
                        continue
                    if include not in text and include not in includes:
                        includes.append(include)
                if not includes:
                    return text
                lines = text.split("\n")
                last = max(index for index, line in enumerate(lines) if line.startswith("#include"))
                lines[last + 1 : last + 1] = includes
                return "\n".join(lines)

            rewrite(unit, change)

        (source / module / "Private" / f"{module}Module.cpp").write_text(
            f'#include "Modules/ModuleManager.h"\n\nIMPLEMENT_MODULE(FDefaultGameModuleImpl, {module});\n'
        )

        def add_dependencies(text):
            present = set(re.findall(r'"(\w+)"', text))
            extra = [name for name in EXTRA_DEPENDENCIES.get(module, []) if name not in present]
            block = "".join(f'            "{name}",\n' for name in extra)
            return text.replace("        });", block + "        });", 1) if extra else text

        rewrite(source / module / f"{module}.Build.cs", add_dependencies)

    for file, old, new in ONE_OFFS:
        path = source / file
        if not path.exists() or not rewrite(path, lambda text: text if new in text else text.replace(old, new)):
            print(f"note: one-off fix not applied: {file}")


def fix_from_log(source, log):
    """Fixes that a failed build's log points at. Returns how many it made."""
    fixed = 0

    for match in re.finditer(r"(\S+\.h)\((\d+)\): Error: Type '[^']*' is not supported by blueprint", log):
        path = pathlib.Path(match.group(1))
        lines = path.read_text().split("\n")
        line = int(match.group(2)) - 1
        for index in range(line, max(line - 4, -1), -1):
            if "UPROPERTY(" in lines[index]:
                new = re.sub(r"Blueprint(ReadWrite|ReadOnly|Assignable|Callable|Authority)[^,)]*,?\s*", "", lines[index])
                if new != lines[index]:
                    lines[index] = new
                    fixed += 1
                break
        path.write_text("\n".join(lines))

    for name in set(re.findall(r"constructor for '(\w+)' must explicitly initialize the base class", log)):
        for path in list(source.rglob(name[1:] + ".h")) + list(source.rglob(name[1:] + ".cpp")):
            if path.suffix == ".h":
                change = lambda text: re.sub(
                    r"\b" + name + r"\(\);", name + "(const FObjectInitializer& ObjectInitializer);", text
                )
            else:
                change = lambda text: re.sub(
                    name + "::" + name + r"\(\)\s*(:\s*Super\([^)]*\))?\s*\{",
                    f"{name}::{name}(const FObjectInitializer& ObjectInitializer) : Super(ObjectInitializer) {{",
                    text,
                )
            fixed += rewrite(path, change)

    hidden = re.compile(
        r"error: '(\w+)::(\w+)' hides overloaded virtual function.*?note: hidden overloaded virtual function '(\w+)::\2'",
        re.S,
    )
    for name, function, base in set(hidden.findall(log)):
        using = f"    using {base}::{function};\n"
        for path in source.rglob(name[1:] + ".h"):
            fixed += rewrite(
                path, lambda text: text if using in text else text.replace(CLASS_BODY, CLASS_BODY + using, 1)
            )
    return fixed


def check_template(modules, dump, engine):
    """Exits if the template's project file lacks a module or a plugin the stand-ins need."""
    project = json.loads((TEMPLATE / "NinjaGarden.uproject").read_text())
    enabled = {plugin["Name"] for plugin in project["Plugins"] if plugin.get("Enabled")}
    listed = {module["Name"] for module in project["Modules"]}
    needed = set()
    for module in modules:
        for dependency in dependencies(dump / module / f"{module}.Build.cs") + EXTRA_DEPENDENCIES.get(module, []):
            plugin = engine.plugin_of(dependency)
            if plugin:
                needed.add(plugin)
    problems = [f"plugin {name}" for name in sorted(needed - enabled)]
    problems += [f"module {name}" for name in modules if name not in listed]
    if problems:
        sys.exit("modkit/template/NinjaGarden.uproject is missing: " + ", ".join(problems))


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--dump", required=True, type=pathlib.Path)
    parser.add_argument("--engine", required=True, type=pathlib.Path)
    parser.add_argument("--build", required=True, help="the game build the dump came from")
    parser.add_argument("--work", type=pathlib.Path)
    arguments = parser.parse_args()

    work = arguments.work or pathlib.Path(tempfile.mkdtemp(prefix="sgmod-standins-"))
    work.mkdir(parents=True, exist_ok=True)
    engine = Engine(arguments.engine, work / "engine_classes.json")
    modules = modules_to_generate(arguments.dump, engine)
    check_template(modules, arguments.dump, engine)

    project = work / "unreal"
    shutil.rmtree(project, ignore_errors=True)
    shutil.copytree(TEMPLATE, project)
    source = project / "Source"
    for module in modules:
        shutil.rmtree(source / module, ignore_errors=True)
        shutil.copytree(arguments.dump / module, source / module)
    fix_headers(source, modules, engine)

    script, platform, flags = BUILD_SCRIPTS[sys.platform]
    command = [str(arguments.engine / script), "ModKitEditor", platform, "Development"]
    command += [f"-Project={project / 'NinjaGarden.uproject'}", "-WaitMutex", *flags]
    for attempt in range(1, MAX_BUILDS + 1):
        result = subprocess.run(command, capture_output=True, text=True, errors="replace")
        log = result.stdout + result.stderr
        (work / f"build{attempt}.log").write_text(log)
        if result.returncode == 0:
            break
        fixed = fix_from_log(source, log)
        print(f"build {attempt} failed; fixed {fixed} places")
        if fixed == 0:
            sys.exit(f"the stand-ins do not build and no rule fixes what is left; see {work / f'build{attempt}.log'}")
    else:
        sys.exit(f"the stand-ins still do not build after {MAX_BUILDS} tries; see {work}")

    for module in modules:
        target = TEMPLATE / "Source" / module
        shutil.rmtree(target, ignore_errors=True)
        shutil.copytree(source / module, target)
        (target / "README.md").write_text(
            f"# {module} stand-ins\n\n"
            f"Generated by `tools/gen_standins.py` from Serpent's Gaze build {arguments.build}.\n"
            "Do not edit.\n"
        )
    print(f"wrote stand-ins for {', '.join(modules)} from build {arguments.build}")


if __name__ == "__main__":
    main()
