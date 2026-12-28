# Public personal information, civil immunity and damages

Module CnLaw.Findings.PublicInformationLiability, namespace CnLaw.Findings.PublicInformationLiability

[Lean source](../../../../CnLaw/Findings/PublicInformationLiability.lean) · [Review candidate](../../../../data/defect_findings/public-information-liability.json) · [中文](../../../mapping/cross-department/public-information-liability.md)

Does permission to reuse a public list also excuse an erroneous association? Fix the individual, handler, data, act, time, harm and claim. A conclusion on collection and one on inaccurate display can address different questions. Treating a preliminary exemption and a liability trigger as final instructions can preclude a common answer only for the same question (`incompatible_iff`). The experiment assigns no priority.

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

## Case calibration

- Guangzhou Internet Court, [Li v D](https://m.thepaper.cn/newsDetail_forward_24315887), affirmed on appeal, RMB 800. Only R915 matches public professional details, excess scope, significant impact and no consent (`liProjection`). Provision to another handler also raises Article 23.
- [Mai](https://www.court.gov.cn/zixun/xiangqing/471161.html), （2022）粤0192民初20966号, concerned excessive profiling and missing notice. The award included reasonable expenses. [Later commentary on point 6](https://ipc.court.gov.cn/zh-cn/news/view-6039.html) describes unauthorized use and classifies the impact as significant. Using only excess scope and lack of authorization leaves two rows (`caseFilters`).
- Beijing Internet Court, [Yang, case 7](https://m.thepaper.cn/newsDetail_forward_29205833). Evaluate conduct before and after refusal on 6 June 2023 separately. Neither stage fits (`distinctStages`). In [Chai](https://xinwen.bjd.com.cn/content/s691d3158d5de1e43099de6d8.html), incomplete notice defeated consent for ordinary account information.
- [Liang](https://www.thepaper.cn/newsDetail_forward_27655040), （2021）粤01民终29639号, distinguishes public sources from erroneous linkage. The error was found and corrected in March 2021, limiting this comparison to structure. In [Xue](https://m.thepaper.cn/newsDetail_forward_22998211), rebuttal left causation unproved and the platform showed due care. This only tests Article 69.

No reviewed case establishes an entire row. Run `lake build CnLaw.Findings.PublicInformationLiability`.
