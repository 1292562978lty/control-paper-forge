# 04 · Typesetting（排版）

## 目录

1. [版面基座](#1-版面基座)
2. [字号：唯一一组实测关系](#2-字号唯一一组实测关系)
3. [图内文字 = caption = 正文 = 表行名](#3-图内文字--caption--正文--表行名)
4. [图内不许有居中标题](#4-图内不许有居中标题)
5. [图表浮动、跨栏、跨页](#5-图表浮动跨栏跨页)
6. [表格骨架](#6-表格骨架)
7. [宽矩阵的 squeeze 阶梯](#7-宽矩阵的-squeeze-阶梯)
8. [数字格式规范](#8-数字格式规范)
9. [公式排版](#9-公式排版)（唯一出处：环境与间距、`\!` 压缩、公式后空行）
10. [编译与版面验收](#10-编译与版面验收)
11. [稿面颜色体系](#11-稿面颜色体系)
12. [已知硬伤与冻结](#12-已知硬伤与冻结)

---

## 1. 版面基座

| 项 | 事实 |
|---|---|
| 模板 | **IEEE 双栏** |
| 页眉页码 | 每页右上 |
| 总页数 | **10–12 页** |
| 首页结构 | 标题（居中，可两行）→ 作者行 → `Abstract—` 段（首词小型大写）→ `Index Terms—` → 脚注栏（基金 + 单位 + e-mail） |
| 节标题格式 | 罗马数字 + 小型大写：`I. INTRODUCTION`、`II. PRELIMINARIES AND PROBLEM FORMULATION`、`V. CONCLUSION` |
| 二级节格式 | `A. Graph Theory`、`B. System Model`、`C. Preliminaries`、`D. Problem Formulation` |
| 公式编号 | 全部**右侧编号**，正文用 `\eqref` |
| 图题格式 | `Fig. N. 句首大写的一句话.` |

### 1.1 图题格式实例

```
Fig. 1. Frame of the system.
Fig. 3. Three-dimensional trajectories and the moving leader region.
Fig. 4. Maximum interval ratios.
Fig. 5. Triggering schedule of the proposed mechanism.
Fig. 6. Convergence of selected output-weight elements.
Fig. 7. Error comparison under three implementations.
Fig. 8. Information-flow comparison among the three implementations.
Fig. 9. Error comparison in the ablation study.
```

规律：**`Fig.` + 空格 + 编号 + 句点 + 空格 + 句子（sentence case）+ 句号结尾**；图题只有一句话。

---

## 2. 字号：唯一一组实测关系

### 2.1 实测数据

| 项 | 数值 |
|---|---|
| 正文实际字号 | **≈ 9.96 pt** |
| 图题（caption）实际字号 | **≈ 7.97 pt** |
| 图内文字实际字号 | **2.6 – 4.2 pt**（判为过小，但主动冻结不改） |
| matplotlib 画布宽度 | **6.8 in**（论文图）/ **7.2 in**（多栏函数）/ 最大 **11.6 in** |
| tex 插图缩放 | 单栏 `width=0.8\linewidth`；满栏 `width=\linewidth`；**禁 `1.1\linewidth`** |

### 2.2 硬约束原文

> "**仿真图只改图内文字的表述，不改大小**：不改 `figsize`、不改字号、不改线宽/marker、不改 tex 里的 `width=0.8\linewidth`（分页与观感保持现状）。"

> "图内文字**字号、figsize、线宽、marker、tex 里的 `width=0.8\linewidth`** 全部保持现状。"

### 2.3 图内字号过小的解法（备查）

> "若日后审稿人提'图内字太小'，解法是'**按 3.5 in 重画 + tex 改 `width=\linewidth`**'"

### 2.4 多栏函数的显式参数（可直接抄）

```python
figure, axes = plt.subplots(1, 3, figsize=(7.2, 2.85))
figure._skip_tight_layout = True
figure.subplots_adjust(left=0.065, right=0.99, bottom=0.26, top=0.86, wspace=0.36)
bars = axis.bar(locations, metric, width=0.55, color=_COLORS[: len(labels)], edgecolor="none")
axis.set_xticks(locations, labels, rotation=18, ha="right")
axis.tick_params(axis="both", labelsize=6.4)
axis.title.set_fontsize(7.6)
axis.yaxis.label.set_fontsize(6.8)
axis.grid(True, axis="y", color="#D9D9D9", linewidth=0.45, alpha=0.55)
axis.set_axisbelow(True)
axis.text(-0.16, 1.05, f"({chr(ord('a') + panel)})", transform=axis.transAxes,
          fontsize=8.0, fontweight="bold", ha="left", va="bottom")
upper = max(float(np.max(metric)), 1.0)
axis.set_ylim(0.0, 1.18 * upper)
...
axis.text(..., f"{value:,.0f}", ha="center", va="bottom", fontsize=6.2)
for extension in ("png", "pdf", "svg"):
    target = Path(output_path).with_suffix(f".{extension}")
    figure.savefig(target, dpi=300)
```

### 2.5 figsize 高度的处置规则

删除图内标题后：
> "只是每张图变矮约 **0.3–0.45 in**，页面略省空间"
> "若要维持原高度，可把 `figsize` 高度减 **0.4**——**默认不改**"
> 默认答案："**自然裁切（不动 figsize，字号与缩放比例不变）**"

---

## 3. 图内文字 = caption = 正文 = 表行名

### 3.1 原则

**四者逐字一致**；不一致时**改图内文字，不改正文**。

### 3.2 四条典型改动

| 位置 | 原 | 改为 | 理由 |
|---|---|---|---|
| Fig. 4 y 轴标签 | `Inter-event time` | `Inter-event interval` | 全文其余位置都用 interval |
| Fig. 6(b) 面板标题 | `... message receives` | `... messages received` | 与图注、正文一致；`receives` 不是正文用词 |
| Fig. 7 图例 | `Ordinary method + ...` | `Conventional method + ...` | 正文用 conventional，`Ordinary` 全文无出处 |
| Fig. 3 图例 | `Real leaders` | `Virtual leaders` | 正文写的是 virtual，图内 Real 与正文矛盾 |

### 3.3 明确不许改的图内文字（防误伤清单）

**面板标题、`Follower i`、`Time (s)`、`Count`、误差变量名、轴刻度、bar 数值标签、inset 刻度、终值标签**——这些与正文/图注已对齐，一律不动。

### 3.4 caption 与 (a)(b) 标记的联动

> "(a) 与图内标题逐字一致，不动图"

多面板图的面板标题**必须保留**：
> "正文是按 **Panel (a) / Panel (b)** 引用的，tex caption 也写 `(a)…(b)…`，**删了会让引用悬空**"

### 3.5 图例改名的实现方式（也是验收口径）

> "保留方法名字典键不变（仍用于写 summary json），**只在传给绘图函数的字典里换成显示名**"

好处：
> "summary 的 `method` 字段不变 → **四个 summary 的 SHA 仍逐字节相同**，验收最干净"

风险目检：
> "新名字比旧名字长 **4 个字符**，图例框会变宽，重跑后要确认没有压到曲线或 inset（不改字号的前提下这是唯一的排版风险）"

### 3.6 caption 不得写排版信息

`Two-column comparison of the ...` —— **"Two-column" 描述的是排版方式，不是科学内容。**

### 3.7 caption 要短、能自解释

> "`\caption{...}` 就行，**后面太长了**；改成 `settles at a nonzero level`（稳定在非零水平）"

### 3.8 表格行名与图例必须同名

> "行名保持与图内图例一致（与表列宽都最省事）"

---

## 4. 图内不许有居中标题

### 4.1 规则

> "**图内没有任何居中标题；顶部无残留空白**（tight bbox 已裁）"
> "标题改由 tex caption 承担；不改控制器、模型、参数、随机种子与评价指标。"

### 4.2 要删的三类图内标题

typo 形如：`Triggering schedules and inter-event intervals`、`Convergence of selected output weights`、`Internal ablation: containment error`

### 4.3 不删的两处

- **多面板图的面板标题**（正文按 Panel (a)/(b) 引用）
- 已经删过的保持删除

### 4.4 实施方式：删形参本身，不留死接口

> "只删标题渲染 + 清理已无用的 `title` 形参/实参，**不新增任何参数**，避免留下'传了却不生效'的死接口"

### 4.5 删标题的验收清单

> "- [ ] 图内**没有**任何居中标题；顶部无残留空白（tight bbox 已裁）
> - [ ] 坐标标签齐全
> - [ ] 图例完整、不压曲线
> - [ ] inset、终值标签、zoom 连线完整
> - [ ] 曲线形状与原图**逐点一致**（只是高了、没有标题）
> - [ ] PNG/PDF/SVG 三种格式都重新生成"

---

## 5. 图表浮动、跨栏、跨页

### 5.1 浮动符统一 `[!t]`

```latex
\begin{figure}[!t]
\begin{table}[!t]
\begin{table*}[!t]   % 跨双栏
```

### 5.2 宽图必须跨双栏（`figure*`）

> "对于双栏论文，若一张图包含**完整三维轨迹、局部放大图、多个纵向子图或共享图例**，单栏宽度会明显损害可读性时，应使用**跨双栏的宽图布局（LaTeX 中采用 `figure*`）**。宽图应在同一画布内安排子图、统一图例和必要的引导关系，避免把原本需要横向比较的内容强行压缩到单栏。"

> "**双栏且这个图宽度很大**，那这个放的时候就要**适合双栏，没必要只放在单栏**，这个图宽度很大的放图的规则放在工程总则里"

### 5.3 单栏图的版面账

> "单栏 figure（**0.8 栏宽 + 三行 caption**）约 **0.35–0.45 栏高**，换成 **7 行表约 0.25 栏高**"

目的：缓解"多张图挤一页、说明段被页边界拦腰截断"。

### 5.4 跨页验收项

> "- [ ] 删图后仿真段是否顺畅，说明段的'跨页截断'问题是否消失
> - [ ] 表格是否**溢出单栏**；若溢出，先缩 `\footnotesize` → `\scriptsize`，或把行名改为符号 + 表注定义
> - [ ] 图号已重排"

### 5.5 删图后编号自动重排，禁止手改

> "图编号连锁变化。所有 `Fig.~\ref{...}` 由 label 自动解析，**不需手改编号**；但正文里凡是写死"Fig. 6/Fig. 7"的文字要检查"

> "删除后**必须**确保全文再无该 label 的引用……执行后 grep 一次应为 **0 命中**。"

### 5.6 交叉引用写法

统一 **`Fig.~\ref{...}` / `Table~\ref{...}` / `\eqref{...}`**（带 `~` 防断行）。

必查项："`Table.\ref`/`Table~\ref` 等明显语法和 LaTeX 表述问题"

### 5.7 图必须排在引用之前

> "现在 tex 里的图被顶到引用后面了，**能固定图都在引用之前么？**"
> → "这么排也不对吧，**空了这么多**"

### 5.8 图 = 排版工具，不是美学对象

> "图表按这个形式，**做成在现在双栏下的单栏内**"

---

## 6. 表格骨架

### 6.1 完整骨架

```latex
\begin{table}[!t]
	\centering
	\footnotesize
	\caption{Implementation cost of the three mechanisms over the $30$~s run.}\label{tab:cost}
	\renewcommand{\arraystretch}{1.15}
	\begin{tabular}{lccc}
		\hline
		Metric & Method A & Method B \cite{ref} & Proposed\\
		\hline
		...
		\hline
	\end{tabular}
	\\[2pt]
	{\footnotesize $^{\dagger}$Engineering lower bound imposed on the scheduling, not a theoretical bound.
	...}
\end{table}
```

### 6.2 要点清单

| 要素 | 值 |
|---|---|
| 浮动符 | `[!t]` |
| 对齐 | `\centering` |
| 字号 | `\footnotesize` |
| caption 位置 | **表上方** |
| 行高 | `\renewcommand{\arraystretch}{1.15}` |
| 线 | `\hline` 三线（未装 booktabs） |
| 表注 | `\\[2pt]` 后 `{\footnotesize ...}` |
| 脚注符号 | `$^{\dagger}$` |

### 6.3 booktabs 是可选项

> "若要三线表（更符合 IEEE 观感）：在导言区加 `\usepackage{booktabs}`，把 `\hline` 换成 `\toprule/\midrule/\bottomrule`，`\textbf` 保留。这是**纯排版**改动，**不影响数字**。"

> "表内 `\cite{...}` 已在文中引用，**不新增文献，无需重跑 bibtex**。"

### 6.4 溢出降级链

**`\footnotesize` → `\scriptsize` → 行名改符号 + 表注定义**

### 6.5 表注必须说明工程下界

> "`$^{\dagger}$Engineering lower bound imposed on the scheduling, not a theoretical bound.`"

---

## 7. 宽矩阵的 squeeze 阶梯

### 7.1 阶梯（按顺序尝试）

1. 加 `\footnotesize`
2. 收紧 `\arraycolsep` 至 **2 pt**
3. 拆块竖排（把宽表拆成两块，每块列数 ≤ 4）
4. 才考虑改内容

### 7.2 具体写法

```latex
\begin{equation*}\footnotesize\setlength{\arraycolsep}{2pt}
```
+ 逗号分隔的 `array`。

### 7.3 矩阵不编号

> "矩阵不需要编号（用 `equation*`）；若你希望被后文引用，则改用 `equation` 并加 `\label`"

---

## 8. 数字格式规范

### 8.1 千分位

> "正文与表中出现的大数一律用 `\,` 分隔（IEEE 惯例）：`9000`、`90000`、`36000` → `9\,000`、`90\,000`、`36\,000`"

### 8.2 小数位规则

> "不同精度要求的指标必须分别用不同小数位，**表中给两列各自的定义式**。"

> "**全文不得再出现两个相差极小的指标相邻出现而不加区分。**"

### 8.3 单位前不断行空格

`$75.6$~ms`、`$30$~ms`、`$0.01$~s`、`$0.001$~s`、`$30$~s`、`$25$--$30$~s`

### 8.4 数字用 `$...$` 包住

`$1193$`、`$4772$`、`$36\,000$` —— 避免数字与单位错行。

### 8.5 比值必须写明分母

> "`13% of an event-triggered implementation sampled at 0.01 s`"

### 8.6 自己核小数点

> "`$13.09$`？不是 15.09 么？你这个数写的对么？"

> "两个数现在相邻出现，**会被当成打字错误**"

---

## 9. 公式排版

> 本节是"公式怎么排"的**唯一出处**。相关规则曾分散在 `03` §8.1 / §8.9 / §8.10 和 `02` §12.5.9，现已合并到这里，那几处只留指路。
> **该不该把某个关系写成独立公式**（论证层面的判断）与本节分工：判断见 `03` §8.1 与 `01` §14.14.4；本节只管"已经决定要写，怎么排"。

### 9.1 环境与间距

| 规则 | 要求 |
|---|---|
| 单句公式 | 用 `\begin{align}` |
| 空格 | **禁** `\quad` / `\qquad` |
| 短公式 | **不许**独占一行（压进行内） |
| 单变量 | 行内 `$x$` |
| 必须并列的 | 用 `numcases` |
| 多行对齐 | 必须对齐 |
| 换行 | 注意 IEEE 双栏的宽度 |

原文：

> "所有单句公式写成 `\begin{align}`"
> "**不使用** `\qquad` `\quad` 进行空格"
> "注意多行公式的对齐"
> "文章里的公式，**短的完全没有一个一行**"
> "某个单变量直接按 `$xx$` 的参数形式，尽量压缩公式占用空间，有那种显然必须并列出现的要用 numcases"
> "注意 IEEE 双栏格式的换行"

### 9.2 公式号掉行：`\!` 而不是换行

> "双栏公式若仅轻微超出版心、导致公式编号掉到下一行，应**优先在公式内部用少量负间距 `\!` 压缩**矩阵乘积、转置乘积、加号两侧或范数附近的空白，使公式号与公式主体保持同一行。**不得为轻微超宽随意增加换行**；只有公式明显过长、压缩后仍影响可读性时，才使用多行 `align` 或 `multline`。"

### 9.3 公式后的空行决定 PDF 段首缩进

> "LaTeX 中显示公式、`align`、`numcases`、`\[...\]` 等环境结束后，如果下一行**以大写英文开头并开启新的解释、推导或结论句，应在源文件中保留一个空行**，使编译后的段首自然缩进。若下一行是 `where`、`with`、`for`、`and` 等承接公式的说明从句，则**应与公式保持同一段，不强制空行**。**不得让公式后新句紧贴环境结束行而导致 PDF 中段首无缩进。**"

### 9.4 升级路径

| 情况 | 处理 |
|---|---|
| 不被引用、非定理条件、只服务紧邻推导 | 写成行内 `where ...` |
| 紧接 `align` 的短记号 | 用 `let ...` 在公式前引入 |
| 轻微超宽、公式号掉行 | `\!` 压缩 |
| 明显过长、压缩后仍不可读 | `align` / `multline` |

### 9.5 补充要求

> "公式 76 和 77 之间应该有说明的文字，且 77 我认为不应该作为 align，作为行间公式说明即可"
> "这几个又长又不被引用的公式改成行内公式吧，没必要单独占地方了"
> "这两个 definition 能合并吗？还有底下那个 lemma 有能直接引用的论文么？就不用证明了，直接引用一下就行了"

### 9.6 两条禁令

> "**不得为轻微超宽随意增加换行**"
> "**不得让公式后新句紧贴环境结束行而导致 PDF 中段首无缩进。**"
---

## 10. 编译与版面验收

### 10.1 编译序列

```powershell
cd tex
pdflatex -interaction=nonstopmode <mainfile>.tex
bibtex <mainfile>
pdflatex -interaction=nonstopmode <mainfile>.tex
pdflatex -interaction=nonstopmode <mainfile>.tex
```

或：

```
latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error <mainfile>.tex
```

### 10.2 检查项

> "**检查**：`.log` 中不得有 `undefined references`、`Overfull \hbox (…too wide)` 出现在表格行上。"

> "`pdflatex`×2 编译，无未定义引用、**无新增 Overfull**。"

> "编译：**12 页**、无错误、无未定义引用"

### 10.3 诚实条款

> "最终日志无编译错误、未定义引用/引文或 overfull box；**仍存在部分 underfull 排版提示**。"
> "**不能将本轮编译描述为'零警告'。**"

---

## 11. 稿面颜色体系

### 11.1 颜色 = 工作流状态机

| 颜色 | 含义 |
|---|---|
| `\textcolor{blue}{...}` 蓝 | 待定/新写内容，只允许改蓝字范围 |
| `\textcolor{red}{...}` **`#FF0000`** | **本轮**改动 |
| 紫 **`#8C008C`** | **更早轮次**已改动（历史层） |

### 11.2 原话

> "**只改蓝色字体部分**；正文、摘要、贡献、Remark、结论一律**不动**"
> "本轮改动统一用红色标记"
> "其余仍为紫 `#8C008C`"

### 11.3 轮次颜色轮转

不同轮次用不同颜色区分"第几轮改动"：红 → 蓝 → 紫 → 绿。

### 11.4 核验方式

> "**颜色检查**（PyMuPDF 读 span color）：新句仍为红 `#FF0000`、本轮数字仍为紫 `#8C008C`"
> "**颜色核对**——逐页统计 span 数"

### 11.5 定稿前清色

> "红色 `\textcolor{red}` 已全部清除（`grep -c "textcolor{red}"` = **0**）"

> "好，现在给所有红色记号都去掉，我现在要准备投了"

### 11.6 源码注释会吃掉 `\textcolor` 的闭合括号

实际处理：折成 `% [RED-CHANGE]` 标记。

---

## 12. 已知硬伤与冻结

### 12.1 图内字号 2.6–4.2 pt

**状态**：知道偏小，但**主动不改**。

> "你要求不改大小，故本轮不动"

解法已备查：
> "按 **3.5 in** 重画 + tex 改 `width=\linewidth`"

### 12.2 规则与仓库现状不一致

工程总则里写的目录名与实际存在的目录可能不一致（单复数、空目录等）。执行前必须先核对实际结构。

### 12.3 规则文件版本漂移

同一套规则的多个副本之间可能有多有少，**且日期与内容不单调**——后日期的副本可能反而少了章节。不能按目录名判断"哪个更新"。

---

## 附：这部分最有辨识度的判断

1. > "**仿真图只改图内文字的表述，不改大小。**"

2. > "**这类表达容易产生模板化的 AI 写作痕迹**"（连字符）

3. > "**图内没有任何居中标题；顶部无残留空白。**"

4. > "**全文不得再出现两个相差极小的指标相邻出现而不加区分。**"

5. > "**不得为轻微超宽随意增加换行**（先用 `\!` 压缩）。"
