# 公开个人信息再利用时，免责与损害赔偿能否同时成立？

模块 CnLaw.Findings.PublicInformationLiability，命名空间 CnLaw.Findings.PublicInformationLiability

[Lean 源码](../../../CnLaw/Findings/PublicInformationLiability.lean) · [复核线索](../../../data/defect_findings/public-information-liability.json) · [English](../../en/mapping/cross-department/public-information-liability.md)

一张公开名单可以转载，是否也能据此免除错误关联他人的赔偿责任？先固定自然人、处理者、信息、行为、时点、损害和赔偿请求。若免责评价指向收集，而赔偿请求针对失实展示，两条指令可以分别满足。若评价对象相同，把初步免责和赔偿触发各自当作终局指令，才可能没有共同答案（`incompatible_iff`）。这项试验没有确定哪条规则优先。

## 法源和判断顺序

- [民法典](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2023/art_60fb3863b7364b759123a42d1df568ca.html)自 2021 年 1 月 1 日施行。第 1036 条第 2 项要求合理处理自行公开或其他已合法公开的信息，明确拒绝、侵害重大利益各自排除该项。初评暂不吸收第 1035 条第 1 款第 4 项的合法性审查。第 1 项另看同意范围与合理性，第 3 项另看保护目的与合理性。任何其他项独立成立均须重算（`otherGrounds`）。
- [个人信息保护法](https://www.cac.gov.cn/2021-08/20/c_1631050028355286.htm)自 2021 年 11 月 1 日施行。本题限两法共同适用且排除其他独立处理事由的场合。第 13 条第 1 款第 1、6 项及第 2 款、第 14、27 条分别核对本处理的有效同意和公开信息路径。即使超出合理范围或已遭拒绝，重大影响下的同意检查仍保留（`outsideScope`、`refusal`）。重大影响、侵害重大利益、损害各自取证。
- 第 69 条第 1 款复用 [既有模型](../../../CnLaw/Semantics/Economic/PersonalInformation/PenaltyLiability.lean)。拆开侵害、损害和因果，另检验处理者不能证明无过错。摘要未披露无过错举证结果时保留未定。未触发不推出免责，损害成立与第 2 款数额分开（`provisionPaths`、`damages_iff`、`proofBoundary`、`independentEvidence`）。
- [民法典总则编解释第 1 条第 2 款](https://www.court.gov.cn/zixun/xiangqing/347221.html)自 2022 年 3 月 1 日施行。同一民事关系上，须识别其他民事法律是否细化民法典。[最高法刊载的麦某波案解读](https://www.court.gov.cn/zixun/xiangqing/471171.html)将第 13 条第 1 款第 6 项视为细化。能否将两处合理性完全对齐，仍需论证。举证分配和反驳参照[民诉法解释（2022 年修正）第 90、91、108 条](https://ipc.court.gov.cn/zh-cn/news/view-6228.html)，区分审理后举证不能和公开摘要缺项。[网络侵害人身权益规定（2020 年修正）第 9、11、12 条](https://www.court.gov.cn/zixun/xiangqing/282621.html)分别提示特定国家机关来源的失实发布、赔偿和合理维权开支，还需核对各条适用范围。

## 八组假设与案例核对

固定信息符合公开来源，民法初评合理，未明确拒绝、未侵害重大利益。同时独立输入侵害、损害、因果成立且未能证明无过错。仅余三项自由取值。编号为 899 加上合理范围成立时的 4、重大影响成立时的 16、有效同意成立时的 64。二值表中“否”均为否定，裁判未载的事实不能填作否。

| 编号 | 个保法范围合理 | 重大影响 | 有效同意 | 相反指令首次消失的条件及案例校验 |
|---|---|---|---|---|
| R899 | 否 | 否 | 否 | 核对处理基础后消失。麦某波案支持超范围，不能据案摘沉默填入无重大影响。 |
| R903 | 是 | 否 | 否 | 三步后仍在。杨某案拒绝前未认定侵权，梁某案要分开利用来源和错联输出。 |
| R915 | 否 | 是 | 否 | 核对重大影响下的同意后消失。小李案四项匹配，缺少民法免责认定。 |
| R919 | 是 | 是 | 否 | 同意检查即消失。小李案认定超范围，无法支持本行的范围合理。 |
| R963 | 否 | 否 | 是 | 对齐合理范围后消失。柴某某案一般协议不足以证明跨应用共享获有效同意。 |
| R967 | 是 | 否 | 是 | 三步后仍在。梁某案的质量义务另审，公开来源不能证明同意，更不能替代本行的侵害认定。 |
| R979 | 否 | 是 | 是 | 对齐合理范围后消失。小李案的原平台授权未覆盖本处理，不能将本行同意填真。 |
| R983 | 是 | 是 | 是 | 三步后仍在。麦某波案超范围且未经授权。即使另有有效同意，也要寻找同一处理侵害权益的依据。 |

`completeFamily` 刻画全部初始组合。`opposed_iff`、`familyCriteria`、`eightRows` 和 `interpretiveDifference` 依次比较分别评价、核对重大影响下的同意、要求有效同意或公开处理基础、再要求公开处理范围合理。四种读法分别保留 8、6、5、3 组，均只考察第 2 项。最后三组仍预设权益侵害。若对同一请求承认免责排除相应侵害，全部对立消失（`survivor`、`exclusionSuffices`）。这项前提留待法学复核。

## 案例定位和证据限度

- 广州互联网法院[小李诉 D 公司案](https://m.thepaper.cn/newsDetail_forward_24315887)二审维持，酌赔 800 元。只取公开执业资料、超范围、重大影响、未同意四项。原平台向他方提供信息另涉第 23 条。仅有 R915 匹配这四项（`liProjection`）。
- [麦某波案](https://www.court.gov.cn/zixun/xiangqing/471161.html)（2022）粤0192民初20966号，超范围画像且未告知，赔偿含合理开支。[后续解读第 6 条说明](https://ipc.court.gov.cn/zh-cn/news/view-6039.html)提及未经授权，并将影响评价为重大。仅取超范围与未经授权保留两行（`caseFilters`）。解读与裁判摘要分列。
- 北京互联网法院[杨某案，案例七](https://m.thepaper.cn/newsDetail_forward_29205833)在 2023 年 6 月 6 日拒绝前后分别判断，两段均排除八行（`distinctStages`）。[柴某某案](https://xinwen.bjd.com.cn/content/s691d3158d5de1e43099de6d8.html)限一般账号信息，法院认定告知不完整，同意无效。
- [梁某案](https://www.thepaper.cn/newsDetail_forward_27655040)（2021）粤01民终29639号区分公开来源和错误关联。错误于 2021 年 3 月发现并更正，只作结构对照。[薛某案](https://m.thepaper.cn/newsDetail_forward_22998211)中平台反证使因果未获证明，另认定已尽注意义务。该案只校验第 69 条的要件。

以上公开材料未能证实八行中任一行的全部前提。复验运行 `lake build CnLaw.Findings.PublicInformationLiability`。
