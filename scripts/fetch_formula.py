"""Take a tool's formula from its latest GitHub release, and check what it downloads.

The tool's release job writes the formula, with the checksums of its archives.
This script puts it in Formula/ only if every archive is one of that release
and has the checksum that the formula states.
"""

import argparse
import hashlib
import os
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
OWNER = "EKGF"
PLATFORMS = (
    "aarch64-apple-darwin",
    "aarch64-unknown-linux-gnu",
    "x86_64-unknown-linux-gnu",
)


def gh(*arguments: str) -> str:
    return subprocess.run(
        ["gh", *arguments], check=True, stdout=subprocess.PIPE, text=True
    ).stdout.strip()


def archives(formula: str, tool: str, tag: str) -> dict[str, str]:
    """The checksum by archive name; refuses anything but this release's archives."""
    downloads = re.findall(r'^ *url "([^"]*)"\n *sha256 "([0-9a-f]{64})"$', formula, re.M)
    release = f"https://github.com/{OWNER}/{tool}/releases/download/{tag}/"
    expected = {f"{release}{tool}-{platform}.zip" for platform in PLATFORMS}
    if (
        {url for url, _ in downloads} != expected
        or len(downloads) != len(expected)
        or len(re.findall(r"^\s*url\b", formula, re.M)) != len(expected)
    ):
        raise ValueError(f"{tool} {tag}: the formula must download exactly {sorted(expected)}")
    return {url.removeprefix(release): digest for url, digest in downloads}


def check_archives(directory: Path, checksums: dict[str, str]) -> None:
    for name, expected in checksums.items():
        with (directory / name).open("rb") as archive:
            actual = hashlib.file_digest(archive, "sha256").hexdigest()
        if actual != expected:
            raise ValueError(f"{name}: SHA-256 is {actual}, the formula states {expected}")


def fetch(tool: str) -> str | None:
    """Write the new formula and return its version; None if there is no new one."""
    repository = f"{OWNER}/{tool}"
    tag = gh("release", "view", "-R", repository, "--json", "tagName", "--jq", ".tagName")
    installed = ROOT / "Formula" / f"{tool}.rb"
    with tempfile.TemporaryDirectory() as temporary:
        directory = Path(temporary)
        gh("release", "download", tag, "-R", repository, "-p", f"{tool}.rb", "-D", temporary)
        formula = (directory / f"{tool}.rb").read_text(encoding="utf-8")
        if installed.exists() and installed.read_text(encoding="utf-8") == formula:
            print(f"{tool} {tag} is current")
            return None
        checksums = archives(formula, tool, tag)
        for name in checksums:
            gh("release", "download", tag, "-R", repository, "-p", name, "-D", temporary)
        check_archives(directory, checksums)
    installed.write_text(formula, encoding="utf-8")
    print(f"{tool} {tag}: {len(checksums)} archives have the stated checksums")
    return tag.removeprefix("v")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tool")
    version = fetch(parser.parse_args().tool)
    if version and (output := os.environ.get("GITHUB_OUTPUT")):
        with open(output, "a", encoding="utf-8") as file:
            file.write(f"version={version}\n")
