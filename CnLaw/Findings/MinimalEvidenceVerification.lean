import CnLaw.Semantics.Procedural.CivilProcedure.ElectronicData
import CnLaw.Semantics.Procedural.CivilProcedurePart1.Evidence

/-!
# 受限核验能证明什么

待人工复核的解释对照。固定同一争点和接收人，先检验输出能否区分有关情形，
再查形成过程、异议渠道和第三人保护。保全前比较备选措施，事后另查实际质证。
数值、信息上限与核验条件均为研究假设。法源、案例与适用边界见
docs/mapping/cross-department/minimal-evidence-verification.md。
-/

namespace CnLaw.Findings.MinimalEvidenceVerification

open CnLaw.Organization CnLaw.Semantics
open CnLaw.Semantics.Procedural.CivilProcedurePart1.Evidence

/-- 观察值相同的两段历史，对待证问题必须有相同答案。 -/
def Determines {H A B : Type} (view : H → A) (question : H → B) : Prop :=
  ∀ x y, view x = view y → question x = question y

/-- 若接收人至多能区分 cap 所区分的情形，可行的中间输出存在当且仅当上限本身足够。
这里只证明信息量条件，不构造取证技术，也不授权处理。 -/
theorem disclosure_possible_iff {H A B : Type} (cap : H → A) (q : H → B) :
    (∃ v : H → B, Determines v q ∧ Determines cap v) ↔ Determines cap q := by
  constructor
  · rintro ⟨v, hv, hc⟩ x y h
    exact hv x y (hc x y h)
  · exact fun h => ⟨q, fun _ _ e => e, h⟩

/-- 假想决策。争议项加五分，与案外人的标记无关。 -/
structure History where
  base : Nat
  disputed : Bool
  peer : Bool

def score (h : History) := h.base + if h.disputed then 5 else 0
def passed (h : History) := decide (60 ≤ score h)
def changed (h : History) := passed h && decide (h.base < 60)

theorem changed_iff (h : History) :
    changed h = true ↔ h.disputed = true ∧ 55 ≤ h.base ∧ h.base < 60 := by
  rcases h with ⟨b, d, p⟩
  cases d <;> simp [changed, passed, score] <;> omega

/-- 即使精确分数相同，去除争议项能否改变结果仍然可不同。 -/
theorem score_insufficient : ¬ Determines score changed := by
  intro h
  have he := h ⟨57, true, false⟩ ⟨62, false, false⟩ rfl
  contradiction

/-- 均返回是否通过，另可返回反事实差异或案外人标记。 -/
structure Scope where
  difference : Bool
  peer : Bool
  deriving DecidableEq, Repr

def report (s : Scope) (h : History) :=
  (passed h, s.difference && changed h, s.peer && h.peer)

/-- 全称检验披露之间的信息关系。必要性由两对不可区分的历史分别给出。 -/
theorem report_iff (s t : Scope) :
    Determines (report s) (report t) ↔
      (t.difference = true → s.difference = true) ∧ (t.peer = true → s.peer = true) := by
  constructor
  · intro h
    constructor
    · intro ht
      cases hs : s.difference <;> try rfl
      have he := h ⟨57, true, false⟩ ⟨62, false, false⟩ (by simp [report, hs, passed, score])
      simp [report, ht, changed, passed, score] at he
    · intro ht
      cases hs : s.peer <;> try rfl
      have he := h ⟨62, false, false⟩ ⟨62, false, true⟩ (by simp [report, hs, passed, score, changed])
      simp [report, ht] at he
  · rintro ⟨hd, hp⟩ x y e
    simp only [report, Prod.mk.injEq] at e ⊢
    refine ⟨e.1, ?_, ?_⟩
    · cases h : t.difference
      · rfl
      · simpa [hd h] using e.2.1
    · cases h : t.peer
      · rfl
      · simpa [hp h] using e.2.2

/-- 本例的严格上限只允许传出回答争点所需的信息。 -/
def issue (wide : Bool) := report ⟨wide, false⟩
def sufficient (s : Scope) (wide : Bool) := !wide || s.difference
def restrained (s : Scope) (wide : Bool) := !s.peer && (!s.difference || wide)

theorem scope_tests (s : Scope) (w : Bool) :
    (sufficient s w = true ↔ Determines (report s) (issue w)) ∧
    (restrained s w = true ↔ Determines (issue w) (report s)) := by
  rcases s with ⟨d, p⟩
  cases d <;> cases p <;> cases w <;> simp [issue, report_iff, sufficient, restrained]

