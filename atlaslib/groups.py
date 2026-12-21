"""Parse notation, normalize p^f and compute orders without a CAS."""

from dataclasses import dataclass
from itertools import count
from math import factorial, gcd, isqrt, prod


def prime_power(q):
    """Trial division suffices up to the input limit. Accept expanded powers of small p."""
    if q < 2:
        raise ValueError("q must be a prime power with positive exponent")
    for p in range(2, min(isqrt(q), 10_000_000) + 1):
        if q % p == 0:
            f = 0
            while q % p == 0:
                q //= p
                f += 1
            if q != 1:
                raise ValueError("q must be a prime power")
            return p, f
    if q > 10**14:
        raise ValueError("use p^f notation for large fields (prime p ≤ 10^14)")
    return q, 1


def field(s):
    base, power, degree = s.partition("^")
    p, f = prime_power(int(base))
    if power:
        if f != 1:
            raise ValueError("p in p^f must be prime")
        f = int(degree)
    if not 1 <= f <= 4096:
        raise ValueError("use 1 ≤ f ≤ 4096")
    return p, f


def order(k, d, q):
    if k in ("A", "S", "2.A"):
        return factorial(d) // (2 if k == "A" and d > 1 else 1)
    if k == "Tits":
        return 17971200
    if k in ("SL", "PSL", "PSU"):
        sign = -1 if k == "PSU" else 1
        sl = q ** (d * (d - 1) // 2) * prod(q**i - sign**i for i in range(2, d + 1))
        return sl if k == "SL" else sl // gcd(d, q - sign)
    if k in ("PSp", "Omega"):
        r = d // 2
        return q ** (r * r) * prod(q ** (2 * i) - 1 for i in range(1, r + 1)) // gcd(2, q - 1)
    if k in ("POmega+", "POmega-"):
        r = d // 2
        a = q**r - (1 if k.endswith("+") else -1)
        return q ** (r * (r - 1)) * a * prod(q ** (2 * i) - 1 for i in range(1, r)) // gcd(4, a)
    if k == "Sz":
        return q**2 * (q**2 + 1) * (q - 1)
    if k == "Ree":
        return q**3 * (q**3 + 1) * (q - 1)
    if k == "2F4":
        return q**12 * (q**6 + 1) * (q**4 - 1) * (q**3 + 1) * (q - 1)
    if k == "3D4":
        return q**12 * (q**8 + q**4 + 1) * (q**6 - 1) * (q**2 - 1)
    if k in ("E6", "2E6"):
        sign = 1 if k == "E6" else -1
        return q**36 * prod(q**i - sign**i for i in (2, 5, 6, 8, 9, 12)) // gcd(3, q - sign)
    degrees = {
        "G2": (2, 6),
        "F4": (2, 6, 8, 12),
        "E7": (2, 6, 8, 10, 12, 14, 18),
        "E8": (2, 8, 12, 14, 18, 20, 24, 30),
    }
    if k in degrees:
        exponents = degrees[k]
        numerator = q ** sum(i - 1 for i in exponents) * prod(q**i - 1 for i in exponents)
        return numerator // gcd(2, q - 1) if k == "E7" else numerator
    return None


@dataclass(frozen=True)
class Group:
    key: str
    family: str
    size: int | None = None
    d: int | None = None
    p: int | None = None
    f: int | None = None

    @property
    def q(self):
        return self.p**self.f if self.p else None

    @property
    def params(self):
        return {
            "d": self.d,
            "p": self.p,
            "f": self.f,
            "q": self.q,
            "name": self.key,
            "order": self.size,
        }


def parse(query, families, sporadic):
    words = query.split()
    if not words:
        raise ValueError("supply a family or group")
    names = {s.lower(): s for s in [*families, *sporadic]}
    names.update(suzuki="Sz", **{"2b2": "Sz", "2g2": "Ree", "fi24′": "Fi24'"})
    k = names.get(words[0].lower())
    args = words[1:]
    if k in sporadic and not args:
        return Group(k, "sporadic", sporadic[k])
    if k not in families or k == "sporadic":
        raise ValueError("unknown group, use a family name or a sporadic identifier such as M23")
    kind = families[k]["kind"]
    dim = kind in ("degree", "classical", "linear")
    has_q = kind in ("classical", "linear", "exceptional")
    if len(args) != dim + has_q:
        raise ValueError("expected " + k + " d" * dim + " q" * has_q)
    d = int(args[0]) if dim else None
    p, f = field(args[-1]) if has_q else (None, None)
    q = p**f if p else None
    minimum = {
        "PSL": 2,
        "SL": 2,
        "PSU": 3,
        "PSp": 4,
        "Omega": 5,
        "POmega+": 8,
        "POmega-": 8,
        "2.A": 4,
    }.get(k, 1)
    if dim and not minimum <= d <= 1024:
        raise ValueError(f"{k} requires {minimum} ≤ d ≤ 1024")
    if k in ("Omega", "POmega+", "POmega-", "PSp") and d % 2 != int(k == "Omega"):
        raise ValueError(f"wrong parity for the dimension of {k}")
    if k in ("Sz", "Ree", "2F4") and (p != (3 if k == "Ree" else 2) or f % 2 == 0 or f < 3):
        raise ValueError("use the defining characteristic and an odd exponent ≥ 3, or select Tits")
    if q and (d**2 if d else (5 if k == "Sz" else 130)) * q.bit_length() > 14000:
        raise ValueError("requested order exceeds the display limit")
    key = " ".join(str(x) for x in (k, d, q) if x is not None)
    return Group(key, k, order(k, d, q), d, p, f)


# Listed by isomorphism, never by equality of orders.
ISOMORPHISMS = (
    ("PSL 2 2", "SL 2 2", "S 3"),
    ("PSL 2 3", "A 4"),
    ("SL 2 3", "2.A 4"),
    ("PSL 2 4", "PSL 2 5", "A 5"),
    ("SL 2 5", "2.A 5"),
    ("PSL 2 7", "PSL 3 2"),
    ("PSL 2 9", "A 6"),
    ("SL 2 9", "2.A 6"),
    ("PSL 4 2", "A 8"),
    ("PSp 4 2", "S 6"),
    ("PSU 4 2", "PSp 4 3"),
)


def equivalents(g):
    for keys in ISOMORPHISMS:
        if g.key in keys:
            yield from keys
    field_arg = f"{g.p}^{g.f}" if g.q and g.q > 10**14 else g.q
    if g.family in ("SL", "PSL") and gcd(g.d, g.q - 1) == 1:
        other = "SL" if g.family == "PSL" else "PSL"
        yield f"{other} {g.d} {field_arg}"
    if g.family == "Omega" and (g.p == 2 or g.d == 5):
        yield f"PSp {g.d - 1} {field_arg}"
    if g.family == "PSp" and (g.p == 2 or g.d == 4):
        yield f"Omega {g.d + 1} {field_arg}"


SIMPLE_BOUND = 10**9


def simple_keys(bound):
    """Candidates for nonsporadic simple groups through the audited order bound.

    Atlas.simple adds the sporadics and filters by actual group order.
    tests/check_gap.py compares the result to GAP, including names and aliases.
    """
    if not 1 <= bound <= SIMPLE_BOUND:
        raise ValueError(f"the audited nonabelian simple list stops at {SIMPLE_BOUND}")
    yield from (f"A {d}" for d in range(5, 13))
    for q in count(7):
        if q * (q**2 - 1) > 2 * bound:
            break
        if q == 9:
            continue
        try:
            prime_power(q)
        except ValueError:
            continue
        yield f"PSL 2 {q}"
    for name, fields in {
        "PSL 3": [3, 4, 5, 7, 8, 9, 11, 13],
        "PSL 4": [3, 4],
        "PSL 5": [2],
        "PSU 3": [3, 4, 5, 7, 8, 9, 11, 13],
        "PSU 4": [3],
        "PSU 5": [2],
        "PSp 4": [3, 4, 5, 7],
        "PSp 6": [2],
        "POmega+ 8": [2],
        "POmega- 8": [2],
        "3D4": [2],
        "G2": [3, 4],
        "Sz": [8, 32],
    }.items():
        for q in fields:
            yield f"{name} {q}"
    yield "Tits"
