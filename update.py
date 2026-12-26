#!/usr/bin/env python3
"""Write the packages of the newest XrayKeeper and XrayKeeper Desk releases.

The checksums come from the checksum files of the releases. Nothing is written when a file is missing.
Usage: update.py [--check]   (--check fails when a package is not up to date)
"""
import argparse
import json
import os
from pathlib import Path
import re
import sys
import urllib.request

ROOT = Path(__file__).resolve().parent
CORE, DESK = "agentram/xraykeeper", "agentram/xraykeeper-desk"


def get(url):
    headers = {"User-Agent": "homebrew-tap"}
    if os.environ.get("GH_TOKEN") and url.startswith("https://api.github.com/"):
        headers["Authorization"] = f"Bearer {os.environ['GH_TOKEN']}"
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as response:
        return response.read().decode()


def release(repo, sums):
    version = json.loads(get(f"https://api.github.com/repos/{repo}/releases/latest"))["tag_name"]
    if not re.fullmatch(r"\d+\.\d+\.\d+", version):
        raise ValueError(f"{repo}: unexpected version {version!r}")
    text = get(f"https://github.com/{repo}/releases/download/{version}/{sums}")
    return version, checksums(text)


def checksums(text):
    found = {}
    for line in text.splitlines():
        match = re.fullmatch(r"([0-9a-f]{64})  ([A-Za-z0-9._-]+)", line)
        if not match:
            raise ValueError(f"unexpected checksum line {line!r}")
        found[match[2]] = match[1]
    return found


def formula(version, sums):
    def source(target):
        name = f"xraykeeper-{target}.tar.gz"
        return (f'      url "https://github.com/{CORE}/releases/download/{version}/{name}"\n'
                f'      sha256 "{sums[name]}"\n')
    return f'''class Xraykeeper < Formula
  desc "Manage your own Xray servers over SSH, without a web panel"
  homepage "https://agentram.github.io/xraykeeper/"
  license "Apache-2.0"

  on_macos do
    on_arm do
{source("macos-arm64")}    end
    on_intel do
{source("macos-amd64")}    end
  end

  on_linux do
    on_arm do
{source("linux-arm64")}    end
    on_intel do
{source("linux-amd64")}    end
  end

  def install
    bin.install "xraykeeper"
    prefix.install "NOTICE", "THIRD_PARTY_NOTICES.txt"
    generate_completions_from_executable(bin/"xraykeeper", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{{bin}}/xraykeeper version")
  end
end
'''


def cask(version, sums):
    return f'''cask "xraykeeper-desk" do
  arch arm: "arm64", intel: "amd64"

  version "{version}"
  sha256 arm:   "{sums["xraykeeper-desk-macos-arm64.tar.gz"]}",
         intel: "{sums["xraykeeper-desk-macos-amd64.tar.gz"]}"

  url "https://github.com/{DESK}/releases/download/#{{version}}/xraykeeper-desk-macos-#{{arch}}.tar.gz"
  name "XrayKeeper Desk"
  desc "Console for your own Xray servers"
  homepage "https://github.com/{DESK}"

  depends_on macos: :ventura

  app "XrayKeeper Desk.app"

  caveats <<~EOS
    The app is not notarized by Apple, so macOS blocks its first start.
    Open System Settings > Privacy & Security and select "Open Anyway".

    Your servers, users and keys stay in ~/.xraykeeper when you uninstall the app.
  EOS
end
'''


def scoop(name, version, repo, archive, sums, program, description, **extra):
    base = f"https://github.com/{repo}/releases/download"
    return json.dumps({
        "version": version, "description": description, "homepage": f"https://github.com/{repo}",
        "license": "Apache-2.0",
        "architecture": {"64bit": {"url": f"{base}/{version}/{archive}", "hash": sums[archive]}},
        **extra,
        **program,
    }, indent=4) + "\n"


def packages(core, desk):
    (core_version, core_sums), (desk_version, desk_sums) = core, desk
    return {
        "Formula/xraykeeper.rb": formula(core_version, core_sums),
        "Casks/xraykeeper-desk.rb": cask(desk_version, desk_sums),
        "bucket/xraykeeper.json": scoop("xraykeeper", core_version, CORE, "xraykeeper-windows-amd64.zip", core_sums,
                                        {"bin": "xraykeeper.exe"},
                                        "Manage your own Xray servers over SSH, without a web panel"),
        "bucket/xraykeeper-desk.json": scoop("xraykeeper-desk", desk_version, DESK, "xraykeeper-desk-windows-amd64.zip",
                                             desk_sums, {"shortcuts": [["xraykeeper-desk.exe", "XrayKeeper Desk"]]},
                                             "Console for your own Xray servers", extract_dir="xraykeeper-desk"),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    files = packages(release(CORE, "checksums.txt"), release(DESK, "SHA256SUMS.txt"))
    old = [name for name, text in files.items() if not (ROOT / name).exists() or (ROOT / name).read_text() != text]
    if args.check:
        if old:
            sys.exit("Not up to date: " + ", ".join(old))
        return
    for name in old:
        (ROOT / name).write_text(files[name])
        print(f"updated {name}")


if __name__ == "__main__":
    main()