theorem exact_scope (s : Scope) (w : Bool) :
    sufficient s w = true ∧ restrained s w = true ↔ s = ⟨w, false⟩ := by
  rcases s with ⟨d, p⟩
  cases d <;> cases p <;> cases w <;> decide

/-- 若争点改为与他人竞争名额，原信息上限可能根本无解。 -/
def wins (h : History) := passed h && !h.peer

theorem ranking_needs_review {A : Type} (w : Bool) :
    ¬ ∃ v : History → A, Determines v wins ∧ Determines (issue w) v := by
  rintro ⟨v, hv, hc⟩
  have he := hv ⟨62, false, false⟩ ⟨62, false, true⟩ (hc _ _ rfl)
  contradiction

/-- 当事人提交的直接打印件，即便其中分数的真实性应予确认，仍缺反事实信息。 -/
theorem authentic_score_still_insufficient :
    ElectronicData.assess (.printout true) {} true .absentOrInsufficient = (true, .mustConfirm) ∧
    ¬ Determines score changed :=
  ⟨rfl, score_insufficient⟩

/-- 三种核验方案各自依赖的可查事实。可信环境与计算核验只作为外部事实输入。 -/
inductive Method where
  | localQuery (snapshot queryLog : FactStatus)
  | trustedEnvironment (configuration inputOutputLink : FactStatus)
  | verifiedResult (verification statementMatches : FactStatus)
  deriving Repr

def Method.check : Method → FactStatus
  | .localQuery snapshot queryLog => snapshot.and queryLog
  | .trustedEnvironment configuration inputOutputLink => configuration.and inputOutputLink
  | .verifiedResult verification statementMatches => verification.and statementMatches

/-- 法院调查收集、保全电子数据。第23条的原始载体和例外复制件路径。 -/
structure Collection where
  originalMedium : FactStatus
  realDifficulty : FactStatus
  copyObtained : FactStatus
  sourceAndProductionRecorded : FactStatus

def Collection.check (c : Collection) : FactStatus :=
  c.originalMedium.or (FactStatus.all [c.realDifficulty, c.copyObtained, c.sourceAndProductionRecorded])

/-- 固定争点下的方案。技术之外的共同条件须分别查明。 -/
structure Plan where
  method : Method
  scope : Scope
  collection : Collection
  historicalInputsAndVersion : FactStatus
  integrityReview : FactStatus
  basisExplained : FactStatus
  objectionsPossible : FactStatus
  directCheck : FactStatus
  protectedRecheck : FactStatus
  lawfulProcessing : FactStatus
  necessaryCollection : FactStatus
  accessAndRetention : FactStatus
  residualRiskControlled : FactStatus

/-- 真实性审查基础与历史对应性一并检查，不预断法院的最终认证。 -/
def trace (p : Plan) := FactStatus.all
  [p.collection.check, p.method.check, p.historicalInputsAndVersion, p.integrityReview]

/-- 当事人能理解并提出异议，且异议能通过直接检查或受限复核得到检验。 -/
def contest (p : Plan) (w : Bool) := FactStatus.all
  [.ofBool (sufficient p.scope w), p.basisExplained, p.objectionsPossible,
    p.directCheck.or p.protectedRecheck]

def protection (p : Plan) (w : Bool) := FactStatus.all
  [.ofBool (restrained p.scope w), p.lawfulProcessing, p.necessaryCollection,
    p.accessAndRetention, p.residualRiskControlled]

def ready (p : Plan) (w : Bool) :=
  FactStatus.all [trace p, contest p w, protection p w]

/-- 事后核验另需实际出示、质证及第71条保密要求。 -/
def reviewed (p : Plan) (w : Bool) (h : Art71Facts) :=
  let r := art71Model.expected h
  FactStatus.all [ready p w, r.crossExaminationCompliant, r.confidentialityCompliant]

theorem reviewed_iff (p : Plan) (w : Bool) (h : Art71Facts) :
    reviewed p w h = .established ↔
      (trace p = .established ∧ contest p w = .established ∧ protection p w = .established) ∧
      (h.presentedInCourt = .established ∧ h.crossExaminedByParties = .established) ∧
      ((∀ c, h.involvesConfidential c = .negated) ∨ h.shownInPublicHearing = .negated) := by
  have a := art71_cross_examination_and_secrecy_iff h
  simp [reviewed, ready, FactStatus.all, FactStatus.and_eq_established_iff, a.1, a.2.2.1]

