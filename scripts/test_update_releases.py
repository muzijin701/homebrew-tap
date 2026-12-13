"""Offline release fixtures; no network or Git changes."""

import hashlib
import io
import re
import tempfile
from pathlib import Path
import unittest
from unittest.mock import patch

import check_tap
import update_releases as updater

ROOT = Path(__file__).resolve().parents[1]
OLD = "0.3.1"
NEW = "0.3.2"
BASE = f"https://github.com/{updater.OWNER}/matlab-shell/releases/download/v{NEW}/"
PATH = ROOT / "Formula/matlab-shell.rb"
PLATFORMS = ["macos-arm64.tar.gz", "linux-x86_64.tar.gz"]


def fixture():
    files = {f"matlab-shell-{NEW}-{platform}": platform.encode() for platform in PLATFORMS}
    files["SHA256SUMS.txt"] = "".join(
        f"{hashlib.sha256(data).hexdigest()}  {name}\n" for name, data in files.items()
    ).encode()
    release = {
        "draft": False,
        "prerelease": False,
        "tag_name": f"v{NEW}",
        "assets": [{"name": name, "state": "uploaded", "browser_download_url": BASE + name} for name in files],
    }
    return release, files


class UpdateTest(unittest.TestCase):
    def setUp(self):
        current = PATH.read_text(encoding="utf-8")
        version = re.search(r'version[" ]+[: ]* *"([0-9.]+)"', current)[1]
        self.original = current.replace(version, OLD)
        self.release, self.files = fixture()

    def update(self):
        def download(url):
            return io.BytesIO(self.files[url.removeprefix(BASE)])
        with patch.object(updater, "latest_release", return_value=self.release), patch.object(
            updater, "open_url", side_effect=download
        ):
            return updater.update_text(PATH, self.original)

    def test_verified_update(self):
        content, version = self.update()
        self.assertEqual(version, NEW)
        for platform in PLATFORMS:
            name = f"matlab-shell-{NEW}-{platform}"
            self.assertIn(BASE + name, content)
            self.assertIn(hashlib.sha256(self.files[name]).hexdigest(), content)
        self.assertEqual(content.split("  def install", 1)[1], self.original.split("  def install", 1)[1])

    def test_missing_package(self):
        self.release["assets"].pop(0)
        with self.assertRaisesRegex(ValueError, "release asset missing"):
            self.update()

    def test_bad_hash(self):
        self.files[f"matlab-shell-{NEW}-{PLATFORMS[-1]}"] = b"wrong"
        with self.assertRaisesRegex(ValueError, "SHA-256 mismatch"):
            self.update()

    def test_unpublished_or_prerelease(self):
        for field in ("draft", "prerelease"):
            self.release[field] = True
            self.assertIsNone(self.update())
            self.release[field] = False

    def test_no_downgrade_or_same_version(self):
        for tag in ("v0.2.9", f"v{OLD}"):
            self.release["tag_name"] = tag
            self.assertIsNone(self.update())



    def test_cli_read_only_and_apply(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / PATH.parent.name / PATH.name
            path.parent.mkdir()
            path.write_text(self.original, encoding="utf-8")
            with (
                patch.object(updater, "ROOT", root),
                patch.object(updater, "latest_release", return_value=self.release),
                patch.object(updater, "open_url", side_effect=lambda url: io.BytesIO(self.files[url.removeprefix(BASE)])),
                patch("sys.stdout", new_callable=io.StringIO),
            ):
                with patch("sys.argv", ["update_releases.py"]):
                    updater.main()
                self.assertEqual(path.read_text(encoding="utf-8"), self.original)
                with patch("sys.argv", ["update_releases.py", "--apply"]):
                    updater.main()
                updated = path.read_text(encoding="utf-8")
                self.assertIn(BASE, updated)
                self.assertNotEqual(updated, self.original)

    def test_top_level_url_followed_by_version_then_sha256(self):
        file = ROOT / "Formula/wx-mini-video.rb"
        text = file.read_text(encoding="utf-8")
        old = updater.FORMULA_VERSION.search(text)[1]
        new = f"{int(old.split('.')[0]) + 1}.0.0"
        url = f"https://github.com/{updater.OWNER}/wx-mini-video/releases/download/v{new}/wx-mini-video-{new}-macos-universal-unsigned.zip"
        digest = hashlib.sha256(b"wx").hexdigest()
        release = {"draft": False, "prerelease": False, "tag_name": f"v{new}"}
        with patch.object(updater, "latest_release", return_value=release), patch.object(
            updater, "verified_hashes", return_value={url: digest}
        ):
            updated, version = updater.update_text(file, text)
        self.assertEqual(version, new)
        self.assertIn(f'  url "{url}"\n  version "{new}"\n  sha256 "{digest}"', updated)

    def test_multi_arch_linux_arm64_and_x86_64_update(self):
        old_ver = "0.2.0"
        new_ver = "0.2.1"
        repo = "seu-lecture-reserve-http"
        base = f"https://github.com/{updater.OWNER}/{repo}/releases/download/v{new_ver}/"
        platforms = ["macos-arm64.tar.gz", "linux-arm64.tar.gz", "linux-x86_64.tar.gz"]
        formula_text = f'''class SeuReserve < Formula
  desc "SEU lecture reservation console (seu-reserve)"
  homepage "https://github.com/{updater.OWNER}/{repo}"
  version "{old_ver}"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/{updater.OWNER}/{repo}/releases/download/v{old_ver}/seu-reserve-{old_ver}-macos-arm64.tar.gz"
      sha256 "{"1" * 64}"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/{updater.OWNER}/{repo}/releases/download/v{old_ver}/seu-reserve-{old_ver}-linux-arm64.tar.gz"
      sha256 "{"2" * 64}"
    end
    on_intel do
      url "https://github.com/{updater.OWNER}/{repo}/releases/download/v{old_ver}/seu-reserve-{old_ver}-linux-x86_64.tar.gz"
      sha256 "{"3" * 64}"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"seu-reserve"
  end
end
'''
        files = {f"seu-reserve-{new_ver}-{platform}": platform.encode() for platform in platforms}
        files["SHA256SUMS.txt"] = "".join(
            f"{hashlib.sha256(data).hexdigest()}  {name}\n" for name, data in files.items()
        ).encode()
        release = {
            "draft": False,
            "prerelease": False,
            "tag_name": f"v{new_ver}",
            "assets": [{"name": name, "state": "uploaded", "browser_download_url": base + name} for name in files],
        }
        with patch.object(updater, "latest_release", return_value=release), patch.object(
            updater, "open_url", side_effect=lambda url: io.BytesIO(files[url.removeprefix(base)])
        ):
            updated, version = updater.update_text(ROOT / "Formula/seu-reserve.rb", formula_text)
        self.assertEqual(version, new_ver)
        self.assertIn(f'  version "{new_ver}"\n', updated)
        for platform in platforms:
            name = f"seu-reserve-{new_ver}-{platform}"
            digest = hashlib.sha256(files[name]).hexdigest()
            self.assertIn(f'      url "{base + name}"\n      sha256 "{digest}"', updated)
        self.assertEqual(updated.split("  def install", 1)[1], formula_text.split("  def install", 1)[1])

    def test_check_tap_transition_and_permanent_data_assertions(self):
        source = self.original
        without_rmdir = re.sub(r'(?m)^    if File\.exist\?\("data"\).*?^    end\n', "", source, flags=re.DOTALL)
        self.assertNotIn('Dir.rmdir("data")', without_rmdir)
        with tempfile.TemporaryDirectory() as directory:
            formula = Path(directory) / "matlab-shell.rb"
            formula.write_text(without_rmdir, encoding="utf-8")
            self.assertTrue(any('Dir.rmdir("data")' in err for err in check_tap.check_formula(formula)))
            self.assertEqual(
                check_tap.check_formula(formula, bundled_data_formulae=check_tap.BUNDLED_DATA_FORMULAE - {"matlab-shell"}),
                [],
            )
            missing_assertion = without_rmdir.replace('    refute_predicate libexec/"data", :symlink?\n', "")
            formula.write_text(missing_assertion, encoding="utf-8")
            errors = check_tap.check_formula(
                formula, bundled_data_formulae=check_tap.BUNDLED_DATA_FORMULAE - {"matlab-shell"}
            )
            self.assertTrue(any("data symlink assertion" in err for err in errors))

if __name__ == "__main__":
    unittest.main()
