/-
The vakalatnama — defective execution, signature, or stamp.

Anchors: Supreme Court Rules, 2013, Order IV Rule 7; the Registry's
Modified Check List, Item 8(i). Three defect forms
(execution / signature / stamp); The defect input is a single-valued enumeration: one filing, one sub-defect value — one flag by input construction.
-/
import FormalSlice.Types

namespace FormalSlice.VakalatnamaExecution

open FormalSlice

inductive VakalatnamaDefect where
  | noVakDefect | executionDefect | signatureDefect | stampDefect
deriving DecidableEq, Repr

structure Facts where
  filingYear : Int
  detectedDefect : VakalatnamaDefect

def suppressedByEra (f : Facts) : Bool := decide (f.filingYear < 2024)

def fires (f : Facts) : Bool :=
  !suppressedByEra f && !(f.detectedDefect == .noVakDefect)

def outcome (f : Facts) : Outcome :=
  if fires f then .findingOutcome else .notFired

def consequenceLevel (f : Facts) : Consequence :=
  match outcome f with
  | .findingOutcome => .cFlag
  | _ => .cVerify

/-- One flag per filing: each of the three defect forms yields the same single established-finding shape — the classification is total and single-valued. -/
theorem one_flag_per_filing (y : Int) (h : ¬ y < 2024) :
    outcome ⟨y, .executionDefect⟩ = .findingOutcome
    ∧ outcome ⟨y, .signatureDefect⟩ = .findingOutcome
    ∧ outcome ⟨y, .stampDefect⟩ = .findingOutcome := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [outcome, fires, suppressedByEra, h]

/-- Commencement-gate soundness: a filing before the encoded enforcement-practice year never fires. The gate is a calendar year from the maintainers' validation records, not the provision's own dated commencement. -/
theorem era_soundness (f : Facts) (h : f.filingYear < 2024) :
    fires f = false := by
  simp [fires, suppressedByEra, h]

/-- Totality and determinism are definitional in Lean — true of any function; this theorem records it and is excluded from headline theorem counts. -/
theorem deterministic_record (f g : Facts) (h : f = g) :
    outcome f = outcome g ∧ consequenceLevel f = consequenceLevel g := by
  subst h; exact ⟨rfl, rfl⟩

end FormalSlice.VakalatnamaExecution