theorem reviewed_scope (p : Plan) (w : Bool) (h : Art71Facts)
    (ok : reviewed p w h = .established) : p.scope = ⟨w, false⟩ := by
  obtain ⟨⟨_, c, r⟩, _⟩ := (reviewed_iff p w h).mp ok
  apply (exact_scope p.scope w).mp
  simp only [contest, protection, FactStatus.all, FactStatus.and_eq_established_iff,
    FactStatus.ofBool_eq_established_iff] at c r
  exact ⟨c.1, r.1⟩

/-- 诉中保全备选项。权限与实施条件单列。两个序数越小，影响越轻。 -/
structure OptionPlan where
  plan : Plan
  specificAuthority : FactStatus
  feasible : FactStatus
  holderImpact : Nat
  personalImpact : Nat

def eligible (x : OptionPlan) (w : Bool) :=
  FactStatus.all [x.specificAuthority, x.feasible, ready x.plan w]

def noGreater (x y : OptionPlan) :=
  x.holderImpact ≤ y.holderImpact ∧ x.personalImpact ≤ y.personalImpact

instance (x y : OptionPlan) : Decidable (noGreater x y) := by unfold noGreater; infer_instance

/-- 更轻的替代项若尚待查明，不先行排除。只有同一目的下的方案才纳入比较。 -/
def against (x y : OptionPlan) (w : Bool) :=
  (eligible y w).not.or (.ofBool (decide (noGreater x y)))

/-- 仅测试两个最小值能否同时达到，不设法定权重。x 自身也在比较范围内。 -/
def selection (f : Art84Facts) (w : Bool) (x : OptionPlan) (others : List OptionPlan) :=
  FactStatus.all [(art84Model.expected f).inLitigationPreservationEligible, eligible x w,
    FactStatus.all (others.map fun y => against x y w)]

theorem selection_iff (f : Art84Facts) (w : Bool) (x : OptionPlan) (ys : List OptionPlan) :
    selection f w x ys = .established ↔
      ((f.evidenceMayBeLost = .established ∨ f.evidenceHardToObtainLater = .established) ∧
        f.inLitigationStage = .established ∧ f.partyAppliedOrCourtExOfficio = .established) ∧
      eligible x w = .established ∧
      ∀ y ∈ ys, eligible y w ≠ .negated → noGreater x y := by
  have test (y : OptionPlan) :
      against x y w = .established ↔ (eligible y w ≠ .negated → noGreater x y) := by
    unfold against
    cases eligible y w <;> simp [FactStatus.not, FactStatus.or_eq_established_iff,
      FactStatus.ofBool_eq_established_iff]
  have mapped : FactStatus.all (ys.map fun y => against x y w) = .established ↔
      ∀ y ∈ ys, eligible y w ≠ .negated → noGreater x y := by
    simp [FactStatus.all_eq_established_iff, test]
  unfold selection
  rw [FactStatus.all, FactStatus.and_eq_established_iff, FactStatus.all,
    FactStatus.and_eq_established_iff, FactStatus.all, FactStatus.and_eq_established_iff,
    (art84_evidence_preservation_iff f).1, mapped]
  simp [FactStatus.all]

/-- 两种影响反向排序时，即使两方案均足以取证，也没有同时达到两个最小值的方案。 -/
theorem split_minima (f : Art84Facts) (w : Bool) (x y : OptionPlan)
    (hx : eligible x w = .established) (hy : eligible y w = .established)
    (a : x.holderImpact < y.holderImpact) (b : y.personalImpact < x.personalImpact) :
    selection f w x [y] = .negated ∧ selection f w y [x] = .negated := by
  have h₁ : ¬ noGreater x y := fun h => Nat.not_le_of_gt b h.2
  have h₂ : ¬ noGreater y x := fun h => Nat.not_le_of_gt a h.1
  simp [selection, against, hx, hy, h₁, h₂, FactStatus.all, FactStatus.and_eq_negated_iff,
    FactStatus.not, FactStatus.or, FactStatus.ofBool]

/-! 以下仅为对照情境。固定非公开质证、真实历史版本和可执行的受限复核。 -/

def hearing : Art71Facts :=
  ⟨.established, .established,
    fun c => .ofBool (decide (c = .tradeSecret)), .negated⟩

def pendingSuit : Art84Facts :=
  ⟨.established, .undetermined, .established, .established, .undetermined,
    .undetermined, .undetermined, .undetermined, .undetermined⟩

def sample (m : Method) (w : Bool) : Plan where
  method := m
  scope := ⟨w, false⟩
  collection := ⟨.established, .negated, .negated, .negated⟩
  historicalInputsAndVersion := .established
  integrityReview := .established
  basisExplained := .established
  objectionsPossible := .established
  directCheck := .negated
  protectedRecheck := .established
  lawfulProcessing := .established
  necessaryCollection := .established
  accessAndRetention := .established
  residualRiskControlled := .established

