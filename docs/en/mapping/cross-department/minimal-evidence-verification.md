# What can the parties challenge if they receive only a computation result?

[中文](../../../mapping/cross-department/minimal-evidence-verification.md) · [Lean proofs](../../../../CnLaw/Findings/MinimalEvidenceVerification.lean)

An interpretation for legal review. A platform holds records of a disputed automated decision mixed with other people's data. A court can separate **what to preserve, who checks it and what the parties see**. Each of the three procedures below can allow meaningful review under specified conditions. Each can also fail. Define the issue first, then identify what the court, reviewers and parties each need.

## Two scores of 62

Suppose a score of 60 passes and a disputed item adds five points. A starts at 57 and receives the points. B starts at 62 without them. Even if both scores are notarized and the notarization stands unrebutted, the scores show only that both passed. Removing the disputed item reverses only A's decision.

| Question | Computed information for the parties, assuming all other safeguards | What still needs checking |
| --- | --- | --- |
| Did this person pass? | Pass or fail | Link to the person, decision and historical version |
| Did the item change the decision? | Outcome and whether removal reverses it | Other inputs and rules held fixed, ability to contest omissions or substitutions |
| Did the person beat a competing applicant? | Both answers above may be insufficient | If the outcome depends on the other person's status, revisit the question, audience and necessary scope |

`Determines` requires any two histories with the same visible information to give the same answer. Reversing the relation tests whether a disclosure stays within a justified limit. `report_iff` and `scope_tests` check both directions for all histories. `exact_scope` applies only to the four report formats and the strict limit in this example. Explanations of rules, errors and procedures for objections remain separate requirements.

`changed_iff` proves that a reversal requires the disputed item and a base score from 55 through 59, and that these conditions suffice. In `ranking_needs_review`, a passing candidate wins only if another applicant has not taken the place. No output that hides this distinction entirely can settle the question. Consider a separate reviewer with restricted access before disclosing another person's file. The scores are hypothetical.

## What may a court require?

