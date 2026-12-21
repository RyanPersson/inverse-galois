import os
import shutil
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory

from tests.check_sl17 import CHECK, PASS, power_traces, run_gp


class TestTrace(unittest.TestCase):
    def test_power_traces(self):
        # (x - 2)(x + 3)(x - 5) = x³ - 4x² - 11x + 30
        self.assertEqual(power_traces([30, -11, -4, 1]), [3, 4, 38])
        with self.assertRaises(ValueError):
            power_traces([-1, 2])


@unittest.skipUnless(shutil.which(os.environ.get("GP", "gp")), "requires PARI/GP")
class TestArithmetic(unittest.TestCase):
    def test_hecke(self):
        marker = "PASS: Hecke arithmetic checks"
        self.assertIn(marker, run_gp(CHECK.with_name("check_hecke.gp"), marker))

    def test_certificate(self):
        self.assertIn(PASS, run_gp())

    def test_wrong_labelling(self):
        # The same roots in the wrong order pass Hensel lifting but fail reconstruction.
        original = CHECK.read_text()
        swapped = original.replace("17867,134652", "134652,17867", 1)
        self.assertNotEqual(original, swapped)
        with TemporaryDirectory() as tmp:
            path = Path(tmp, "swapped.gp")
            path.write_text(swapped)
            with self.assertRaisesRegex(ValueError, "factor exceeds height bound"):
                run_gp(path)
