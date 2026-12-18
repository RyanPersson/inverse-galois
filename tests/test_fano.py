"""Finite example for docs/tensors.md. No implication for a Galois realization."""

from itertools import permutations
from unittest import TestCase

# Nonzero vectors of F₂³ as three-bit integers. Addition is XOR.
POINTS = range(1, 8)
LINES = {frozenset((a, b, a ^ b)) for a, b in permutations(POINTS, 2)}


def gl3():
    """Each ordered basis is the image of the standard basis."""
    for a, b, c in permutations(POINTS, 3):
        if a ^ b != c:
            yield (0, a, b, a ^ b, c, a ^ c, b ^ c, a ^ b ^ c)


def marks(*generators):
    points = sum(all(g[x] == x for g in generators) for x in POINTS)
    lines = sum(all({g[x] for x in line} == line for g in generators) for line in LINES)
    return points, lines


class TestFano(TestCase):
    def test_marks(self):
        group = list(gl3())
        self.assertEqual(len(set(group)), 168)
        self.assertEqual(marks(), (7, 7))
        for g in group:
            points, lines = marks(g)
            self.assertEqual(points, lines)
        # Add y, respectively z, to x in the coordinates (x,y,z).
        s = tuple(v ^ ((v >> 1) & 1) for v in range(8))
        t = tuple(v ^ (v >> 2) for v in range(8))
        self.assertIn(s, group)
        self.assertIn(t, group)
        self.assertEqual(marks(s, t), (1, 3))
