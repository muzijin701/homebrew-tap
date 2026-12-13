"""Check Formula metadata and README language links without network access."""

import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
# Permanent checks enforced for every formula, including after removing bundled data/.
REQUIRED_LINES = {
    "desc": r'desc[ \t]+"[^"\n]+"',
    "homepage": r'homepage[ \t]+"[^"\n]+"',
    "version": r'version[ \t]+"[^"\n]+"',
    "license": r'license[ \t]+(?:"[^"\n]+"|:cannot_represent)',
    "version CLI test": r'assert_match version\.to_s, shell_output\("#\{bin\}/[^"\n]+ --version"\)',
    "paths CLI test": r'assert_match "\.[^"\n]+", shell_output\("#\{bin\}/[^"\n]+ --paths"\)',
    "data existence assertion": r'refute_predicate libexec/"data", :exist\?',
    "data symlink assertion": r'refute_predicate libexec/"data", :symlink\?',
    "def caveats": r"def caveats",
}
README_LINKS = {
    "README.md": "[English](README.en.md)",
    "README.en.md": "[简体中文](README.md)",
}


def check_formula(formula):
    errors = []
    source = formula.read_text(encoding="utf-8")
    for label, pattern in REQUIRED_LINES.items():
        if not re.search(rf"^[ \t]*{pattern}[ \t]*$", source, re.MULTILINE):
            errors.append(f"{formula.name}: missing or invalid {label}")
    if re.search(r'Dir\.rmdir\("data"\)', source):
        errors.append(f'{formula.name}: obsolete Dir.rmdir("data") cleanup should be removed')

    hashes = re.findall(r"^[ \t]*sha256\b([^\n]*)", source, re.MULTILINE)
    if not hashes or any(not re.fullmatch(r'"[0-9a-f]{64}"', value.strip()) for value in hashes):
        errors.append(f"{formula.name}: expected 64-character lowercase sha256 values")
    return errors


def main():
    errors = []
    formulas = sorted((ROOT / "Formula").glob("*.rb"))
    if not formulas:
        errors.append("Formula/: no Ruby formulae found")

    for formula in formulas:
        errors.extend(check_formula(formula))

    for name, link in README_LINKS.items():
        readme = ROOT / name
        expected = ["# homebrew-tap", "", link]
        if not readme.is_file() or readme.read_text(encoding="utf-8").splitlines()[:3] != expected:
            errors.append(f"{name}: expected {link} directly below the title with a blank line")

    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1

    print(f"OK: {len(formulas)} formulae and both README language links")
    return 0


if __name__ == "__main__":
    sys.exit(main())
