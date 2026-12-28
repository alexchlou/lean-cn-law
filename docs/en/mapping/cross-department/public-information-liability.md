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

## Case calibration

- Guangzhou Internet Court, [Li v D](https://m.thepaper.cn/newsDetail_forward_24315887), affirmed on appeal, RMB 800. Only R915 matches public professional details, excess scope, significant impact and no consent (`liProjection`). Provision to another handler also raises Article 23.
- [Mai](https://www.court.gov.cn/zixun/xiangqing/471161.html), （2022）粤0192民初20966号, concerned excessive profiling and missing notice. The award included reasonable expenses. [Later commentary on point 6](https://ipc.court.gov.cn/zh-cn/news/view-6039.html) describes unauthorized use and classifies the impact as significant. Using only excess scope and lack of authorization leaves two rows (`caseFilters`).
- Beijing Internet Court, [Yang, case 7](https://m.thepaper.cn/newsDetail_forward_29205833). Evaluate conduct before and after refusal on 6 June 2023 separately. Neither stage fits (`distinctStages`). In [Chai](https://xinwen.bjd.com.cn/content/s691d3158d5de1e43099de6d8.html), incomplete notice defeated consent for ordinary account information.
- [Liang](https://www.thepaper.cn/newsDetail_forward_27655040), （2021）粤01民终29639号, distinguishes public sources from erroneous linkage. The error was found and corrected in March 2021, limiting this comparison to structure. In [Xue](https://m.thepaper.cn/newsDetail_forward_22998211), rebuttal left causation unproved and the platform showed due care. This only tests Article 69.

No reviewed case establishes an entire row. Run `lake build CnLaw.Findings.PublicInformationLiability`.