1. **Identify the procedure.** [Civil Procedure Law](https://ipc.court.gov.cn/zh-cn/news/view-6231.html) arts. 67 and 70 cover investigation and assistance. Arts. 79 and 83 address appraisal and inspection. The [SPC interpretation](https://ipc.court.gov.cn/zh-cn/news/view-6228.html), arts. 94–96, distinguishes applications from investigation on the court's own initiative. In pending litigation art. 84 separately requires a risk of loss or later difficulty obtaining the evidence. Querying existing records, rerunning a historical model and building an execution environment impose different burdens. Authority, necessity and feasibility for the latter two require separate examination. The model infers no general duty to develop tools.
2. **Preserve a reviewable record.** [SPC civil evidence provisions](https://www.court.gov.cn/zixun/xiangqing/212721.html), art. 23, applies when a court collects or preserves electronic data. Request the original medium. If providing it presents real difficulty, a copy may be supplied and the court must record its origin and production in the investigation record. Art. 27 calls for a preservation record. Document how to verify historical inputs, version, query bounds and results. A current run may differ. Art. 15 separately governs originals submitted by parties. Authenticity under arts. 93–94 leaves relevance and weight open.
3. **Make objections testable.** Civil Procedure Law art. 71 and the interpretation, arts. 103–105, protect secrets and privacy while allowing the parties to test the evidence. Here the material is disputed and must be presented. The parties should be able to question provenance, method, relevance and weight and seek a check of a specific input. Private presentation, limited access and supervised rechecking are possible arrangements. For appraisals, art. 34 of the evidence provisions also requires examination by the parties of the appraisal materials. A judge or technician looking at the records alone does not establish compliance. Prior acknowledgment explained at trial is outside this example.
4. **Check collection and later use separately.** [Personal Information Protection Law](https://www.cac.gov.cn/2021-08/20/c_1631050028355286.htm) art. 6(1) addresses purpose, direct relation and the impact on individual rights. Art. 6(2) limits collection. Art. 34 limits state organs to their powers, procedures and necessary scope. The platform needs a basis under art. 13 and appropriate retention and security under arts. 19 and 51. Local processing can read too much. Repeated queries or linkage with external data can identify others. Third-party personal information and personal privacy under art. 71 require separate analysis.

For network data, [art. 9 of the Network Data Security Management Regulations](https://xzfg.moj.gov.cn/front/law/detail?LawID=1734) requires safeguards. For covered recommendation services, see also [the algorithmic recommendation provisions, arts. 2 and 16](https://www.cac.gov.cn/2022-01/04/c_1642894606364259.htm) on scope and public information. General disclosure leaves open which data and rules were used in one decision. Neither provision specifies a technology for this evidentiary task.

## Testing each procedure

Assume lawful authority, a reviewable historical record and actual examination by the parties in private. Each cell describes a potential failure. The procedures can be combined.

| Procedure | Authenticity review and historical link | Effective challenge | Protection of others |
| --- | --- | --- | --- |
| Local query | Keep the snapshot and query log. A current screenshot may omit the filters used | Allow objections to the filters. Court-only access with no opportunity to object fails | Bound the population, dates and fields. Reading unrelated records fails |
| Trusted execution environment | Verify configuration and input-output links. Using a later model still fails | Explain run conditions. No direct or supervised check fails | Limit exports and repeated queries. Revealing an irrelevant third-party flag fails |
| Verifiable result alone | Check the exact proposition. Verifying a different rule fails | Explain input scope and comparison. No explanation or review channel fails | Check combined outputs. Residual identification of unrelated people fails |

`result_without_record` distinguishes limiting **delivery to the parties** from leaving even the court without a reviewable record. In the positive case, parties learn the method, can object and receive feedback. The computation and environment checks are external evidence inputs. Lean does not certify a device, production system or appraisal.

## Comparing the two minima

[Art. 27(3) of the evidence provisions](https://www.court.gov.cn/zixun/xiangqing/212721.html) requires the least impact on the holder's interests consistent with preservation. The holder may face downtime or exposure of business secrets. Other people face access, identification and reuse. Suppose lower ranks mean less impact. A local query ranks (1, 2) and a restricted environment (2, 1). If these alone qualify, `split_minima` proves there is no joint minimum. Narrowing the local query could justify a fresh comparison. This result establishes neither priority nor a statutory conflict.

- `selection_iff` reuses the conditions for preservation during proceedings. Compare options for the same purpose, audience and disclosure limit. A lighter option known to miss the issue cannot displace a necessary check. Uncertain feasibility can leave the comparison unresolved. The list and rankings need justification in each case.
- `reviewed_iff` separately checks actual presentation, challenge and confidentiality. The three statuses mean the model's conditions hold, a condition fails or verification remains pending. Failure does not by itself exclude evidence, establish obstruction or trigger liability. Passing does not establish causation of loss.

## How far do the cases go?

- [SPC (2020) Zhi Min Zhong 1164](https://ipc.court.gov.cn/zh-cn/news/view-1408.html) records pre-action inspection in 2016. The lower court ran commands on six servers and five computers sampled at an agreed rate and recorded screenshots. It illustrates bounded inspection without validating every sample.
- [SPC (2022) Zhi Min Zhong 1592](https://ipc.court.gov.cn/zh-cn/news/view-4657.html) records refusal of an on-site check of whether software could produce data and curves corresponding to eight products. The request tested a specific defence. It imposes no general duty to build tools.
- [Hangzhou Internet Court, second case in its 25 January 2019 account](https://m.thepaper.cn/newsDetail_forward_2912071). The claimant used a trusted execution interface to capture a web page, source code and logs. The court also examined qualifications, origin, generation, transmission and integrity. The account identifies no docket number or order to deploy equipment.
- [SPC (2021) Zhi Min Zhong 2365](https://ipc.court.gov.cn/zh-cn/news/view-3837.html) accepted the authenticity of a notarization process and a website's back-end page while reserving relevance and weight for assessment with the whole record. It did not rule on the sufficiency of a standalone computation proof.
- [Guangdong courts, personal information case 4, Tian v property manager](https://www.gdcourts.gov.cn/gsxx/quanweifabu/anlihuicui/content/mpost_1388509.html) examined identifiability after masking fields. The case concerned posting a judgment. Its relevance here is limited to residual identification.
