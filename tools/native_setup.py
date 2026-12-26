"""Explicit fetch/build/activate commands; never auto-install or auto-enable a native library."""
import argparse
import platform as host_platform
from pathlib import Path
import subprocess
import sys
import tomllib

ROOT = Path(__file__).resolve().parents[1]
NATIVE = ROOT / "native"
SDK = NATIVE / "godot-cpp"
LOCK = tomllib.loads((ROOT / "toolchain.lock.toml").read_text(encoding="utf-8"))
TARGETS = {"windows": ("x86_64",), "linux": ("x86_64",), "macos": ("arm64", "x86_64")}
EXTENSIONS = {"windows": ".dll", "linux": ".so", "macos": ".dylib"}

def run(args, cwd=ROOT):
    subprocess.run(args, cwd=cwd, check=True)

def checked_sdk():
    if not (SDK / "SConstruct").is_file():
        raise SystemExit("Missing godot-cpp; use authorized fetch or initialize the pinned submodule.")
    top = subprocess.check_output(["git", "rev-parse", "--show-toplevel"], cwd=SDK, text=True).strip()
    if Path(top).resolve() != SDK.resolve():
        raise SystemExit("godot-cpp must be its own verified checkout or submodule.")
    sha = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=SDK, text=True).strip()
    if not sha.startswith(LOCK["godot_cpp"]["commit_prefix"]):
        raise SystemExit(f"godot-cpp revision mismatch: {sha}")
    if subprocess.check_output(["git", "status", "--porcelain", "--untracked-files=no"], cwd=SDK, text=True).strip():
        raise SystemExit("Tracked godot-cpp files are modified; inspect before building.")
    print(f"Verified reported commit prefix; resolved full SHA: {sha}")
    return sha

def host():
    p = {"Windows":"windows", "Linux":"linux", "Darwin":"macos"}.get(host_platform.system())
    a = {"amd64":"x86_64", "x86_64":"x86_64", "aarch64":"arm64", "arm64":"arm64"}.get(host_platform.machine().lower())
    return p, a

def binary(p, a, t):
    return NATIVE / "bin" / p / f"sky_native.{p}.{t}.{a}{EXTENSIONS[p]}"

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["fetch", "build", "activate", "deactivate"])
    parser.add_argument("--platform", choices=TARGETS)
    parser.add_argument("--arch", choices=["arm64", "x86_64"])
    parser.add_argument("--target", choices=["template_debug", "template_release", "both"], default="both")
    args = parser.parse_args()
    descriptor = NATIVE / "sky_native.gdextension"
    if args.action == "fetch":
        if not SDK.exists():
            run(["git", "clone", "--branch", LOCK["godot_cpp"]["version"], "--recurse-submodules", "https://github.com/godotengine/godot-cpp.git", str(SDK)])
        checked_sdk()
        return
    if args.action == "deactivate":
        if descriptor.exists():
            descriptor.unlink()
        print("Generated descriptor disabled. Reimport with Godot; safe web uses clean staging.")
        return
    hp, ha = host()
    p, a = args.platform or hp, args.arch or ha
    if p not in TARGETS or a not in TARGETS[p]:
        parser.error("No supported desktop target for this host/architecture.")
    if (p,a) != (hp,ha):
        parser.error("This starter only configures host-native builds. Cross-compilation requires its own contract.")
    targets = ("template_debug", "template_release") if args.target == "both" else (args.target,)
    checked_sdk()
    if args.action == "build":
        if sys.version.split()[0] != LOCK["python"]["version"]:
            raise SystemExit("Use the exact locked Python interpreter.")
        from importlib.metadata import version
        if version("scons") != LOCK["scons"]["version"]:
            raise SystemExit("SCons version mismatch.")
        for target in targets:
            run([sys.executable, "-m", "SCons", "api_version=4.7", "precision=single", f"platform={p}", f"arch={a}", f"target={target}"], NATIVE)
            if not binary(p,a,target).is_file():
                raise SystemExit(f"Build output missing: {binary(p,a,target)}")
        print("Build produced requested binary paths; runtime verification still required.")
        return
    # Generate only matching host entries. Never activate a missing release/debug binary.
    rows = []
    for target, feature in [("template_debug", "debug"), ("template_release", "release")]:
        file = binary(p,a,target)
        if not file.is_file() or file.stat().st_size == 0:
            raise SystemExit(f"Cannot activate: missing/empty {file}")
        rows.append(f'{p}.{a}.single.{feature} = "res://{file.relative_to(ROOT).as_posix()}"')
    text = '[configuration]\nentry_symbol = "sky_native_library_init"\ncompatibility_minimum = "4.7"\nreloadable = false\n\n[libraries]\n' + "\n".join(rows) + "\n"
    descriptor.write_text(text, encoding="utf-8")
    print("Activated local descriptor. Run pinned Godot import and required-native smoke test next.")

if __name__ == "__main__":
    main()
