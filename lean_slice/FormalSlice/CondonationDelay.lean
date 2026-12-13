/-
Condonation of delay — application not filed in a time-barred petition.

Anchors: Limitation Act, 1963, Section 5; Supreme Court Rules, 2013,
Order XXI Rule 1 and Order XXII Rule 1; the Registry's Modified Check
List, Item 14; Circular F.No. 02/Judl/2025, Annexure C,
Item 13.

Activation is three-way on the filing's limitation status: within time —
suppressed; time-barred with the application absent — the defect is
established by the record itself (RETURN band); status unestablishable —
the detected absence is referred for manual verification, never asserted.
-/
import FormalSlice.Types

namespace FormalSlice.CondonationDelay

open FormalSlice

inductive LimitationStatus where
  | withinTime | timeBarred | unverifiable
deriving DecidableEq, Repr

structure Facts where
  limitationStatus : LimitationStatus
  applicationAbsent : Bool

def suppressedWithinTime (f : Facts) : Bool :=
  f.limitationStatus == .withinTime

def fires (f : Facts) : Bool :=
  f.applicationAbsent && f.limitationStatus == .timeBarred

def outcome (f : Facts) : Outcome :=
  if fires f then .findingOutcome
  else if f.applicationAbsent && f.limitationStatus == .unverifiable
  then .verifyOutcome
  else .notFired

def consequenceLevel (f : Facts) : Consequence :=
  match outcome f with
  | .findingOutcome => .cReturn
  | _ => .cVerify

/-- An established finding arises only on a time-barred filing with the condonation application absent. -/
theorem promote_only_time_barred (f : Facts)
    (h : outcome f = .findingOutcome) :
    f.limitationStatus = .timeBarred ∧ f.applicationAbsent = true := by
  unfold outcome at h
  split at h
  · next hf =>
    unfold fires at hf
    simp only [Bool.and_eq_true, beq_iff_eq] at hf
    exact ⟨hf.2, hf.1⟩
  · split at h
    · exact Outcome.noConfusion h
    · exact Outcome.noConfusion h

/-- Within limitation, the condonation question does not arise: no outcome but not-fired, whatever the presence detection says. -/
theorem within_time_suppresses (f : Facts)
    (h : f.limitationStatus = .withinTime) :
    outcome f = .notFired := by
  unfold outcome fires
  rw [h]
  simp

/-- Where the limitation status cannot be established, a detected absence is referred for manual verification and never asserted. -/
theorem unverifiable_routes_verify (f : Facts)
    (h : f.limitationStatus = .unverifiable)
    (ha : f.applicationAbsent = true) :
    outcome f = .verifyOutcome := by
  unfold outcome fires
  rw [h, ha]
  simp

/-- The established finding reports in the RETURN band its specification assigns. -/
theorem fired_is_return (f : Facts) (h : fires f = true) :
    consequenceLevel f = .cReturn := by
  simp [consequenceLevel, outcome, h]

/-- Totality and determinism are definitional in Lean — true of any function; this theorem records it and is excluded from headline theorem counts. -/
theorem deterministic_record (f g : Facts) (h : f = g) :
    outcome f = outcome g ∧ consequenceLevel f = consequenceLevel g := by
  subst h; exact ⟨rfl, rfl⟩

end FormalSlice.CondonationDelay
