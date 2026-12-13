/-
The Advocate-on-Record checklist — absent or in a superseded format.

Anchors: Circular F.No. 02/Judl/2025 (Annexure D, the 15-item checklist,
effective 21 January 2025); Supreme Court Rules, 2013, Order IV Rule 7 as
the nearest provision. Universal; one flag per filing; FLAG band.
-/
import FormalSlice.Types

namespace FormalSlice.AorChecklist

open FormalSlice

inductive ChecklistDefect where
  | noChecklistDefect | genericAbsentOrOldFormat | newFormatNotFiled
deriving DecidableEq, Repr

structure Facts where
  filingYear : Int
  detectedDefect : ChecklistDefect

def suppressedByEra (f : Facts) : Bool := decide (f.filingYear < 2024)

def fires (f : Facts) : Bool :=
  !suppressedByEra f && !(f.detectedDefect == .noChecklistDefect)

def outcome (f : Facts) : Outcome :=
  if fires f then .findingOutcome else .notFired

def consequenceLevel (f : Facts) : Consequence :=
  match outcome f with
  | .findingOutcome => .cFlag
  | _ => .cVerify

/-- Commencement-gate soundness: a filing before the encoded enforcement-practice year never fires. The gate is a calendar year from the maintainers' validation records, not the provision's own dated commencement. -/
theorem era_soundness (f : Facts) (h : f.filingYear < 2024) :
    fires f = false := by
  simp [fires, suppressedByEra, h]

/-- Totality and determinism are definitional in Lean — true of any function; this theorem records it and is excluded from headline theorem counts. -/
theorem deterministic_record (f g : Facts) (h : f = g) :
    outcome f = outcome g ∧ consequenceLevel f = consequenceLevel g := by
  subst h; exact ⟨rfl, rfl⟩

/-- An established checklist finding always reports in the FLAG band its specification assigns. -/
theorem fired_is_flag (f : Facts) (h : fires f = true) :
    consequenceLevel f = .cFlag := by
  simp [consequenceLevel, outcome, h]

end FormalSlice.AorChecklist
