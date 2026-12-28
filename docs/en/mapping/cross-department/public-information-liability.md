# Public personal information, civil immunity and damages

Module CnLaw.Findings.PublicInformationLiability, namespace CnLaw.Findings.PublicInformationLiability

[Lean source](../../../../CnLaw/Findings/PublicInformationLiability.lean) · [Review candidate](../../../../data/defect_findings/public-information-liability.json) · [中文](../../../mapping/cross-department/public-information-liability.md)

Does permission to reuse a public list also excuse an erroneous association? Fix the individual, handler, data, act, time, harm and claim. A conclusion on collection and one on inaccurate display can address different questions. Treating a preliminary exemption and a liability trigger as final instructions can preclude a common answer only for the same question (`incompatible_iff`). We first test both instructions together, then examine a separate defence priority assumption.

## Sources and scope

- [Civil Code](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2023/art_60fb3863b7364b759123a42d1df568ca.html), effective 1 January 2021. Article 1036(2) covers reasonable handling of information made public by the individual or otherwise lawfully disclosed. Express refusal and injury to major interests each defeat this ground. The initial assessment sets aside the legality inquiry under Article 1035(1)(4). Check reasonable acts within consent under item 1 and reasonable acts for the specified protective purposes under item 3 separately. Either can change the result (`otherGrounds`).
- [Personal Information Protection Law](https://www.cac.gov.cn/2021-08/20/c_1631050028355286.htm), effective 1 November 2021. Both laws must apply. Other independent bases are excluded. Articles 13(1)(1) and (6), 13(2), 14 and 27 concern consent for this use and the public information ground. Check consent for significant impact even outside reasonable scope or after refusal (`outsideScope`, `refusal`). Significant impact, injury to major interests and damage are separate questions.
- Article 69(1) reuses the [existing model](../../../../CnLaw/Semantics/Economic/PersonalInformation/PenaltyLiability.lean). Distinguish infringement, damage, causation and failure to prove absence of fault. Silence in a case summary leaves the proof outcome open. Failure to trigger this rule establishes no exemption. Article 69(2) concerns quantum (`provisionPaths`, `damages_iff`, `proofBoundary`, `independentEvidence`).
- [General Part interpretation, Article 1(2)](https://www.court.gov.cn/zixun/xiangqing/347221.html), effective 1 March 2022, calls for identifying provisions that specify Civil Code rules for the same civil relationship. The [commentary on Mai](https://www.court.gov.cn/zixun/xiangqing/471171.html) reads Article 13(1)(6) that way. Complete alignment of the two assessments remains open. See also [Civil Procedure Law interpretation (2022), Articles 90, 91 and 108](https://ipc.court.gov.cn/zh-cn/news/view-6228.html) on proof and rebuttal, and [online personal rights interpretation (2020 revision), Articles 9, 11 and 12](https://www.court.gov.cn/zixun/xiangqing/282621.html) on specified government sources, damages and reasonable enforcement expenses within their respective scopes.

## Eight hypothetical combinations

Assume lawful public disclosure, preliminary civil reasonableness, no express refusal or injury to major interests, independently established infringement, damage and causation, and failure to prove absence of fault. The three remaining binary inputs add 4, 16 and 64 respectively to 899 when true. Missing evidence stays unknown.

| ID | Within PIPL scope | Significant impact | Valid consent | First check removing opposition and limits of the comparison |
|---|---|---|---|---|
| R899 | No | No | No | Basis. Mai supports excess scope. Silence cannot establish absence of significant impact. |
| R903 | Yes | No | No | Remains. Yang found no infringement before refusal. Liang separates reuse from incorrect linkage. |
| R915 | No | Yes | No | Consent for significant impact. Li matches four facts, with no finding of civil exemption. |
| R919 | Yes | Yes | No | Consent for significant impact. Li was outside reasonable scope. |
| R963 | No | No | Yes | Scope alignment. General terms in Chai did not establish valid consent to cross-app sharing. |
| R967 | Yes | No | Yes | Remains. Liang examines data quality separately. Disclosure alone proves neither consent nor infringement. |
| R979 | No | Yes | Yes | Scope alignment. The original platform's terms in Li did not establish consent for this use. |
| R983 | Yes | Yes | Yes | Remains. Mai involved unauthorized use outside scope. Even with consent, the infringement needs independent support. |

`completeFamily` characterizes the initial set. `opposed_iff`, `familyCriteria`, `eightRows` and `interpretiveDifference` compare separate assessment, a consent check for significant impact, requiring consent or a public basis, and additionally requiring reasonable public scope. These retain 8, 6, 5 and 3 rows for item 2. The final three still assume infringement. If exemption excludes that infringement for the same claim, no opposition survives (`survivor`, `exclusionSuffices`). That premise requires legal review.

## When do the three remaining rows survive?

**For item 2 the strongest support concerns infringement where the complaint is reuse without consent.** A handler may plead an exemption and the court may on that basis find no such infringement. Public availability alone does not show due care in every respect. The materials do not establish a general priority over an otherwise complete damages claim.

Keep the recorded findings fixed. Assume the court accepts the aligned candidate under item 2. “Yes” means the interpretation can accommodate the input (`survives_iff`, `roleTest_iff`). Treating both instructions as final still yields no common answer in any of the three rows.

| Row | Justification covering all allegations | Substantive absence of fault alone | Sufficient proof of no fault | Defence and prima facie claim | Assuming defence priority |
|---|---|---|---|---|---|
| [R903](#r903) | No | If actually faultless | No | Yes | No payment |
| [R967](#r967) | No | If actually faultless | No | Yes | No payment |
| [R983](#r983) | No | If actually faultless | No | Yes | No payment |

1. **Justification.** If the allegation exhausts the dispute, justification excludes infringement in the normative sense under Article 69. The rows assume infringement. If justification addresses only the lack of a processing basis and there is one other possible infringement, that other ground is decisive (`limitedJustification`). Check the Article 8 quality duty separately. This reading adds no separate wrongfulness element to Article 69.
2. **Absence of fault.** Distinguish actual absence of fault from successful proof under Civil Code Article 1165(2) and PIPL Article 69(1). A faultless handler may fail to prove it. The extra assumption that the accepted circumstances suffice as proof contradicts the recorded failure (`roleDifference`). Replacing the infringement finding with its negation makes the existing trigger negative. Replacing failed proof with successful proof leaves it undetermined (`reassess`). Compare [Liu, overseas orders](https://yzsfy.hncourt.gov.cn/public/detail.php?id=8413), where proof failed, with Xue. Neither shows automatic due care in public reuse.
3. **Independent defence.** Civil Code Article 1178 directs courts to exemption rules without specifying this sequence (statutory anchors in `tortPaths`). A defence that leaves infringement and proof intact permits the original inputs. Giving it priority separately filters the payment instruction. Where Article 69 triggers, an established, rejected or uncertain defence respectively means no payment, payment or an open result for this claim (`priorityBoundary`, `defenceResult`).

The [facial recognition interpretation](https://www.court.gov.cn/zixun/xiangqing/315851.html) (Fa Shi [2021] 15, effective 1 August 2021), Article 5(4), covers reasonable processing within consent. Article 6(2) and (3) assign the handler proof of the facts supporting compliance and exemption separately. The interpretation concerns facial recognition technology. Article 5 does not specifically list reasonable reuse of public information. Separate proof does not establish general priority. The [SPC opinion on AI disputes](https://www.court.gov.cn/zixun/xiangqing/511101.html) (Fa Fa [2026] 10, published 7 September 2026), point 6, generally finds no infringement for qualifying reuse in model training and preserves the significant-impact consent requirement. It is guidance specific to that context.

### R903

Only the public route is available. Changing impact to significant gives R919 (`test903`). Yang found no infringement before refusal without expressly ruling out significant impact. In [Yi, case 6](https://www.thepaper.cn/newsDetail_forward_10804516), Suzhou Intermediate Court found initial republication reasonable and awarded damages for later failure to delete promptly. This pre-PIPL comparison tests timing only. The later infringement cannot be attributed to initial use.

### R967

Both routes are available. Removing consent leaves R903 (`test967`). In [Wang, credit reporting, case 4](https://m.thepaper.cn/newsDetail_forward_19541224), （2021）浙0192民初5426号, Hangzhou Internet Court examined authority to query, written authorization to report arrears and the regulatory basis, finding no infringement. This tests the scope of authorization only. Public disclosure was not established. For R967 and R983 check item 1 of Article 1036 separately. Consent alone does not settle scope and reasonableness.

### R983

Significant impact closes the public route without consent. Absent consent defeats the candidate. Unknown consent leaves both the candidate and payment after priority open (`test983`). Li found significant impact but also excess scope and lack of consent for this use. [Guiding Case 266](https://www.court.gov.cn/zixun/xiangqing/474491.html) examined contractual necessity, minimal impact and notice with reference to PIPL principles. It establishes neither significant impact under Article 27 nor consent for this row.

The three rows use binary inputs. With unknowns five combinations survive the last check. The additional two have no significant impact with consent unknown, or valid consent with impact unknown (`familyCriteria`). They add no verified cases.

## Does lawful access excuse a false attribution?

**Lawful use of public material alone cannot justify linking two people who share a name.** Publication of each record does not establish prior lawful disclosure of the association. Fix the output, time, alleged quality violation and harm. Attributing the original infringement, damage, causation and proof findings to this output is an additional hypothesis. Evidence on collection cannot simply be transferred to display.

PIPL Article 8 requires information quality. For inaccurate or incomplete output, assess breach separately. Then check infringement, resulting damage, causation and failure to prove absence of fault for that breach (`qualityClaim_iff`). Missing findings remain open (`qualityUncertainty`). Civil Code Article 1037(1) and PIPL Article 46 permit correction requests upon discovery. The handler must verify and promptly correct or supplement on request. The request can stand even if damage is negated (`correctionPaths`, `correctionBoundary`).

[Online personal rights interpretation, Article 9, 2020 revision](https://jst.jl.gov.cn/xwdt/ztzl/wafsswnl/202206/t20220601_1517502.html) concerns online publication by users or providers relying on specified official documents or public exercises of authority. Items 1 and 2 address discrepancies and misleading edits. Items 3 and 4 require a public correction of the source, among other conditions. An individual's objection does not establish a public source correction. Injury to personal rights and a corresponding request are also required. Article 9 alone does not establish monetary liability under Article 69.

### Retesting the three rows

The original rows leave five findings open. These are inaccuracy, incompleteness, breach, prior lawful disclosure of the disputed content itself and the combined scope and initial reasonableness assessment under item 1. With all five unknown, each quality claim stays open (`qualityWitnesses`). The comparisons below assume a qualifying defect, breach and all Article 69 conditions. Item 3 and guardian consent are outside this test.

- R903 lacks consent. A new, unpublished association cannot inherit the source's item 2 candidate under the same-content test (`quality903`). In the [Beijing Internet Court directorship case](https://www.thepaper.cn/newsDetail_forward_25626308), true disclosures could remain. The false association required correction. Action during proceedings did not preclude compensation. Reputation and special credit rules also figured, so the award cannot be attributed wholly to Article 69.
- R967 includes consent. For unpublished output the expansive reading still depends on scope and initial reasonableness under item 1 (`quality967`). The [Hechi credit case](https://www.thepaper.cn/newsDetail_forward_34772150) examined authorization and true arrears separately. The records were not public. The [Minquan guarantee case](https://hnsqzy.hncourt.gov.cn/public/detail.php?id=20567) supported removal of an adverse record after failure to report release from liability. The cases respectively test authorization and omitted updates.
- R983 has significant impact. Assume the output itself was lawfully disclosed. Changing consent to unknown moves payment after priority under the expansive reading from negative to open, leaving the quality claim intact (`quality983`). Li tests significant impact but establishes no false output. Significant impact alone does not establish damage.

### When can payment change?

If the exemption concerns only permission to use, or the same breach defeats reasonableness, the established quality claim still triggers payment. An expansive reading extends preliminary exemption to quality. It tests identity of the disclosed content under item 2 or consent, scope and initial reasonableness under item 1. Only then can contrary instructions attach to one claim (`noCommonAnswer`, `qualityConflict`). Giving the defence priority is an additional step (`qualityPriority`, `qualityDifference`). A wider alternative transfers the source exemption even to a new association and can change the result (`sourceTransfer`). Scope and priority remain interpretive hypotheses.

The Liang case account distinguishes public sources from misattribution, care and damage. The conduct predates the PIPL. [Beijing Internet Court briefing, case 6](https://xinwen.bjd.com.cn/content/s65425db2e4b0a9019c75fba8.html) recognizes infringement through confusing misuse of public information. An [unofficial trial judgment transcript](https://zh.wikisource.org/wiki/北京互联网法院（2021）京0491民初45024号民事判决书), （2021）京0491民初45024号, distinguishes purpose and method from errors in lawyer Wang's firm and case count. The closing list of provisions does not cite Articles 8 and 69 directly. Details await an official text. Neither case establishes a complete row.

## When do checks or corrections establish absence of fault?

**Article 8 aims at accuracy and completeness. For mistaken identity, we favour reasonable care tailored to use and foreseeable risk.** The statutory language of assurance also supports testing a stricter reading. A result standard treats a defective output as a breach. A care standard also requires a finding of insufficient care. Article 8 connects quality to adverse effects on individual rights. Article 46(2) separately requires verification and timely rectification. Under either reading the handler can prove absence of fault under Article 69(1). Civil Code Articles 1165(2) and 1166 distinguish presumed fault from liability irrespective of fault (`carePaths`). We found no verified judicial interpretation choosing one quality standard across contexts.

Article 23(1) of the [Credit Reporting Regulation](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2023/art_f06d5be45fcf464abe3fbdb9b2b3b37c.html) expressly requires reasonable measures. Articles 17–19 of the [Credit Reporting Business Measures](https://www.pbc.gov.cn/zhengwugongkai/attachDir/2025/11/2025111914572495786.pdf) distinguish internal errors, reporting errors and discrepancies across sources. Article 13(2) of the Regulation treats company directors', supervisors' and senior officers' performance of their duties specially. Separate actual appointments from risks attributed to a namesake. Article 25 regulates marking, investigating, handling and answering objections. Its twenty days cannot be generalized to Article 46. Article 7 of the online personality rights provisions addresses fault in reposting and offers a limited comparison for algorithmic matching.

### Three arguments

- **Technical limits.** In the Beijing directorship case the platform knew that its algorithm confused namesakes and failed to substantiate reasonable care. In the test, a known relevant limit still calls for source, identity and time checks plus targeted verification or, where no further check is reasonably feasible, proportionate limits on the output (`technicalLimit`).
- **Reasonable verification.** Purpose-specific basic checks can suffice absent warnings or known limits. The same checks may fall short once names conflict (`initialCare_iff`, `checksByRisk`). In Xue the court accepted transaction-specific safeguards and examined causation separately. In [Zheng](https://news.bjd.com.cn/2025/07/23/11244741.shtml) an old registration, later removals and account restrictions fell short. Both concern security. We draw only an evidentiary comparison under Article 69.
- **Timely correction.** Assume a substantiated request and a remediable defect. If delay alone is alleged, proof of verification and timely correction or supplementation can defeat the later trigger on the assumptions below. Changing only the response leaves the earlier checks intact (`timelyCorrection`, `responseEffect`). In Liang the platform corrected the link the day after receiving counsel's letter and still owed compensation. The conduct predates the PIPL. Establish infringement, harm, causation and proof for each period separately.

### Reading the proofs

Under PIPL Article 69(1), the handler bears the burden of proving absence of fault. Under [Article 108(1) of the Civil Procedure Law interpretation](https://ipc.court.gov.cn/zh-cn/news/view-6228.html), the ordinary standard is a high degree of probability. [Articles 93–95 of the civil evidence provisions](https://www.court.gov.cn/zixun/xiangqing/212721.html) address authenticity of electronic data and unjustified withholding of controlled evidence. Even authentic logs must speak to the measures taken at the relevant time. We test one sufficient route. Assume adequate measures, evidence covering that period and the remaining disputed points, and judicial acceptance of that sufficiency. A prior finding of failure of proof then cannot stand. Other proof remains possible if this route falls short (`proofEffect`, `proofOptions`).

For each of R903, R967 and R983 hold infringement, harm, causation and failure of proof fixed. Add a defective output and actual care with evidentiary coverage unknown. The result standard still triggers payment. The care standard excludes this breach (`careWitness`, `standardDifference`). If actual care is itself unknown, the care standard leaves the claim open (`assessedClaim_iff`, `careUnknown`). This comparison places no additional burden on the individual to prove fault.

Accepting sufficient proof of due care changes failure to success in all three rows. A result breach remains, with the upstream Article 69 model returning undetermined. The care standard rules out this quality claim (`acceptedChecks`). Conversely, known limits, basic checks and a verified timely correction can coexist with a specific risk left unaddressed at publication. Failure of proof may stand for the original output but cannot simply be carried over to delay alone (`unresolvedRisk`). The proposed measures and evidentiary sufficiency remain interpretive assumptions.

## Who bears uncertainty when only the platform holds the algorithm and logs?

**First identify the disputed fact.** Assume a known handler and one fault issue, verification at publication. The individual ordinarily still has to establish misattribution by the platform, infringement, harm and causation. If inadequate verification is precisely the fault at issue under Article 69, we favour requiring the handler to prove absence of fault. An additional requirement that the individual first prove that same omission under Article 8 can shift the risk of inconclusive evidence back to the individual. Objective facts independent of fault still need proof. Permission under Article 1036 does not identify who made the erroneous link.

Articles 90, 91 and 108 of the Civil Procedure Law interpretation distinguish allocation and standard of proof. Both readings retain Article 69. The second also requires the individual to establish the omission. Infringement here is an independent input excluding that fault issue. A reading that incorporates inadequate verification into infringement must make the additional requirement explicit and avoid double counting. For each surviving row assume a proven wrong link and reassess the prior finding on proof of no fault (`proofTrigger_iff`, `settledCare`).

- With omission and all other elements established, both readings trigger payment. With due care proved, neither triggers it. The first retains the upstream open result and the second rules out this route. If the report omits the finding, both stay open given the other elements (`unreportedCare`).
- The first reading triggers payment while the second does not **exactly when** all other elements are established and care remains unresolved at the close of evidence (`burdenPivot`, `allocationDifference`). This allocates the risk of uncertainty without finding an actual omission. The preceding section examines actual care.

### From exclusive control to usable evidence

Articles 14 and 99 of the [civil evidence provisions](https://www.court.gov.cn/zixun/xiangqing/212721.html) extend document rules to relevant electronic data. Under Article 112 of the procedural interpretation and evidence Articles 45–47, the party bearing proof on a particular issue may apply in writing before the evidence deadline. Identify the input identifiers, version or check log for a specific match, the fact and its importance, grounds for control and reasons for production. The court considers necessity and scope. Trade secrets restrict public examination after production and do not automatically excuse withholding. Exclusive control alone gives no right to the entire source code.

- The [Article 95 model](../../../../CnLaw/Semantics/Procedural/CivilProcedure/GeneralEvidenceRefusal.lean) requires control, unjustified refusal and a claim of adverse content by the party bearing proof of that fact. Mere nonproduction does not establish refusal. The court must also accept the claimed content and it must suffice for the relevant point (`recordProof_iff`, `controlAlone`). The general route adds no prior order requirement.
- Both readings let the individual invoke this rule for **misattribution**. For **the very same missed check**, only the additional-burden reading assigns that issue to the individual (`issueBoundary`). Under the first, failure to prove absence of fault already has consequences. The individual may still offer contrary evidence. Establishing the link from the log alone cannot supply harm or causation. In a separate experiment where the log is the only way to show omission, assume all other elements proved. Acceptance with sufficient weight then satisfies the added requirement. If the record route remains open, so does the second trigger (`linkFromRecord`, `omissionFromRecord`, `pendingReview`).
- The [document model](../../../../CnLaw/Semantics/Procedural/CivilProcedure/DocumentProduction.lean) distinguishes content under evidence Article 48(1) following a specific demand from the fact to be proved under Article 48(2). The latter refers to procedural interpretation Article 113, including purpose to obstruct and destruction or other conduct making the record unusable (`distinctInferences`). Points 17 and 18 of the AI disputes opinion address adverse content and technical evidence without displacing the burden condition in Article 95.

`threeRecordTests` tests exclusive control without refusal, refusal without judicial acceptance, acceptance with sufficient weight and missing causation separately on R903, R967 and R983. Consent and significant impact affect legal basis. Neither supplies missing evidence. We test each use separately. One log may support multiple facts, each requiring its own evaluation.

### What do the cases establish?

In the [Shanghai No. 1 Intermediate Court Liu case](https://www.a-court.gov.cn/xxfb/no1court_412/docs/202212/d_3897028.html), a privacy policy listing alone did not establish actual collection in an access dispute. The directorship case examined the namesake risk and the platform's evidence of checks. In Xue, the platform used logs to contest causation separately from showing diligence. In [Guiding Case 279](https://www.court.gov.cn/shenpan/xiangqing/490521.html), partial preservation and obstruction including a power cut after a warning informed the inference of installation on the remaining computers. This software copyright case illustrates discretion only. None of these accounts resolves the precise allocation question here.

## Does a missing verification log establish obstruction?

Identify the specific electronic record. It may never have existed, may have been lost or may remain within the platform’s control. Where control is disputed, Evidence Art. 45(2) calls for a contextual assessment. A retention duty, creation and ability to produce require separate findings. See the [commentary on production orders hosted by the SPC](https://cicc.court.gov.cn/html/1/218/149/164/1565.html) for background.

### Which record was required?

The [impact assessment model](../../../../CnLaw/Semantics/Economic/PersonalInformation/ImpactAssessment.lean) checks all five grounds in PIPL Art. 55. Any one triggers prior assessment and documentation. Reusing public sources differs from disclosing information. For programmatic matching, check the analysis, evaluation and decision under Art. 73(2). Art. 56(2) sets a three-year minimum for each of the assessment report and the processing record. It does not list mandatory fields for every match. Test whether the log supplies necessary processing information with no equivalent record elsewhere. Assess the report separately.

- **Never created.** Count a creation gap only if the activity qualifies and the content is indispensable. Do not count interrupted storage again. A file that never existed could neither be withheld nor destroyed. Uncertainty over creation cannot establish obstruction on its own (`creationGap`, `noLog`).
- **Created and lost.** Given a verified starting point and the same scope conditions, interrupted retention before the third anniversary falls short. Ongoing storage below three years awaits review. Meeting the minimum says nothing about permission to erase. Separate unknown duration from uncertain creation (`storageGap`, `ongoingLog`).

### When did the platform control the evidence?

- **At refusal.** Art. 95 requires control at that time, unjustified refusal and a specific adverse-content assertion by the party bearing proof on the issue (`refusalConditions`). Prior possession alone does not establish control over a record already lost with no usable copy. Later deletion does not erase an earlier refusal.
- **At impairment.** Within a production proceeding, apply the document rules to electronic evidence under Art. 99. Art. 48(2) and Civil Procedure Interpretation Art. 113 address control and possession at the act, purpose to obstruct use, destruction or another act rendering the record unusable, and the specific fact asserted. A court may accept that fact. Distinguish unresolved purpose from a finding of no such purpose. Both powers may coexist, even after the retention minimum (`accidentalLoss`, `destructionConditions`, `twoDates`). Sanctions require separate review.

Both routes target the same misattribution. Under Art. 95 the court must accept the asserted content and the content must suffice to establish the link. Under Art. 48(2) check actual acceptance of the fact. The test permits other evidence and assumes any single sufficient route works. It does not aggregate individually weak items (`logLinkBoundary`, `logClaim_iff`, `logClaimNegative`).

For R903, R967 and R983 assume entrustment as an independent Art. 55 ground. If other evidence proves the wrong link, infringement, harm and causation, unresolved care at close can trigger Art. 69 without obstruction. If other evidence proves due care, a retention gap alone cannot trigger payment for that match. Refusal cannot automatically supply missing proof of the link or harm. This tests the allocation without duplicate proof for initial misattribution only. Separate harm from missing records remains outside scope (`noLogClaim`, `lossAndFault`, `threeLogTests`).

### Case boundaries

The [Beijing viewing-history commentary](https://www.thepaper.cn/newsDetail_forward_25717285) distinguishes links from video titles in an access dispute. In [Shanghai Financial Court (2025) Hu 74 Min Zhong 531](https://www.hshfy.sh.cn/shfy/web/flws_view.jsp?pa=adGFoPaOoMjAyNaOpu6Y3NMPx1tU1MzG6xSZ3c3hoPTIPdcssz), the depositor invoked Art. 95. The trial court accepted the retention explanation for missing footage. The appeal failed in light of account records and missing receipts. In [Tetra Pak (2024) SPC IP Civil Appeals 344 and 345](https://enipc.court.gov.cn/zh-cn/news/view-6342.html), the court applied Arts. 48(1) and 95 to infer a specific year after unjustified nonproduction under court orders. [SPC IP Sanction 1 of 2024](https://ipc.court.gov.cn/zh-cn/news/view-3224.html) concerns deletion of software during preservation and illustrates sanctions only. None determines which logs Art. 56 requires.

## Case calibration

- Guangzhou Internet Court, [Li v D](https://m.thepaper.cn/newsDetail_forward_24315887), affirmed on appeal, RMB 800. Only R915 matches public professional details, excess scope, significant impact and no consent (`liProjection`). Provision to another handler also raises Article 23.
- [Mai](https://www.court.gov.cn/zixun/xiangqing/471161.html), （2022）粤0192民初20966号, concerned excessive profiling and missing notice. The award included reasonable expenses. [Later commentary on point 6](https://ipc.court.gov.cn/zh-cn/news/view-6039.html) describes unauthorized use and classifies the impact as significant. Using only excess scope and lack of authorization leaves two rows (`caseFilters`).
- Beijing Internet Court, [Yang, case 7](https://m.thepaper.cn/newsDetail_forward_29205833). Evaluate conduct before and after refusal on 6 June 2023 separately. Neither stage fits (`distinctStages`). In [Chai](https://xinwen.bjd.com.cn/content/s691d3158d5de1e43099de6d8.html), incomplete notice defeated consent for ordinary account information.
- [Liang](https://www.thepaper.cn/newsDetail_forward_27655040), （2021）粤01民终29639号, distinguishes public sources from erroneous linkage. The error was found and corrected in March 2021, limiting this comparison to structure. In [Xue](https://m.thepaper.cn/newsDetail_forward_22998211), rebuttal left causation unproved and the platform showed due care. This only tests Article 69.

No reviewed case establishes an entire row. Run `lake build CnLaw.Findings.PublicInformationLiability`.
