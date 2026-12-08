#!/usr/bin/env python3
"""Link and run the smoke consumer with SwiftPM's XCFramework integration."""
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


def swift_string(text):
    """A Swift string literal for any text."""
    return '"' + "".join(c if c.isascii() and c.isprintable() and c not in '"\\' else f"\\u{{{ord(c):x}}}" for c in text) + '"'


def main():
    repository = Path(sys.argv[1]).resolve()
    artifact = Path(sys.argv[2]).resolve()
    config = json.loads((repository / "engine.json").read_text())
    module = config["module"]
    with tempfile.TemporaryDirectory() as scratch:
        root = Path(scratch)
        smoke = Path(config.get("smoke", "smoke/main.m"))
        # The whole directory, so headers beside the smoke source still resolve.
        shutil.copytree((repository / smoke).parent, root / "Sources/Smoke")
        shutil.copyfile(artifact, root / artifact.name)
        flags = ", ".join(swift_string(flag) for flag in config.get("smoke_flags", []))
        settings = "cSettings" if smoke.suffix in {".c", ".m"} else "cxxSettings"
        (root / "Package.swift").write_text(f"""// swift-tools-version:6.0
import PackageDescription
let package = Package(
    name: "Consumer",
    platforms: [.macOS(.v14)],
    targets: [
        .binaryTarget(name: "{module}", path: "{artifact.name}"),
        .executableTarget(
            name: "Smoke", dependencies: ["{module}"], sources: [{swift_string(smoke.name)}],
            {settings}: [.unsafeFlags([{flags}])]
        )
    ]
)
""")
        subprocess.run(["swift", "run", "Smoke"], cwd=root, check=True)


if __name__ == "__main__":
    main()
