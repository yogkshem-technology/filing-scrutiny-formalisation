# Results note

## Scope

The proofs in this work cover the encoded slice of rules only. They do
not cover the full rule base, and they are proofs about the formal
model — not about any production system. The agreement testing against
recorded outputs is evidence, not proof. Consistency here means
consistency with respect to the declared constraint set and
default-logic conflict-freedom — not "no contradiction of any kind
exists."

## What was proven

The development is constructive throughout — no theorem uses
Classical.choice. The proof set, tiered honestly:

- **Substantive invariants (14 theorems)** — the promote discipline on
  the vernacular rule's outcome axis (only the zero-compliance reading
  establishes a finding, and it always does when fired — two theorems),
  activation correctness for the custody-certificate rule (a fired
  finding implies every layer held; an out-of-domain filing never
  fires; within the domain the custody-status layer alone suppresses —
  three theorems), the never-silently-dropped guarantee where the case
  category cannot be established, commencement soundness per gated rule
  (four theorems), the condonation rule's three-way limitation
  behaviour (three theorems), and the one-flag statement for the
  vakalatnama rule.
- **Recorded design facts (6 theorems)** — the vernacular rule's
  constant consequence value; the era-complement statement (the
  predecessor items' era is defined as the complement of the current
  rule's — no predecessor item is modelled); the custody companion fact
  (the custody-status counterexample's category is in-domain); the two
  consequence-band lookups — an established custody-checklist-family
  finding reports FLAG or FLAG (HIGH), an established condonation
  finding reports RETURN — stated as recorded design, not constraint;
  and the never-promote corollary. The commencement theorems (counted
  substantive) prove the model respects its enforcement-practice gates
  (see limitation 7).
- **Structural facts (4 theorems)** — disjointness over a declared
  partition (the specification's claim that each defect row belongs to
  exactly one rule's domain) and its conjunction; short by nature.
- **Definitional records** — five totality/determinism statements, true
  of any function; recorded, excluded from the counts above.

The theorems are universally quantified statements; some quantify over
stated sub-families (schemas) rather than the whole input space — the
category counterexample fixes the case category, the custody-status
counterexample fixes the category and the surrender entry, and the
vakalatnama one-flag statement quantifies over filing years for its
three defect forms. Axiom audit (the measured profile,
staged at `lean_slice/axiom_audit.txt`): twenty-eight theorems depend
on propext alone; one depends on no axioms — within, and below, the
propext / Classical.choice / Quot.sound base. Zero `sorry`; no
`native_decide`; CI builds from a clean checkout.

## Comparison against recorded outputs

The formal model was compared with recorded scrutiny outputs on eleven
filings, five rules on each (55 verdict pairs). Those filings are not
named and are not in this repository; they are a subset of a larger
private set. 49 pairs agreed and 6 diverged.

The six divergences form one family, sitting on the model's declared
boundary: in each, the production detection was itself unresolved, the
model's inputs presuppose detection resolved, and the production
system's caution behaviour — engineering, not law, and outside this
model by design — decides the final routing. On every divergent pair
the production system is more conservative than the formal model, never
less; the consequence band agrees on all six.

The comparison also surfaced an inconsistency the encoding made
visible: the custody rule's category domain and its activation logic
disagree for bail-cancellation matters (the activation logic treats
them as custody-indicating; the category domain does not include them).
It is tracked for a drafting decision in the maintainers'
specification.

## Limitations

1. **What the kernel certifies.** The kernel certifies the theorems
   about the model, not that the model matches the legal texts. The
   calendar-year gates, the custody category list, the proforma's
   surrender entry, and the consequence bands are not quoted
   provisions: they come from the maintainers' specification and
   validation records, not included in this repository. Where a quoted
   provision and the code differ, the code is what was proved.
2. **Slice scope.** Five rules. The encodings refer in passing to
   neighbouring rule domains — pagination, scan quality, a second
   custody-certificate row code, and the pre-2025 predecessor items —
   none of which is encoded here; the references exist only to state
   boundaries.
3. **Recorded-output testing.** The comparison reads recorded outputs,
   not live runs.
4. **Typed-facts boundary.** Document reading, detection and the
   production system's caution behaviour are presupposed or excluded;
   the model covers the composition of commencement, activation and
   verdict logic.
5. **Consistency scoping.** Declared-constraint consistency only, as
   stated above.
6. **The comparison is not in the repository.** The filings, the
   recorded outputs, the fact transcriptions and the comparison runner
   are all private; the paragraph above is a report, not a
   reproducible artifact of this repository.
7. **Commencement is a calendar year.** The encoded gates use calendar
   years drawn from the maintainers' validation records of Registry
   enforcement practice; they are not the provisions' own commencement
   dates (the 2025 circular, for instance, took effect on 21 January
   2025, not at a year boundary).
8. **The two encodings are not checked against each other by CI.** The
   Catala and Lean encodings were ported by hand and reviewed; CI
   checks each on its own, and nothing mechanical proves them
   equivalent.
9. **Simplified custody paths.** The custody encoding does not model
   the Rule's exemption-from-surrender application path or the
   insufficiency of mere jail attestation of vakalatnama signatures
   (both are in the Rule's text, excerpted in `sources/`), and its
   category domain question for bail-cancellation matters is the
   inconsistency reported above.
10. **Condonation compliance is one boolean.** The checklist item has
    four parts (the application, the number of days of delay it must
    mention, its affidavit, and the court fee); the encoding collapses
    presence to a single fact and models none of the parts separately.
11. **Fact granularity.** The number of days of delay is not a fact of
    the model (see 10); Order VIII Rule 2's Explanation — a document
    partly in another language — has no corresponding fact; and the
    defect inputs are single-valued enumerations, so a filing carrying
    two sub-defects of one rule at once is unrepresentable — "one flag
    per filing" holds by input construction, not by aggregation logic.
12. **Tests and exhibits are illustrative.** The Catala test scopes are
    the authors' examples of the model's behaviour, not external
    evidence; the exhibits are public records cited by diary number,
    not inputs to any computation in this repository.
