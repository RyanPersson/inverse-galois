# Adding evidence

Start with a concrete mathematical statement and a stable source. Record the base field, exact group, hypotheses, quantifiers and conclusion. Use the theorem or example number when available. Preserve the history of a conditional result when it is later superseded.

## Evidence

The catalogue answers ordinary realizability over ℚ. Evidence has three separate dimensions.

| Field | Interpretation |
| --- | --- |
| `math` | `established` means a result in the established literature, including a classical result found via a survey. `reported` flags a claim still awaiting review here, including recent preprints and announcements. `conditional` means that a stated unproved hypothesis is needed. These are editorial assessments. |
| `lean` | A checked declaration in the [atlas library](docs/lean.md), one of the external labels below, or `untracked` when no proof is indexed for the statement. |
| `computation` | `unchecked` means no separate computation indexed. `local-factorizations` refers to [the M₂₃ checks](tests/check_gap.py). `sl17-arithmetic` refers to the [degree-18 resolvent, root and ramification checks](tests/check_sl17.gp) for the [lifting argument](docs/sl2-17.md). `hecke-83` records [Hecke and finite-field checks](tests/check_hecke.gp) for [PSL₂(729)](docs/hecke.md#level-83). |

For each external label, `lean_source` identifies the proof reference. Record the revision, precise hypotheses and verification limits in the [external review](docs/lean-review.md).

- `external` means we built the external proof and checked the relevant declaration's axioms.
- `external-source` means we inspected the theorem statement, its proof at the endpoint and the upstream audit without rebuilding the project.
- `external-partial` means we rebuilt specific steps. Read the statement for the missing mathematical inputs.

The reference's `publication` field records the source type separately. A repository can contain a checked theorem while its result still carries the literature label `reported`. In a query the best matching **ordinary** status wins, in the order established, reported, conditional, unknown. All matches remain visible. The properties of different rows must be read separately. For instance an established ordinary result and a reported regular result leave regularity at the reported level.

The `properties` list can additionally indicate regularity, a totally real witness, a polynomial over ℚ, a ramification restriction or an infinite independent family. Flags record selected conclusions and are not exhaustive. The statement and source specify the precise restrictions. An omitted property carries no negative inference.

## Conventions

- Use `PSL d q`, `PSU d q`, `SL d q`, `PSp d q`, `Omega d q`, `POmega+ d q` and `POmega- d q`. The dimension is the natural module dimension. For unitary groups the defining involution acts on the field of size q². The CLI takes q.
- Write q as an integer or as `p^f` with prime p and positive f. For a degree-n extension of a field of size pᵃ enter `p^(a*n)` with the exponent already evaluated, for example `3^6` for a cubic extension of the nine-element field.
- Use the keys in [families.json](data/families.json) and [sporadic.json](data/sporadic.json). `Sz 8` means a Suzuki group of Lie type. `Suz` is sporadic. `Tits` denotes ²F₄(2)′. The parser accepts some nonsimple small parameters for lookups. See [groups.py](atlaslib/groups.py) for ranges and exceptional isomorphisms.
- Equal orders never establish isomorphism. Use the exact group and record any alias. Projective and nonprojective groups, the two orthogonal signs, and the rings ℤ/pᵐℤ and 𝔽 of size pᵐ must be distinguished.

## Source files and matching

[The JSON Schema](data/schema.json) uses draft 2020-12. It validates one object obtained by loading the six other JSON files in `data/`, keyed by filename stem. The [validator](atlaslib/verify.py) also checks references, unique identifiers, allowed parameters, residue ranges and the historical list. It does not check the mathematical truth of a citation.

1. Add an author, title, HTTPS URL and publication category to [references.json](data/references.json).
2. Add a row to [results.json](data/results.json). Use a new stable `id`, one primary `source`, a `locator`, and optional `see_also`. For the timeline, `date` is the cited posting or event date. Put a new family in the family index first.
3. Choose one of the two forms below. If a result needs conditions the matcher cannot express, keep it as context until there is a tested implementation.
4. For changed boundaries, add a passing and a failing example in [tests/test_atlas.py](tests/test_atlas.py). Update [the survey](STATUS.md) and the review date in [snapshot.json](data/snapshot.json) as appropriate. Preserve the historical list as a baseline.
5. Regenerate the dashboard and run [the checks](README.md#check-the-work). Edit [the template](dashboard/template.html) or the data and commit the generated file with them.

### Pointwise rules

The following condition represents part of the cube result.

```json
{
  "d": 2,
  "f": 3,
  "p": {"min": 3, "mod": 13, "residues": [2, 3, 4, 6, 7, 9, 10, 11]}
}
```

Place the object in `when`. The family and all fields must match. An integer tests equality. An array tests membership. Bounds are inclusive, `multiple` tests divisibility, and `mod` takes exactly one of `residues` or `except`. For a prime parameter, `nonresidue` requires at least one listed integer to have Kronecker symbol −1. A symbol of zero fails. Split alternatives into separate rows. An empty condition covers the entire family.

The [matcher](atlaslib/catalog.py) follows listed isomorphisms, solvable subclasses and the central quotient from SL to PSL. It records the reason in `via`. A quotient route transfers only the ordinary conclusion in `conclusions`. The source's original `properties` stay attached to the source group. The matcher does not infer realizability for arbitrary subgroups, extensions, or a group named only as one of several possible images.

### Quantified context

For a theorem giving infinitely many degrees for each prime, store

```json
[
  {"bind": "p", "kind": "forall"},
  {"bind": "f", "kind": "infinitely-many"}
]
```

Place this array in `quantifiers`. It records the variable order. The statement supplies domains, dependencies, hypotheses and any image alternatives. These records appear in family results only and never settle an individual lookup. A dimension filter narrows pointwise matches while retaining family context.

## Keeping the public history clean

Use `.local/` or `docs/local/` for downloads and working notes, `external/` for third-party checkouts and `.venv/` for Python. Lake uses `.lake/`. Keep credentials outside the checkout. [The ignore list](.gitignore) helps with common filenames but cannot protect a key pasted into a tracked file. Check `git status --short`, `git diff --cached --check` and the staged content before publishing. Store links and reproducible checks in place of third-party PDFs.
