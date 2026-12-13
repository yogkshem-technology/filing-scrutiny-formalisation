/-
The custody certificate — surrender proof for petitioners in custody.

Statutory anchors: Supreme Court Rules, 2013, Order XXII Rule 5; the
Registry's Modified Check List, Item 18.

Three activation layers stand between a detected certificate defect and an
established finding — commencement, the case-category layer, and the
custody-status layer read from the surrender/custody entry of the filing's listing proforma (per the maintainers' specification of the current form),
the certificate check's own result and the bail-category signals, in a
fixed priority order. The theorems prove a fired finding implies every
layer held; the category counterexample proves an out-of-domain filing
never fires; the custody-status counterexample, with its companion
fact, proves that within the domain the status layer alone suppresses;
and a detected defect is never silently dropped when the case category
cannot be established.
-/
import FormalSlice.Types

namespace FormalSlice.CustodyCertificate

open FormalSlice

/-- Case categories. The abbreviated constructor names resolve as:
PmlaUapa — the Prevention of Money-Laundering Act and the Unlawful
Activities (Prevention) Act; Ndps — the Narcotic Drugs and Psychotropic
Substances Act; PocsoWomen — the Protection of Children from Sexual
Offences Act and offences against women. -/
inductive Bucket where
  | bailRegular | bailAnticipatory | pmlaUapa | ndps | pocsoWomen
  | deathLife | corruptionCbi | bailCancellation | civilGeneral
  | otherBucket | unclassified
deriving DecidableEq, Repr

inductive SurrenderEntry where
  | custodyPositive | custodyNegative | custodyUnknown | surrenderEntryAbsent
deriving DecidableEq, Repr

/-- The certificate check's recorded grades, as recorded by the
maintainers' system; the model treats all recorded outcomes alike (the
grade split does no work here). -/
inductive CertCheck where
  | notDispatched | presentHigh | presentMedium | discrepancy | absentCert
deriving DecidableEq, Repr

inductive DefectSubtype where
  | noDefect | notFiled | notProper | nameMismatch | translationRequired
deriving DecidableEq, Repr

inductive Activation where
  | activate | suppress | verifyActivation
deriving DecidableEq, Repr

structure Facts where
  filingYear : Int
  bucket : Bucket
  surrenderEntry : SurrenderEntry
  certCheck : CertCheck
  detectedDefect : DefectSubtype

def suppressedByEra (f : Facts) : Bool := decide (f.filingYear < 2024)

/-- The case categories where a custody question can arise. -/
def bucketInDomain (f : Facts) : Bool :=
  match f.bucket with
  | .bailRegular | .bailAnticipatory | .pmlaUapa | .ndps
  | .pocsoWomen | .deathLife | .corruptionCbi => true
  | _ => false

def bucketDomainUnknown (f : Facts) : Bool := f.bucket == .unclassified

/-- Whether the certificate check itself evidences a live custody context. -/
def certificateCheckRecorded (f : Facts) : Bool :=
  match f.certCheck with
  | .notDispatched => false
  | _ => true

/-- The custody-status resolution, priorities first-to-last. -/
def activation (f : Facts) : Activation :=
  match f.surrenderEntry with
  | .custodyPositive => .activate
  | .custodyNegative => .suppress
  | .custodyUnknown =>
    if certificateCheckRecorded f then .activate
    else if f.bucket == .bailRegular || f.bucket == .bailCancellation
    then .activate
    else .verifyActivation
  | .surrenderEntryAbsent =>
    if certificateCheckRecorded f then .activate
    else if f.bucket == .bailAnticipatory then .suppress
    else .verifyActivation

def fires (f : Facts) : Bool :=
  !suppressedByEra f && bucketInDomain f
    && activation f == .activate
    && !(f.detectedDefect == .noDefect)

def outcome (f : Facts) : Outcome :=
  if fires f then .findingOutcome
  else if !suppressedByEra f && !(f.detectedDefect == .noDefect)
          && (bucketDomainUnknown f
              || (bucketInDomain f && activation f == .verifyActivation))
  then .verifyOutcome
  else .notFired

def consequenceLevel (f : Facts) : Consequence :=
  match outcome f with
  | .findingOutcome => .cFlagHigh
  | _ => .cVerify

/-- Activation correctness: an established finding implies every layer held — commencement, the case-category layer, the custody-status resolution, and a detected defect. -/
theorem fires_implies_all_layers (f : Facts) (h : fires f = true) :
    suppressedByEra f = false ∧ bucketInDomain f = true
    ∧ activation f = .activate ∧ f.detectedDefect ≠ .noDefect := by
  unfold fires at h
  simp only [Bool.and_eq_true, Bool.not_eq_true', beq_iff_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  refine ⟨h1, h2, h3, ?_⟩
  simpa using h4

/-- Counterexample, category layer: a filing in a general civil category never fires this rule, however firing-shaped every other fact — the certificate requirement does not arise outside the custody-possible categories. -/
theorem category_layer_counterexample :
    ∀ (y : Int) (c : SurrenderEntry) (cc : CertCheck) (d : DefectSubtype),
    fires ⟨y, .civilGeneral, c, cc, d⟩ = false := by
  intro y c cc d
  unfold fires bucketInDomain
  simp

/-- Counterexample, custody-status layer: a filing in a custody-possible category whose proforma surrender entry is answered in the negative never fires — the category layer alone would not have stopped it; the custody-status layer does. -/
theorem custody_layer_counterexample :
    ∀ (y : Int) (cc : CertCheck) (d : DefectSubtype),
    fires ⟨y, .corruptionCbi, .custodyNegative, cc, d⟩ = false := by
  intro y cc d
  unfold fires activation
  simp

/-- Companion fact (recorded): in the custody-layer counterexample the case category IS within the rule's domain, so that counterexample shows the status layer alone suppresses within the domain. Together with the category counterexample (an out-of-domain filing never fires), this establishes independent necessity for the custody-status layer; the category counterexample shows domain membership is required, not that it is independently sufficient to block. -/
theorem custody_layer_counterexample_category_live :
    ∀ (y : Int) (cc : CertCheck) (d : DefectSubtype),
    bucketInDomain ⟨y, .corruptionCbi, .custodyNegative, cc, d⟩ = true := by
  intro y cc d; rfl

/-- Commencement-gate soundness: a filing before the encoded enforcement-practice year never fires. The gate is a calendar year from the maintainers' validation records, not the provision's own dated commencement. -/
theorem era_soundness (f : Facts) (h : f.filingYear < 2024) :
    fires f = false := by
  simp [fires, suppressedByEra, h]

/-- A detected certificate defect on a filing whose case category cannot be established is never silently dropped: it surfaces for manual verification, whatever the custody-status resolution says. -/
theorem category_unknown_never_silent (f : Facts)
    (hb : f.bucket = .unclassified)
    (he : suppressedByEra f = false)
    (hd : f.detectedDefect ≠ .noDefect) :
    outcome f = .verifyOutcome := by
  have hfires : fires f = false := by
    unfold fires bucketInDomain
    rw [hb]; simp
  unfold outcome
  rw [hfires]
  have hdu : bucketDomainUnknown f = true := by
    unfold bucketDomainUnknown; rw [hb]; rfl
  simp [he, hdu, hd]

/-- Totality and determinism are definitional in Lean — true of any function; this theorem records it and is excluded from headline theorem counts. -/
theorem deterministic_record (f g : Facts) (h : f = g) :
    outcome f = outcome g ∧ consequenceLevel f = consequenceLevel g := by
  subst h; exact ⟨rfl, rfl⟩

end FormalSlice.CustodyCertificate
