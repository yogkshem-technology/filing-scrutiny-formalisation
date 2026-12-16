# Formalising Supreme Court of India filing scrutiny — a five-rule slice

Machine-checked formalisations of five rules of Supreme Court of India
filing scrutiny — the requirements the Registry checks a Special Leave
Petition against before registration — encoded twice:

- in **Catala** (`encoding/`), the programming language built for
  faithfully encoding law, where each rule's statutory text sits beside
  the code that implements it and the default-with-exceptions structure
  mirrors legal drafting;
- in **Lean 4** (`lean_slice/`), where the encoding's obligations are
  stated as theorems and checked by the proof kernel.

## Scope — read this first

> The proofs in this work cover the encoded slice of rules only. They do
> not cover the full rule base, and they are proofs about the formal
> model — not about any production system. The agreement testing against
> recorded outputs is evidence, not proof.

Consistency here means consistency with respect to the declared
constraint set and default-logic conflict-freedom — not "no contradiction
of any kind exists."

## The five rules

| Rule | Anchor |
|---|---|
| Vernacular documents without translation or exemption application | Supreme Court Rules 2013, Order VIII Rule 2; Circular F.No. 02/Judl/2025, Annexure C Item 5 |
| Custody certificate (surrender proof) | Order XXII Rule 5; the Registry's Modified Check List, Item 18 |
| Advocate-on-Record checklist | Circular F.No. 02/Judl/2025, Annexure D; Order IV Rule 7 |
| Vakalatnama execution, signature and stamp | Order IV Rule 7; the Registry's Modified Check List, Item 8(i) |
| Condonation of delay application (time-barred filings) | Limitation Act 1963, Section 5; Order XXI Rule 1 / Order XXII Rule 1; Annexure C Item 13 |

## What is proven

The Lean development is constructive throughout — no theorem uses
Classical.choice — and the proof set is tiered honestly:

- **Substantive invariants (14 theorems)** — the claims that carry
  content: the promote discipline on the vernacular rule's outcome axis
  (only the zero-compliance reading establishes a finding, and it
  always does when fired); activation correctness for the custody rule — a fired
  finding implies every layer held; an out-of-domain filing never fires
  (the category counterexample); and within the domain the
  custody-status layer alone suppresses (the custody-status
  counterexample with its companion fact); a never-silently-dropped
  guarantee when the case category
  cannot be established; commencement soundness per gated rule; and
  the condonation rule's three-way limitation behaviour (suppress /
  establish / refer).
- **Recorded design facts (6 theorems)** — statements true by
  construction or by one-line corollary (the vernacular rule's constant
  consequence value; the predecessor items' era defined as a
  complement; the custody companion fact; the two consequence-band
  lookups for established findings — FLAG and RETURN, stated as
  recorded design; the never-promote corollary), recorded as theorems
  so the design is kernel-visible, counted separately because they
  record rather than constrain.
- **Structural facts** — disjointness over a declared partition (the
  specification's claim that each defect row belongs to exactly one
  rule's domain) and its conjunction.
- **Definitional records** — totality/determinism statements, true of
  any function; recorded, excluded from the counts above.

The theorems are universally quantified statements; some quantify over
stated sub-families (schemas) — the category counterexample fixes the
case category, the custody-status counterexample fixes the category and
the surrender entry, and the vakalatnama one-flag statement ranges over
filing years for its three defect forms. Quality gates enforced in CI:
kernel-checked build from a clean checkout, zero `sorry`, no
`native_decide`, and an axiom audit of every declared theorem — CI fails if any theorem
is missing from the audit, if any theorem uses an axiom beyond propext
and Quot.sound, or if the staged profile
(`lean_slice/axiom_audit.txt`) differs from the freshly generated one.
The staged profile: twenty-eight theorems depend on propext alone; one
depends on no axioms.

### What Lean proves — and what it does not

The kernel certifies the theorems about the model. The model's fidelity
to the law rests on the cited-source method: every encoded value that
quotes a provision traces to it (see `SOURCES.md`), quoted beside the
code and reviewed against the shipped excerpts; values that do not
quote a provision — the calendar-year gates, the custody category list,
the surrender entry, the consequence bands — come from the maintainers'
specification and validation records, not included in this repository.
A proof cannot substitute for that review; it makes the reviewed
reading's consequences exact.

## Exhibits

Each rule links one public Supreme Court of India defect sheet — the
Registry's own published scrutiny record — exhibiting the defect the
rule encodes, identified by diary number only; each was verified
against the Court's records as of 16 December 2026. See
`exhibits/README.md`.

## License

The repository's own content — the encodings, proofs and documents — is
licensed under Apache-2.0 (see `LICENSE`). The excerpted legal texts
under `sources/` are official works of the Supreme Court of India /
Government of India and are not covered by the repository license.

## Corrections

These rules are encoded from the Supreme Court Rules 2013, the
Registry's published check lists, and the Registry's circulars, each encoding citing its
source. If the law provides a path not encoded here, tell us — it will be
added, tested, and re-proven.

## Building

Catala: `clerk test` in `encoding/` (Catala 1.3.2 — CI uses the vendor image pinned to that version). Lean: `lake build` in
`lean_slice/` (toolchain pinned in `lean-toolchain`). CI runs both from a
clean checkout.

---

Maintained by the team behind **Nyave**, a deterministic pre-filing
verification platform for Supreme Court of India Special Leave Petition
filings, as part of its rule-base formalisation work.