def onsite := sample (.localQuery .established .established) true
def enclave := sample (.trustedEnvironment .established .established) true
def resultOnly := sample (.verifiedResult .established .established)

/-- 对全部方法状态作检验。其余条件固定为有利时，方法上的待核仍然待核。 -/
theorem sample_status (a b : FactStatus) (w : Bool) :
    let expected : FactStatus :=
      if a = .negated ∨ b = .negated then .negated
      else if a = .established ∧ b = .established then .established else .undetermined
    reviewed (sample (.localQuery a b) w) w hearing = expected ∧
    reviewed (sample (.trustedEnvironment a b) w) w hearing = expected ∧
    reviewed (sample (.verifiedResult a b) w) w hearing = expected := by
  cases a <;> cases b <;> cases w <;> decide

/-- 本地查询。无留痕、只让法院查看而不允许有效异议、多取无关人员数据分别失败。 -/
theorem local_query_tests :
    reviewed onsite true hearing = .established ∧
    trace { onsite with method := .localQuery .established .negated } = .negated ∧
    contest { onsite with objectionsPossible := .negated } true = .negated ∧
    protection { onsite with necessaryCollection := .negated } true = .negated := by decide

/-- 可信执行环境。配置可信不补足历史对应、受限复核或输出泄漏问题。 -/
theorem trusted_environment_tests :
    reviewed enclave true hearing = .established ∧
    trace { enclave with historicalInputsAndVersion := .negated } = .negated ∧
    contest { enclave with protectedRecheck := .negated } true = .negated ∧
    protection { enclave with scope := ⟨true, true⟩ } true = .negated := by decide

/-- 只向双方交付可验证结果。争点扩大时，原输出不足，补充差异位即可区分本例。
同一差异位在窄争点下又可能超过必要范围。 -/
theorem result_tests :
    reviewed (resultOnly false) false hearing = .established ∧
    reviewed (resultOnly false) true hearing = .negated ∧
    reviewed (resultOnly true) true hearing = .established ∧
    reviewed (resultOnly true) false hearing = .negated ∧
    trace { resultOnly true with method := .verifiedResult .established .negated } = .negated ∧
    contest { resultOnly true with basisExplained := .negated } true = .negated ∧
    protection { resultOnly true with residualRiskControlled := .negated } true = .negated := by decide

/-- 第23条的复制例外、依法不公开和实际质证不能互相替代。 -/
theorem procedure_tests :
    reviewed { onsite with collection := ⟨.negated, .established, .established, .established⟩ }
      true hearing = .established ∧
    reviewed { onsite with collection := ⟨.negated, .established, .established, .undetermined⟩ }
      true hearing = .undetermined ∧
    reviewed onsite true { hearing with crossExaminedByParties := .negated } = .negated ∧
    reviewed enclave true { hearing with shownInPublicHearing := .established } = .negated := by decide

/-- 只限制当事人看到的范围与根本不留可核材料是不同事实。 -/
theorem result_without_record :
    reviewed { resultOnly true with collection := ⟨.negated, .established, .negated, .negated⟩ }
      true hearing = .negated ∧
    reviewed { resultOnly true with protectedRecheck := .negated } true hearing = .negated ∧
    reviewed { resultOnly true with protectedRecheck := .negated, directCheck := .established }
      true hearing = .established := by decide

def candidate (p : Plan) (h i : Nat) : OptionPlan := ⟨p, .established, .established, h, i⟩

/-- 仅改变更轻方案的可行性。不可行、待核、可行三者产生不同结论。 -/
theorem alternatives (v : FactStatus) :
    selection pendingSuit true (candidate onsite 2 2)
      [{ candidate enclave 1 1 with feasible := v }] = v.not := by
  cases v <;> rfl

/-- 争点和权限均影响比较。不能用信息不足的轻方案排除必要核验，也不能从保全
适格直接推出有权要求新建执行环境。 -/
theorem preservation_tests :
    selection pendingSuit true (candidate onsite 2 2) [candidate (resultOnly false) 1 1] =
      .established ∧
    selection pendingSuit true (candidate onsite 2 2) [candidate (resultOnly true) 1 1] =
      .negated ∧
    selection pendingSuit true { candidate enclave 1 1 with specificAuthority := .undetermined }
      [] = .undetermined ∧
    selection { pendingSuit with evidenceMayBeLost := .negated, evidenceHardToObtainLater := .negated }
      true (candidate onsite 2 2) [] = .negated := by decide

end CnLaw.Findings.MinimalEvidenceVerification
