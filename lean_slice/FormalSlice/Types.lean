/-
Shared types for the formalised slice.

Two verdict axes run through the encoding: the OUTCOME axis (did the check
not apply, refer the question for manual verification, or find an
established defect) and the CONSEQUENCE axis (the severity band a finding
reports under). A rule may refer an uncertain detection without asserting
a defect; an established finding carries the band its specification
assigns.
-/

namespace FormalSlice

inductive Outcome where
  | notFired
  | verifyOutcome
  | findingOutcome
deriving DecidableEq, Repr

inductive Consequence where
  | cNote
  | cVerify
  | cFlag
  | cFlagHigh
  | cReturn
deriving DecidableEq, Repr

def Consequence.rank : Consequence → Nat
  | .cNote => 0
  | .cVerify => 1
  | .cFlag => 2
  | .cFlagHigh => 3
  | .cReturn => 4

end FormalSlice
