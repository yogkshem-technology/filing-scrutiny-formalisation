/-
Vernacular documents without translation or exemption application — the
Lean port of the Catala encoding.

Statutory anchors: Supreme Court Rules, 2013, Order VIII Rule 2; Circular
F.No. 02/Judl/2025 (effective 21 January 2025), Annexure C, Item 5. The
item admits two compliance paths: a certified English translation on the
index, or an exemption application with affidavit and court fee.

Obligations: the promote discipline on the outcome axis and
commencement soundness are proven invariants; the consequence value is
constant by construction and its theorem records that design fact;
determinism is recorded definitionally.
-/
import FormalSlice.Types

namespace FormalSlice.VernacularTranslation

open FormalSlice

inductive GateCondition where
  | noVernacularContent | translationFiled | exemptionComplete | zeroCompliance | exemptionIncomplete | presenceUnresolved
deriving DecidableEq, Repr

structure Facts where
  diaryYear : Int
  vernacular : Bool
  determinable : Bool
  translation : Bool
  otIa : Bool
  otAff : Bool
  otFee : Bool

/-- Commencement gate: the encoded enforcement-practice year (see the era_soundness theorem's note). -/
def suppressedByEra (f : Facts) : Bool := decide (f.diaryYear < 2025)

/-- The either/or evaluation of the record, in the specification's priority order. -/
def gate (f : Facts) : GateCondition :=
  if !f.vernacular then .noVernacularContent
  else if !f.determinable then .presenceUnresolved
  else if f.translation then .translationFiled
  else if f.otIa && f.otAff && f.otFee then .exemptionComplete
  else if f.otIa then .exemptionIncomplete
  else .zeroCompliance

def fires (f : Facts) : Bool :=
  !suppressedByEra f &&
    (gate f == .zeroCompliance || gate f == .exemptionIncomplete || gate f == .presenceUnresolved)

def outcome (f : Facts) : Outcome :=
  if fires f then
    match gate f with
    | .zeroCompliance => .findingOutcome
    | _ => .verifyOutcome
  else .notFired

def consequenceLevel (_ : Facts) : Consequence := .cVerify

/-- Recorded design fact: this rule's consequence value is constant by construction (the manual-verification band); the theorem records the design rather than constraining behaviour. -/
theorem consequence_ceiling (f : Facts) :
    (consequenceLevel f).rank ≤ Consequence.cVerify.rank :=
  Nat.le_refl _

/-- Promote soundness (outcome axis): an established FINDING arises only from the zero-compliance reading — vernacular content with neither compliance path on record. -/
theorem promote_only_zero_compliance (f : Facts)
    (h : outcome f = .findingOutcome) : gate f = .zeroCompliance := by
  unfold outcome at h
  split at h
  · cases hg : gate f <;> rw [hg] at h <;>
      first | exact hg | exact Outcome.noConfusion h
  · exact Outcome.noConfusion h

/-- Promote completeness: the zero-compliance reading, when the rule fires, always yields an established FINDING. -/
theorem zero_compliance_promotes (f : Facts)
    (hg : gate f = .zeroCompliance) (hf : fires f = true) :
    outcome f = .findingOutcome := by
  unfold outcome
  split
  · rw [hg]
  · next hn => exact absurd hf hn

/-- The four other readings (either compliance path taken, an incomplete exemption application, or an unreadable record) never yield an established FINDING. -/
theorem others_never_promote (f : Facts)
    (hg : gate f ≠ .zeroCompliance) : outcome f ≠ .findingOutcome := by
  intro h
  exact hg (promote_only_zero_compliance f h)

/-- Commencement-gate soundness: a filing before the encoded enforcement-practice year never fires. The gate is a calendar year from the maintainers' validation records, not the provision's own dated commencement. -/
theorem era_soundness (f : Facts) (h : f.diaryYear < 2025) :
    fires f = false := by
  simp [fires, suppressedByEra, h]

/-- Totality and determinism are definitional in Lean — true of any function; this theorem records it and is excluded from headline theorem counts. -/
theorem deterministic_record (f g : Facts) (h : f = g) :
    outcome f = outcome g ∧ consequenceLevel f = consequenceLevel g := by
  subst h; exact ⟨rfl, rfl⟩

end FormalSlice.VernacularTranslation
