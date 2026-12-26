"""A formula is taken over only if it downloads exactly the archives of its release."""

import hashlib
import re
import tempfile
import unittest
from pathlib import Path

from fetch_formula import ROOT, archives, check_archives

FORMULA = (ROOT / "Formula/grapharch.rb").read_text(encoding="utf-8")
TAG = re.search(r"/download/(v[0-9.]+)/", FORMULA).group(1)


class FetchFormulaTests(unittest.TestCase):
    def test_every_committed_formula_is_accepted(self):
        for path in sorted((ROOT / "Formula").glob("*.rb")):
            formula = path.read_text(encoding="utf-8")
            tag = re.search(r"/download/(v[0-9.]+)/", formula).group(1)
            with self.subTest(path.stem):
                self.assertEqual(len(archives(formula, path.stem, tag)), 3)

    def test_other_downloads_are_refused(self):
        url = re.search(r'^ *url "[^"]*"$', FORMULA, re.M).group(0)
        for changed in (
            FORMULA.replace("EKGF/grapharch", "someone/grapharch", 1),
            FORMULA.replace(TAG, "v0.0.0", 1),
            FORMULA.replace("aarch64-apple-darwin", "x86_64-apple-darwin"),
            FORMULA.replace(url, "", 1),
            FORMULA.replace(url, f'{url}\n      url "https://example.org/x.zip"', 1),
        ):
            self.assertNotEqual(changed, FORMULA)
            with self.assertRaisesRegex(ValueError, "must download exactly"):
                archives(changed, "grapharch", TAG)

    def test_an_archive_with_another_checksum_is_refused(self):
        with tempfile.TemporaryDirectory() as temporary:
            directory = Path(temporary)
            (directory / "a.zip").write_bytes(b"archive")
            check_archives(directory, {"a.zip": hashlib.sha256(b"archive").hexdigest()})
            with self.assertRaisesRegex(ValueError, "SHA-256"):
                check_archives(directory, {"a.zip": "0" * 64})


if __name__ == "__main__":
    unittest.main()
