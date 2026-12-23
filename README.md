# Supreme Court Filing Scrutiny: Open-Source Formal Rules

This repository takes five real rules that India's Supreme Court Registry uses to check Special Leave Petitions and turns them into **auditable, machine-checked code**.

It is maintained by the team behind [Nyave](https://nyave.in), a deterministic pre-filing verification platform for Special Leave Petitions in the Supreme Court of India.

Nyave was founded by [Vaibhav Aggarwal](https://www.linkedin.com/in/aggarwal-vaibhav/), a litigant who filed two Special Leave Petitions that came back with returnable defects.

[Website](https://nyave.in) · [Nyave on LinkedIn](https://www.linkedin.com/company/145022045) · [Vaibhav on LinkedIn](https://www.linkedin.com/in/aggarwal-vaibhav/)

Cite this work: [10.5281/zenodo.25565621](https://doi.org/10.5281/zenodo.25565621)

---

## Why we built this

At India's Supreme Court, filing defects are usually found *after* a lawyer submits the petition. AI models can give an answer without showing how they reached it.

We wanted the opposite: rules that anyone can read, run on their own computer, and challenge.

## What it actually caught

Translating a rule into a strict proof checker forces every hidden assumption into the open. While formalising the **custody-certificate rule**, we caught a real inconsistency in our own version of it: the rule's activation logic treated *bail-cancellation* matters as custody-indicating, while its category list left them out.

## The five rules included

| What the rule checks | Official rule anchor |
|---|---|
| Vernacular documents without a translation or exemption application | SC Rules 2013, Order VIII Rule 2; Circular F.No. 02/Judl/2025, Annexure C Item 5 |
| Custody certificate (surrender proof) | Order XXII Rule 5; Registry Modified Check List, Item 18 |
| Advocate-on-Record checklist | Circular F.No. 02/Judl/2025, Annexure D; Order IV Rule 7 |
| Vakalatnama execution, signature, and stamp | Order IV Rule 7; Registry Modified Check List, Item 8(i) |
| Condonation of delay application (time-barred filings) | Limitation Act 1963, s. 5; Order XXI Rule 1 / XXII Rule 1; Annexure C Item 13 |

Each rule is linked to one real, public Supreme Court defect sheet in [`exhibits/`](exhibits/), and official rule excerpts are stored in [`sources/`](sources/), with their SHA-256 prefixes in [`SOURCES.md`](SOURCES.md). Section 5 of the Limitation Act is paraphrased.

## Why we wrote each rule twice

- **Catala (`encoding/`):** A programming language built specifically for law. The rule sits right beside the code, quoted or paraphrased, so a lawyer can compare the two.
- **Lean 4 (`lean_slice/`):** A strict proof checker. We state properties the rules must obey (for example, that the delay rule never flags a petition filed within time), and Lean checks every step mathematically.

Every time the repository updates, GitHub Actions automatically rebuilds both versions from scratch and checks that the Lean proofs use no shortcuts (`sorry`, `native_decide`, or axioms outside a short permitted list).

## What this proves, and what it doesn't

- **It proves:** The five-rule formal model satisfies the properties we declared for it, reproducibly and with no skipped proof steps. It is not a claim that no contradiction of any kind exists.
- **It does not prove:** anything about Nyave's production system, or that a court will always read a rule the same way. A proof checks the consequences of a model; lawyers still decide whether the model reflects the law correctly.
- **Known limits (detailed in [`RESULTS.md`](RESULTS.md)):**
  - The Catala and Lean 4 versions were ported by hand and reviewed, not mechanically checked against each other in CI.
  - Calendar-year gates, custody categories, the surrender entry, and severity levels come from the maintainers' specification, not from quoted legal text. Some legal paths are simplified.
  - The recorded comparison against 11 real filings (55 verdict pairs: 49 agreed, 6 diverged where production stayed more conservative) is private and not included here. This comparison is evidence, not proof.

## How to verify it yourself (technical details)

- **Lean 4 proof check:** `lake build` inside `lean_slice/` (pinned in `lean-toolchain`: `leanprover/lean4:v4.36.0`).
  - 29 declared theorems audited in [`lean_slice/axiom_audit.txt`](lean_slice/axiom_audit.txt): 14 substantive invariants, 6 design facts, 4 structural facts, 5 definitional records.
  - 28 theorems use `[propext]` only; 1 uses zero axioms. Zero `sorry`, zero `native_decide`, zero `Classical.choice`.
- **Catala tests:** `clerk test` inside `encoding/` (Catala 1.3.2).
- **CI:** Every push runs both checks from a clean checkout and fails if the axiom audit drifts.

## Corrections

If the law allows a path that these rules do not cover, please open an issue. We will add it, test it and prove it again.

## Licence

This repository's encodings, proofs, and documentation are licensed under **Apache-2.0** (see [`LICENSE`](LICENSE)). Official excerpts from the Supreme Court of India and Government of India under `sources/` are not covered by the repository licence.
