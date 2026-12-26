"""Compile and run portable C++ tests; does not build GDExtension."""
import argparse
import os
from pathlib import Path
import shlex
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sanitize", action="store_true")
    args = parser.parse_args()
    compiler = os.environ.get("CXX", "c++")
    if not shutil.which(compiler):
        parser.error(f"Compiler unavailable: {compiler}. Set CXX to a GNU-compatible compiler executable.")
    with tempfile.TemporaryDirectory() as temp:
        exe = Path(temp) / ("native_core_test.exe" if os.name == "nt" else "native_core_test")
        command = [compiler, "-std=c++17", "-Wall", "-Wextra", "-Wpedantic", "-Werror",
                   "-Wconversion", "-Wsign-conversion", "-O2", "-I", str(ROOT / "native/core"),
                   str(ROOT / "native/core/batch_metrics.cpp"),
                   str(ROOT / "native/tests/test_batch_metrics.cpp"), "-o", str(exe)]
        if args.sanitize:
            command.extend(["-fsanitize=address,undefined", "-fno-omit-frame-pointer", "-g"])
        print(shlex.join(command), flush=True)
        subprocess.run(command, check=True)
        subprocess.run([str(exe)], check=True)


if __name__ == "__main__":
    main()
