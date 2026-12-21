# 天龙八部 · Lean 4

[![Lean](https://github.com/LiuMengxuan04/tianlong-lean/actions/workflows/lean.yml/badge.svg)](https://github.com/LiuMengxuan04/tianlong-lean/actions/workflows/lean.yml)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

**如果阿朱没有易容，青石桥那一掌还打得出去吗？**

把第 23 回里阿朱易容的事实删去，保留她认亲和赴约的记录。Lean 能走到桥头，却会拒绝下一步。把这条事实放回去，故事就能从剑湖宫一直走到雁门关，再走到慕容复的帝王梦。

本项目用 Lean 4 建模金庸《天龙八部》修订版的五卷五十回。当前有 **255 个事件、89 名出场人物、21 条定理**。每回都有可执行的事件，选取主要情节、关键支线和身世揭示。未逐句转录原著，也未穷举每个动作、对话和人物。

[五十回事件索引](docs/INDEX.md) · [剧情定理](Tianlong/Proofs.lean) · [血缘推理](Tianlong/Kinship.lean) · [模型说明与版本依据](docs/MODEL.md) · [贡献指南](CONTRIBUTING.md)

## 跑一次全书

准备好 [Elan](https://github.com/leanprover/elan) 和 Git。仓库用 `lean-toolchain` 固定 Lean 4.36.0，无需 Mathlib。

```sh
git clone https://github.com/LiuMengxuan04/tianlong-lean.git
cd tianlong-lean
lake build
lake env lean Tests.lean
lake exe tianlong check
```

预期输出为 `通过  50 回 · 255 个事件 · 89 名出场人物`。编译会核验定理，测试会尝试破坏几条剧情约束。

## 从一个问题开始

| 想查什么 | 运行命令 |
| --- | --- |
| 五十回分别写了什么 | `lake exe tianlong list` |
| 青石桥前后发生了什么 | `lake exe tianlong chapter 23` |
| 乔峰改名后还有哪些戏份 | `lake exe tianlong person 乔峰` |
| 误杀事件需要哪些条件 | `lake exe tianlong event 2304` |
| 哪些前件通向折箭之誓 | `lake exe tianlong trace 5005` |
| 少室山大会后还有哪些身份和关系 | `lake exe tianlong state 42` |
| 删掉珍珑破局，哪些事件无法保留 | `lake exe tianlong without 3104` |

事件编号的末两位是回内序号。输入 `event 2304`，可以看到第 23 回第 4 个事件的三个条件。萧峰仍误认段正淳为带头人，阿朱正假扮段正淳，萧峰掌握降龙十八掌。前两项在后续事件中撤销。

## 证明了什么

- **全书回放**。五十回连续非空，局部编号无缺口。每一步的前件已经发生，所需事实存在，所有在场人物当时还活着。
- **血缘和认知**。段誉所认之父在第 48 回改变。由独立的谱系表可推出，他与段正淳的五个女儿逐一不同父。每一次录入的生父、生母揭示都与谱系相符。
- **身份变化**。第 38 回末虚竹同时有三个身份。到第 42 回，三兄弟的结义关系以及萧峰、虚竹的身世已经揭明。
- **结局**。辽帝获释，终身不侵宋之誓仍在。萧峰身故，段誉和虚竹在世，慕容复的复国谋划变成帝王幻梦。

[通用定理](Tianlong/Laws.lean)对任意事件序列成立。[剧情定理](Tianlong/Proofs.lean)针对这份模型，由 Lean 内核计算验证。两类证明都不使用 `sorry`、自定义公理或 `native_decide`。

## 如何理解删去一个事件

`without` 保留顺序，跳过指定事件，再逐项过滤不满足前提的事件。删除珍珑破局后，虚竹无法按这条路线获得传承，原来的合擒辽帝和折箭路线也随之中断。删除天宁寺解围则仍能走到珍珑破局。

这是对**已编码路线**的检验。它不搜索替代结局。前件、人物、武功和叙述顺序都来自人工解读，Lean 不能自行确认某条记录忠于原著。发现错回、漏项或过强依赖时，欢迎按编号提出修订。

## 授权

项目原创代码和文档采用 [MIT](LICENSE) 许可证。小说及其原有表达的权利归原权利人所有。本项目是独立的读者研究，未收录小说正文。
