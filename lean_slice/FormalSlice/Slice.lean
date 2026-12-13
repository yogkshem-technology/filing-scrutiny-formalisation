/-
Slice-level obligations.

CONSISTENCY SCOPING (stated wherever the consistency claim appears):
consistency here means consistency with respect to the DECLARED
constraint set and default-logic conflict-freedom — not "no contradiction
of any kind exists". The declared constraints over this slice are the
routing boundaries the rule base's specification states (each defect row
belongs to exactly one rule's domain) and the temporal separation between
the current vernacular rule and its pre-2025 predecessor items. The
mutual-exclusion proofs are short by nature — disjointness over a
declared partition; their empirical force lives in the maintainers'
specification and validation records (not included in this repository)
and in the comparison against recorded outputs.
-/
import FormalSlice.Types
import FormalSlice.VernacularTranslation
import FormalSlice.CustodyCertificate
import FormalSlice.AorChecklist
import FormalSlice.VakalatnamaExecution
import FormalSlice.CondonationDelay

namespace FormalSlice.Slice

open FormalSlice

/-- Disjointness over a declared partition: the specification's claim is
that each defect row belongs to exactly one rule's domain (each remark
belongs to one sub-entry; each row carries one code); this type is that
claim's formal rendering. -/
inductive RowClass where
  | vakExecution | vakSignature | vakStamp
  | paginationShaped
  | scanShaped
  | custodyChecklistCoded
  | standaloneCustodyCoded
  | otherRow
deriving DecidableEq, Repr

def vakalatnamaOwnsRow : RowClass → Bool
  | .vakExecution | .vakSignature | .vakStamp => true
  | _ => false

def paginationOwnsRow : RowClass → Bool
  | .paginationShaped => true
  | _ => false

def scanOwnsRow : RowClass → Bool
  | .scanShaped => true
  | _ => false

def custodyChecklistCodeOwnsRow : RowClass → Bool
  | .custodyChecklistCoded => true
  | _ => false

def standaloneCodeOwnsRow : RowClass → Bool
  | .standaloneCustodyCoded => true
  | _ => false

/-- Declared boundary: a vakalatnama defect row and a pagination defect row are never one row — each remark belongs to exactly one rule's domain. -/
theorem vakalatnama_pagination_disjoint : ∀ rc : RowClass,
    ¬(vakalatnamaOwnsRow rc = true ∧ paginationOwnsRow rc = true) := by
  intro rc
  cases rc <;> simp [vakalatnamaOwnsRow, paginationOwnsRow]

/-- Declared boundary: a vakalatnama defect row and a scan-quality defect row are never one row. -/
theorem vakalatnama_scan_disjoint : ∀ rc : RowClass,
    ¬(vakalatnamaOwnsRow rc = true ∧ scanOwnsRow rc = true) := by
  intro rc
  cases rc <;> simp [vakalatnamaOwnsRow, scanOwnsRow]

/-- Declared boundary: the custody-certificate rows checked here and the Registry's standalone custody-certificate code (its a standalone custody-certificate row code) cover the same defect on different row codes — never one row. -/
theorem custody_two_codes_disjoint : ∀ rc : RowClass,
    ¬(custodyChecklistCodeOwnsRow rc = true ∧ standaloneCodeOwnsRow rc = true) := by
  intro rc
  cases rc <;> simp [custodyChecklistCodeOwnsRow, standaloneCodeOwnsRow]

/-- The pre-2025 predecessor items' era. -/
def predecessorItemsEra (diaryYear : Int) : Bool := decide (diaryYear < 2025)

/-- Era-complement record: the predecessor items' era is DEFINED here as the complement of the current rule's gate (no predecessor item is modelled), so this statement records the design's temporal separation rather than proving two independent encodings apart. -/
theorem predecessor_era_complement (f : VernacularTranslation.Facts)
    (h : VernacularTranslation.fires f = true) : predecessorItemsEra f.diaryYear = false := by
  unfold VernacularTranslation.fires VernacularTranslation.suppressedByEra at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  unfold predecessorItemsEra
  exact h.1

/-- The declared-constraint conjunction: every declared boundary and the temporal separation hold everywhere. Per-rule verdict single-valuedness is each rule's determinism record; per-rule default-logic conflict-freedom is the Catala compiler's check, recorded in the results note. -/
theorem declared_constraints :
    (∀ rc : RowClass,
      ¬(vakalatnamaOwnsRow rc = true ∧ paginationOwnsRow rc = true))
    ∧ (∀ rc : RowClass,
      ¬(vakalatnamaOwnsRow rc = true ∧ scanOwnsRow rc = true))
    ∧ (∀ rc : RowClass,
      ¬(custodyChecklistCodeOwnsRow rc = true ∧ standaloneCodeOwnsRow rc = true))
    ∧ (∀ f : VernacularTranslation.Facts, VernacularTranslation.fires f = true →
        predecessorItemsEra f.diaryYear = false) :=
  ⟨vakalatnama_pagination_disjoint, vakalatnama_scan_disjoint, custody_two_codes_disjoint, predecessor_era_complement⟩

end FormalSlice.Slice
