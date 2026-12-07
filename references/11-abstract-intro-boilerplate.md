# 11 · Abstract & Introduction Boilerplate（摘要与引言的八股模板）

> 从两篇已定稿的控制类论文里提炼出的**可填空模板**。
> 它们出自同一作者群、同一套母版，因此骨架可以直接照抄，槽位按自己的内容替换。

**和 `01-paper-structure.md` 的分工**：`01` 讲"为什么这样写"（判据、禁令、导师口径）；本文讲"具体怎么填"（句数、词数、句位、槽位）。**先读 01 理解规则，再用本文落笔。**

---

## 目录

1. [总则：两份模板的关系](#1-总则两份模板的关系)
2. [Abstract：七句定式](#2-abstract七句定式)
3. [Abstract 硬指标与自检](#3-abstract-硬指标与自检)
4. [Introduction：五段骨架](#4-introduction五段骨架)
5. [逐段句式模板](#5-逐段句式模板)
6. [贡献段：两种定式](#6-贡献段两种定式)
7. [凸显重要性的五个手法](#7-凸显重要性的五个手法)
8. [语言参数与禁用词](#8-语言参数与禁用词)
9. [空白骨架（直接填空）](#9-空白骨架直接填空)
10. [与既有规则的接口](#10-与既有规则的接口)

---

## 1. 总则：两份模板的关系

### 1.1 核心判断

**Introduction 靠「对比前人」立论；Abstract 一个前人都没有。**

```
Abstract = Intro 的贡献段 − 所有 "Compared with" + 开头一句 WHAT + 把三条压成 6–7 句
```

两篇实测：Intro 里 `Compared with` 出现多次，Abstract 里 **0 次**；Intro 引用 24–33 次，Abstract **0 次**。

### 1.2 两条不能混用的逻辑

| | Introduction | Abstract |
|---|---|---|
| 立论方式 | 逐段积累缺口，最后立框架 | 直接正面陈述 |
| 前人出现方式 | 成组列举 + 逐条否定 | 只在一个介词短语里出现一次，**无作者名、无编号** |
| 篇幅 | 800–1000 词，6–8 段 | 170–180 词，6–7 句 |
| 对比位置 | 占独立句 | **全部降级进从句**（`while` / `without` / `under`） |

**把 Intro 的对比句搬进 Abstract，是最常见的致命错误。**

### 1.3 顺序必须一致

Abstract 的技术叙述顺序 = Intro 三条贡献的顺序 = 建模 → 机制 → 合并+保证。

两篇都是这个顺序，摘要即"贡献段的去对比、保顺序版"。**顺序不一致，读者会以为你有两套贡献。**

---

## 2. Abstract：七句定式

### 2.1 句位表

| 句 | 功能 | 句式锚点 |
|---|---|---|
| S1 | WHAT | `This paper studies/focuses on 【问题全称】 for 【平台】 over 【场景】 under 【约束】, where 【关键结构关系一句话】.` |
| S2 | 唯一提及旧技术的位置 + 本文机制 | `To overcome the limitation of 【旧技术 A】 and 【旧技术 B】 relying on 【关键依赖】, we propose a 【机制】 that 【用什么替代什么】, such that 【部件 1】, 【部件 2】 and 【部件 3】 are only updated at 【时刻】.` |
| S3 | 第二块技术 | `A 【方法名】 scheme whose 【关键部件】 is a single 【技术】 approximates 【难解对象】 online without 【旧做法的代价】, and 【调什么】 is tuned only at 【条件】.` |
| S4 | 理论保证一：条件 + 界 | `The analysis gives/establishes 【条件】 for 【性质】 and 【界】 for 【性能指标】.` |
| S5 | 理论保证二：UUB | `【误差量】 is uniformly ultimately bounded under 【理论前提】.` |
| S6 | 仿真 | `Simulation results of 【配置】 verify/demonstrate 【效果 1】 while 【效果 2】.` |
| S7 | 可选 | `Simulations demonstrate that the proposed strategy strictly enforces 【约束】 while achieving 【目标】.` |

### 2.2 关键约束

**① S1 必须从"本文研究什么"起，不许从领域背景起。**

两篇都是 `This paper studies …` / `This paper focuses on …`。**不写「近年来，无人机得到了广泛关注」这类开场。**

**② S2 是全文唯一允许出现旧技术的地方，而且只作为"一个限制的名词"出现。**

`the limitation of 【旧技术 A】 and 【旧技术 B】 relying on 【关键依赖】`

- 不写作者名
- 不写编号
- 不引用
- 只出现一次

**③ S4 和 S5 必须拆成两句，不许堆成一句。**

一句说"条件 + 界"，一句说"UUB"。堆在一起读者抓不住保证的层次。

**④ S6 不超过 16 词，不写配置数字。**

不写"三个 follower 四个 leader"，不写收敛误差数值，不写图号。**摘要不承载任何可被检索的数值细节。**

**⑤ 对比意图一律降级进从句。**

合格（藏在伴随状语里）：

- `while achieving precise tracking`
- `without manually selecting basis functions`
- `under relaxed intermittent excitation conditions`

**不合格**：任何独立的 `Compared with …` 句、任何 `however` 句。

### 2.3 两篇的顺序差异（不必强求统一）

一篇是「机制 → 技术块 → 条件界 → UUB → 仿真」（6 句），另一篇是「构造 → 中间件 → 实现 → 优势 → 理论 → 仿真」（7 句）。

**共同点只有三条**：开头 WHAT、结尾仿真、中间每一块技术各有独立句子。**句数 6 或 7 都可以，但每个技术部件必须有自己的一句。**

---

## 3. Abstract 硬指标与自检

### 3.1 实测指标（两篇）

| 指标 | 论文一 | 论文二 | 建议区间 |
|---|---|---|---|
| 词数 | 175 | 173 | **170–180**（两篇只差 2 词，显然是刻意控的） |
| 句数 | 6 | 7 | **6–7** |
| 平均句长 | 29.2 | 24.7 | **25–29 词**（比 Intro 短，因为每句塞满名词短语） |
| `\cite` | 0 | 0 | **0** |
| `Compared with` | 0 | 0 | **0** |
| `however` | 0 | 0 | **0** |
| `proposed` | 1 | 2 | **1–2 次封顶** |
| `we / our` | 1 | 0 | **0–1** |
| 被动 `is/are …ed` | 1 | 4 | **2–4**（摘要偏被动、名词化） |

### 3.2 每句一个实义动词，不许撞车

两篇的谓语序列（各六到八个，无一重复）：

论文一：`studies` / `propose` / `approximates` / `gives` / `is bounded` / `verify`
论文二：`focuses on` / `is proposed` / `is synthesized` / `is developed` / `reduces` / `guarantees` / `proves` / `demonstrate`

**写完专门查一遍动词撞车。**

### 3.3 缩写：摘要里定义，允许与正文重复

摘要把 `ETM` / `STM` / `ESN` / `ADP` 全定义了一遍，正文又定义一次——**这是允许的**，因为摘要必须独立可读（检索库只存摘要）。

判据：**摘要里的每个缩写，当场给全称；不要指望读者去正文找。**

### 3.4 自检清单

```
□ 词数 170–180？句数 6–7？平均句长 25–29？
□ \cite = 0？"Compared with" = 0？"however" = 0？
□ 第一句是不是 "This paper studies/focuses on …"？
□ 旧技术是否只出现在一个 "To overcome the limitation of …" 结构里，且无作者名、无编号？
□ 每个技术部件是否都有独立的一句 "A … is proposed / is synthesized / is developed"？
□ 理论保证是否拆成"条件 + 界"和"UUB"两句？
□ 仿真句 ≤16 词？没提配置数字？没写"对比/消融"？
□ 六到八个谓语动词有没有重复？
□ 技术顺序是否等于三条贡献的顺序？
□ 所有对比意图是否都降级进 while / without / under 从句，没有独立成句？
```

---

## 4. Introduction：五段骨架

### 4.1 通用五段式

```
段① 领域 + 任务场景 + 任务对控制的具体要求 + 断言"现有方法不适用"     ← 缺口 0
段② 技术线 A 的家谱：3–5 篇一组列举 → 归类 → 逐条点弊端 → 归谬      ← 缺口 1
段③ 技术线 B 的家谱：同上（正交的另一条线）                          ← 缺口 2、3
段④ "To address / Motivated by the above" + 框架要素逐句点名          ← 立论
段⑤ 三条贡献（固定句式）                                            ← 对账
```

### 4.2 段②和段③必须是「互相不能替代」的两条线

这是整篇立论的地基。两篇的结构都是：

- **控制目标 / 几何任务缺口** × **实现手段缺口**（算力、激励、通信）

两条线画成直角：任何一条单独解决都不够，必须两者同时。**选题阶段就该把这两条线定下来，再动笔。**

判据：**如果读者能说"那我用甲解决第一个，用乙解决第二个不就行了"，说明这两条线不正交，或者缺了归谬句。**

### 4.3 每段结尾都在往立论点推

**Introduction 里没有一个描述性结尾。**

每一段的最后一句都要么指向"还留着一个问题"，要么指向"因此本文要做什么"。段末写成"综上所述，该方向研究前景广阔"这类，整段就白写了。

---

## 5. 逐段句式模板

### 5.1 段① 领域落地 + 缺口 0

```
【大领域】provide(s) a useful framework for 【做什么】.
As a typical 【大领域】, 【具体平台】is widely used in 【应用 1】, 【应用 2】, 【应用 3】, and 【应用 4】
because 【能力 1】, 【能力 2】, and 【能力 3】[c].
For 【具体平台】, 【核心技术】drives 【谁】into 【什么数学对象】, which matches missions where
【任务原型 1】, 【任务原型 2】, or 【任务原型 3】[c].
【核心技术】of 【具体平台】has therefore been extensively studied.

However, for 【本文特有的一类任务】, such as 【场景 a】, 【场景 b】and 【场景 c】, the 【执行者】need to
first 【动作 1】, which 【作用 1】, and then 【动作 2】inside 【对象】.
【两个对象】have 【结构关系】and 【任务 1】and 【任务 2】must hold at the same time.
The aforementioned 【任务名】problem is challengeable, neither 【旧方法 A】nor 【旧方法 B】is directly
applicable.
```

**四条要点**

1. **场景必须 3 个，且是同一结构的不同物理外衣。** 三个场景共用一套数学要求 → 读者立刻信"这是通用问题不是个案"。
2. **`first … then … at the same time` 是全段的技术负载**：它同时讲清"嵌套"和"并行"两件事。
3. **结尾用 `neither A nor B is directly applicable`**，不要用 `has been widely studied` 收尾（那是第 4 句的活儿，别重复）。
4. **`extensively studied` 全篇只用一次**，且要带 `therefore`。

### 5.2 段② 技术线 A：四拍

**第一拍 · 列举（建家谱，不是流水账）**

```
【子方向 1】has been studied for 【维度 1】[c], 【维度 2】[c], and 【维度 3】[c].
Related studies on 【子方向 2】address 【维度 4】[c], 【维度 5】[c], and 【维度 6】[c].
【方法族 3】has also been used for 【子方向 3】with 【条件 1】[c] and 【条件 2】[c].
```

一排 3 个、一排 3 个、一排 2 个，每排一个维度。

**禁止**：`A 做了 [1]，B 做了 [2]，C 做了 [3]` 这种逐篇罗列。要写成"**这一族在三个维度上有成果**"。

**第二拍 · 归类 + 转折（一句话把整族判掉）**

```
These studies establish useful results for 【领域】, but there are limitations that make them
inapplicable for the previously mentioned 【任务名】.
```

同功能变体：

- `Most existing 【X】 assume 【假设】. In practical missions, however, 【反例】.`
- `Despite these advances in existing results, 【本文要做的整合】remains an open issue.`

**第三拍 · 逐条点弊端（平行结构）**

```
Specifically, 【方法 A】ensures that 【能做到 X】but lacks the capability to 【做不到 Y】.
【方法 B】drives 【对象】toward 【目标】, but fails to guarantee that 【约束 Z】.
```

两个分句必须**同构不同词**：`ensures / lacks`、`drives / fails to guarantee`。

平行结构的价值：读者会自动做减法 —— 甲的正贡献 vs 乙的正贡献，甲的缺失 vs 乙的缺失，四个格子摆齐，缺口就是唯一剩下的那一格。

**第四拍 · 归谬（必须写）**

```
For the considered 【任务名】, a straightforward idea is to apply 【A】first and 【B】subsequently [c],
but because their control objectives fundamentally conflict, the resulting 【组合方案】cannot ensure
【安全 / 性能要求】.
Thus, it is still challengeable to design control strategy for 【任务名】.
```

**这是全篇性价比最高的一句。** 它先替审稿人想到"你不就是把两篇拼一起吗"，然后回答"拼不了，因为目标冲突"。最省事的反驳被提前消掉，后面框架的必要性就不用再论证。

### 5.3 段③ 技术线 B：每跳都是"新技术 → 新代价 → 新的未研究点"

```
① 【技术 T】circumvent(s) the need for 【难解对象】by 【机制】[c].
② Related designs have been applied to 【应用 1】[c], 【应用 2】[c], …, and 【应用 k】[c].
③ These implementations rely on 【关键依赖】[c], and some require 【额外部件】[c].
④ This poses a critical limitation for 【本文平台】, where 【平台约束】, 【后果 1】and 【后果 2】[c].
⑤ To alleviate this, 【改进技术】fixes 【固定部件】to 【降低什么】[c].
⑥ A further challenge is 【理论条件】. Along 【闭环轨迹】, 【量】loses 【性质】as 【误差】converge to
   zero precisely when 【任务成功】.
⑦ Enforcing 【条件】requires 【代价手段】, which 【副作用 1】and 【副作用 2】.
⑧ 【缓解 1】can mitigate this by 【机制】[c], while 【缓解 2】relaxes 【条件】[c].
⑨ Despite these advances, 【本文要做的整合】remains an open issue.
```

**结尾必须是 `remains an open issue` / `remains unaddressed`，不是"所以我们改进了"。** 立论留给段④。

### 5.4 段④ 总纲：把框架拆成逐要素的句子

**极简版（约 30 词）**

```
Motivated by the above observations, this work studies the 【问题全称】for 【平台】over 【场景】with
【扰动/约束】. The main contributions are summarized as follows.
```

**逐要素版（约 150 词，推荐）**

```
To address the above mentioned issues, this paper develops a 【方法全名】framework for 【平台】based on
【核心构造】.
The 【要素 1】represents 【它是什么】.
The 【要素 2】is derived by 【怎么来的】, ensuring 【性质】while 【可调参数】determines 【自由度】without
disrupting 【不能破坏的旧性质】.
To capture 【任务动态性】, the 【要素 3】is formulated as 【数学形式】, with 【系数】reflecting
【物理含义 1】, 【含义 2】, 【含义 3】, or 【含义 4】.
For 【实现层面】, a 【技术】approximates 【难解对象】, updating 【什么】via 【数据】.
This architecture seamlessly integrates 【要素 1】, 【要素 2】, 【要素 3】, and 【要素 4】into a unified
framework.
The main contributions are as follows.
```

**三条要点**

1. **每句一个名词，谓语只用 `represents` / `is derived by` / `is formulated as` / `approximates`。** 总纲里不放动词描述过程，只放"每个部件是什么"。
2. **必带一句 `without disrupting 【旧性质】`。** 提前回答"你加了个新约束，会不会把原来的收敛性搞坏"。
3. **`This architecture seamlessly integrates A, B, C, and D into a unified framework.` 是定式句**，留着用。

---

## 6. 贡献段：两种定式

### 6.1 压缩版（出货形态，60–90 词/条）

```
【编号】). 【冠词】A【方法/框架/机制名】is proposed/designed/developed to 【解决什么子问题】, where
【内部构造一句话】.
Compared with 【前人集合，2–3 篇】, where/which 【旧方法的做法与代价】, the proposed 【做法】such that
【我们的收益】.
```

**核心句式（两篇唯一共用的）**：

```
Compared with …, where / which + 旧方法的做法与代价, the proposed … such that + 我们的收益
```

`where` / `which` 从句装"旧方法的边界"，主句装"我们的能力"。**一句话同时完成对比和凸显，不占两句话的篇幅。**

**每条必须含三元组**：旧方法 / 旧代价 / 新收益。缺三元组的那条，就是最弱的一条。

### 6.2 展开版（"甲弊端 + 乙弊端 + 我们弥补"）

这就是"我们提出什么 → 前人甲做了什么 → 前人乙做了什么 → 甲有什么弊端、乙有什么弊端 → 然而我们的设计弥补了什么"的完整槽位版：

```
【编号】). 本文提出【A，方法全名】，以解决【子问题：一句话，含任务条件】。
【前人甲】通过【方法甲】实现了【能力甲】[c]；【前人乙】通过【方法乙】实现了【能力乙】[c]。
然而，【方法甲】在【条件/场景】下【弊端甲：一句，落到后果】；【方法乙】虽然【优点】，但
【弊端乙：一句，落到后果】。
为此，本文【设计要素：机制层面的一句话】，使【收益 1】而不牺牲【收益 2】。
```

写成一整段（建议形态，110–130 词）：

```
(1) This paper develops 【A】 to 【solve 子问题】, where 【内部构造一句话】.
【甲】 achieves 【能力甲】 by 【方法甲】[c], and 【乙】 achieves 【能力乙】 by 【方法乙】[c].
However, 【方法甲】 cannot 【弊端甲】 under 【本文的条件】, and 【方法乙】, though 【优点】,
【弊端乙：会导致什么后果】.
The proposed 【A】 instead 【机制】, so that 【收益 1】 while 【收益 2】 is preserved.
```

### 6.3 三条贡献的「错位」规则（否则互相踩）

| 槽位 | 该放什么 |
|---|---|
| 贡献 1 | **问题建模层**：把任务重新定义成框架 / 形式 |
| 贡献 2 | **中间件层**：补上让框架能跑的那一块 |
| 贡献 3 | **统一/保证层**：把前两块合成闭环 + 理论保证 + 验证 |

**建模 → 机制 → 合并+保证。顺序不能倒**，因为贡献 2 要引用贡献 1 的名词，贡献 3 要引用 1、2 的名词——三段之间是依赖链，读者顺着读不会回头。

判据：**如果三条贡献调换顺序后读起来没差别，说明它们之间没有依赖，也就没有形成链条。**

### 6.4 贡献段三条结构纪律

1. **每条长度接近，极差 ≤20 词。** 长度不齐，读者会以为短的那条是凑数。
2. **每条一个自足的子问题，不许三条共用一个。** 共用就是其实只有一条贡献。
3. **贡献段最后写**（见 `01` 4.10）。写完全文再回来压这五段，才知道每条真正的卖点是什么。

---

## 7. 凸显重要性的五个手法

按性价比排序：

| # | 手法 | 句式锚点 | 为什么有效 |
|---|---|---|---|
| 1 | **归谬反例**：主动立起最省事的方案再打倒 | `a straightforward idea is to apply A first and B subsequently [c], but because their control objectives fundamentally conflict, …` | 提前消灭"你不就是拼两篇"的审稿意见 |
| 2 | **抽象升维**：把具体缺陷说成全领域的认知错误 | `X is a property of the entire closed-loop rather than of Y alone, which motivates a Z in which …` | 从"补洞"升级为"纠错"，贡献量级被抬高 |
| 3 | **代价传导**：别人的代价发生在我的平台上 | `This poses a critical limitation for 【平台】, where … draining onboard computation and limiting flight endurance [c].` | 平台属性不可反驳 —— 不是"他们做得差"，是"他们的做法在我的平台上必然付代价" |
| 4 | **悖论绑定**：理论条件的失效时刻 = 任务成功的时刻 | `the regressor loses excitation … precisely when the mission succeeds` | "必须解决"从工程权衡变成逻辑必然 |
| 5 | **不破坏声明**：加新约束时声明旧性质不动 | `while a tunable factor determines 【新自由度】 without disrupting 【旧性质】` | 回答"你会不会把收敛性搞坏" |

**第 2 条最狠**：你不是补了一个洞，你是纠正了全领域的一个认知错误。**这种句子值得专门为它找一个物理/任务层面的解释。**

---

## 8. 语言参数与禁用词

### 8.1 Introduction 实测指标

| 指标 | 论文一 | 论文二 | 建议 |
|---|---|---|---|
| 正文词数 | 804 | 968 | **800–1000** |
| 实质段数 | 9（含贡献 3 段 + 符号 1 段） | 7 | **6–8** |
| 句数 | 25 | 35 | 25–35 |
| 平均句长 | 32.2 | 27.7 | **28–32 词** |
| 中位句长 | 27 | 23 | 23–28（少量长句撑节奏） |
| 超过 40 词的句子占比 | 16% | 14% | **≤15%** |
| `\cite` 次数 | 24 | 33 | 24–33 |
| 独立文献数 | 22 | 23 | **20–25** |
| 引用密度 | 3.0 / 100 词 | 3.4 / 100 词 | **3–3.5 / 100 词**（≈ 每 2–3 句一个 cite） |
| 贡献段每条词数 | 76 / 79 / 81 | 86 / 64 / 92 | **每条 60–90，极差 ≤20** |
| 第一人称 | 1 次 `We` | 0 次 | **几乎不用** |

### 8.2 人称规矩

- 立论点用 `this paper` / `this work`
- 贡献条目用被动或 `A … is proposed`
- **只有理论结论那条用 `we`**（`We establish …`）
- 全文 Intro 里 `we` 出现 **0–1 次**

**中文习惯的"我们提出了"翻成英文时，一律改成 `A … is proposed` / `This paper develops …`。**

### 8.3 禁用词（两篇实测）

| 套话 | 结论 |
|---|---|
| `has been widely studied` | 允许，**只在段①收尾用一次**，且要带 `therefore` |
| `extensively studied` | 同上，二选一 |
| `in recent years` | **禁用**（两篇 0 次） |
| `plays an important role` | **禁用** |
| `state-of-the-art` / `novel` / `cutting-edge` | **禁用**（两篇 0 次） |

### 8.4 可以放心用的「高级套话」

`is still challengeable` / `remains an open issue` / `remains unaddressed` / `is not directly applicable` / `poses a critical limitation` / `lacks the capability to` / `fails to guarantee` / `which motivates` / `To address the above mentioned issues` / `Motivated by the above observations`

**注意**：其中 `challengeable` 不是标准英语（native 会写 `challenging`）；`Compared with existing ADP implementations typically rely on …` 这类缺 `which` 的写法也是瑕疵。**别抄这两处。**

---

## 9. 空白骨架（直接填空）

### 9.1 Abstract

```
\begin{abstract}
This paper studies 【问题全称】 for 【平台】 over 【场景】 under 【约束】, where 【结构关系一句话】.
To overcome the limitation of 【旧技术 A】 and 【旧技术 B】 relying on 【关键依赖】, we propose a 【机制】
that 【用什么替代什么】, such that 【部件 1】, 【部件 2】 and 【部件 3】 are only updated at 【触发时刻】.
A 【方法名】 scheme whose 【关键部件】 is a single 【技术】 approximates 【难解对象】 online without
【旧做法的代价】, and 【调什么】 is tuned only at 【条件】.
The analysis gives 【条件】 for 【性质】 and 【界】 for 【性能指标】.
【误差量】 is uniformly ultimately bounded under 【理论前提】.
Simulation results of 【配置】 verify the effectiveness of the proposed method.
\end{abstract}
```

### 9.2 Introduction

```
\section{Introduction}

【大领域】provide(s) a useful framework for 【简述】. As a typical 【大领域】, 【平台】is widely used in
【应用 1】, 【应用 2】, 【应用 3】, and 【应用 4】because 【能力 1】, 【能力 2】, and 【能力 3】[c].
For 【平台】, 【核心技术】drives 【对象】into 【数学对象】, which matches missions where 【任务原型 1】,
【任务原型 2】, or 【任务原型 3】[c]. 【核心技术】of 【平台】has therefore been extensively studied.

However, for 【本文任务类型】, such as 【场景 1】, 【场景 2】and 【场景 3】, the 【执行者】need to first
【动作 1】, which 【作用 1】, and then 【动作 2】inside 【对象】. 【对象 1】and 【对象 2】have 【结构关系】
and 【要求 1】and 【要求 2】must hold at the same time. The aforementioned 【任务名】problem is
challengeable, neither 【旧方法 A】nor 【旧方法 B】is directly applicable.

【子方向 1】has been studied for 【维度 1】[c], 【维度 2】[c], and 【维度 3】[c]. Related studies on
【子方向 2】address 【维度 4】[c], 【维度 5】[c], and 【维度 6】[c]. 【方法族 3】has also been used for
【子方向 3】with 【条件 1】[c] and 【条件 2】[c]. These studies establish useful results for 【领域】,
but there are limitations that make them inapplicable for 【任务名】. Specifically, 【方法 A】ensures
that 【能做到 X】but lacks the capability to 【做不到 Y】. 【方法 B】drives 【对象】toward 【目标】, but
fails to guarantee that 【约束 Z】. For the considered 【任务名】, a straightforward idea is to apply
【A】first and 【B】subsequently [c], but because their control objectives fundamentally conflict, the
resulting 【组合】cannot ensure 【要求】. Thus, it is still challengeable to design control strategy
for 【任务名】.

Another important issue is 【第二条正交缺口，一句话点明】. 【技术 T】circumvent(s) the need for
【难解对象】by 【机制】[c]. Related designs have been applied to 【应用 1】[c], 【应用 2】[c], …,
and 【应用 k】[c]. These implementations rely on 【依赖】[c], and some require 【额外部件】[c]. This
poses a critical limitation for 【平台】, where 【平台约束】, 【后果 1】and 【后果 2】[c]. To alleviate
this, 【改进技术】fixes 【固定部件】to 【降低什么】[c]. A further challenge is 【理论条件】. Along
【闭环轨迹】, 【量】loses 【性质】as 【误差】converge to zero precisely when 【任务成功】. Enforcing
【条件】requires 【代价手段】, which 【副作用 1】and 【副作用 2】. 【缓解 1】can mitigate this by
【机制】[c], while 【缓解 2】relaxes 【条件】[c]. Despite these advances, 【本文要做的整合】remains
an open issue.

To address the above mentioned issues, this paper develops a 【方法全名】framework for 【平台】based on
【核心构造】. The 【要素 1】represents 【是什么】. The 【要素 2】is derived by 【怎么来的】, ensuring
【性质】while 【可调参数】determines 【自由度】without disrupting 【旧性质】. To capture 【动态性】,
the 【要素 3】is formulated as 【形式】, with 【系数】reflecting 【含义 1】, 【含义 2】, 【含义 3】, or
【含义 4】. For 【实现层面】, a 【技术】approximates 【难解对象】, updating 【什么】via 【数据】. This
architecture seamlessly integrates 【1】, 【2】, 【3】, and 【4】into a unified framework. The main
contributions are summarized as follows.

1). A 【方法/框架】is proposed to 【子问题 1】, where 【构造】. Compared with 【甲[ca]】and 【乙[cb]】,
where only 【旧能力】is achieved, 【新能力】is/are embedded in the proposed framework such that 【效果】.

2). A 【机制/协议】is designed to 【子问题 2】. Based on it, 【中间件】is introduced that can transform
【要求 1】and 【要求 2】into 【可处理的数学形式】, which is the key to achieve 【总目标】. Moreover,
different from [cc], where 【旧做法与代价】, the proposed 【新做法】, so that 【收益】.

3). The 【四类误差/项】are formulated into a unified 【框架类型】, which overcomes the limitations of
existing works [cd],…,[cg] that only focus on 【旧范围】. Under 【数据/秩/激励条件】, the analysis
establishes 【理论结论】of 【各误差】. Comparative and ablation studies on 【配置】further indicate
that the proposed scheme sustains 【旧目标】while eliminating 【旧代价】.
```

---

## 10. 与既有规则的接口

### 10.1 本文填空，01 判对错

| 本文 | 01 里对应的判据 |
|---|---|
| §2 Abstract 七句定式 | `01` §3 Abstract（四条禁令：无文献、不从背景起、不写贡献列表、不写数值） |
| §6 贡献段两种定式 | `01` §4（65–90 词、`We develop/design/propose`、按主贡献排序、不算创新的清单） |
| §4 Introduction 五段骨架 | `01` §5（由宽到窄、gap 逐层推出、文献按线索组织、场景压到 3–5 句） |
| §7 五个手法 | `01` §9（创新点定位与"能被实验看见"） |
| §8.3 禁用词 | `02` §6 逐词否决清单 / §7 禁词表 |

**两者都读，冲突时以本文的量化指标为准，定性判据以 `01` 为准。**

### 10.2 已裁决的两处口径

| 潜在冲突 | 裁决 |
|---|---|
| `01` §4 说贡献段 65–90 词；本文实测出货形态是 60–90 词、极差 ≤20 | **区间取 60–90，另加"三条极差 ≤20"这条硬约束**。65 是理想中位，60 是下限 |
| `01` §3 说 Abstract 走五段因果链；本文是六七句定式 | **同一件事的两种描述**：五段是逻辑序列（问题→方法→模块→性质→仿真），六七句是断句方式。**S1=问题，S2–S3=方法+模块，S4–S5=性质，S6=仿真**，一一对应 |

### 10.3 摘要与引言的唯一分界线

**Abstract 里不许有 `Compared with`。**

这条是本文最锋利的一句，也是两份模板唯一不能互相借用的地方。写摘要时把这句话贴在屏幕上。
