# 🔨 control-paper-forge

**[简体中文](README.md) | English**

**A forging bench for control-engineering papers — a paper-writing standard distilled from real revision histories, packaged as an AI agent skill.**

![version](https://img.shields.io/github/v/release/1292562978lty/control-paper-forge?label=version)
![license](https://img.shields.io/badge/License-MITNC--1.0-red.svg)

> **Not tied to any harness.** Plain Markdown — works with Claude Code, Codex, Cursor, or any agent that can read a skills directory. See [Install](#-install).

---

## ⚠️ Read this first: this is not a shortcut

**If you match any of the following, close this page and don't install it.**

- You have **never** worked through three or more papers sentence by sentence and equation by equation, deriving and recomputing everything
- There are **fewer than two** control papers you can explain the principles of, unaided
- Your reason for installing this is "let the AI write me a paper"

**This skill cannot help you. It will make things worse.**

### Why

Every rule in here assumes you already know what a control paper looks like.

- It says "the first sentence of the abstract must not start from generic background" — but you need to already know **what counts as a specific problem statement**
- It says "if you can't state what an assumption is for, delete it" — but you need to be able to **tell what an assumption is actually holding up**
- It says "this bound is too loose, it's vacuous" — but you need to **recompute it yourself and see where the slack is**
- It says "figures and theory must match" — but you need to **spot which step between the simulation and the derivation doesn't line up**

**Without that foundation, every rule here is an empty sentence to you.** You'll follow them without knowing why; when something breaks, you won't know which step is at fault.

Worse: someone who doesn't understand, sitting next to an AI, will **mistake the AI's errors for correct answers**. It reads fluently and it is organized. The only way to catch it is to have pushed the derivation yourself.

### There is no shortcut

The core of a control paper is not prose — it's that **you have to push the chain through yourself**:

```
What is the problem → Why existing methods fail → Why your approach works
→ What justifies each step → Does the simulation actually verify it
```

If you can't walk any link of that chain yourself, no AI can walk it for you. It can make your **expression clearer**, but it cannot make an **unsound argument sound**.

**This skill is an accelerator for people who already know how to walk this road — not an elevator for people who don't.**

### What you should do instead

1. Pick 2–3 papers in your field, **read them line by line, redo every equation by hand**, until you get stuck
2. Where you're stuck, look it up, ask someone, go back and fill the prerequisite
3. Once you can **reconstruct their proof chain without the original in front of you**, come back
4. Then you'll want this skill — because you'll start writing, and the mistakes you make while writing are exactly what's recorded here

---

## 🎯 What this is

**A paper-writing standard distilled from real revision history** — not a "how to write a paper" tutorial.

It records the judgment points where one person actually gets stuck, sends things back, and loses their temper.

Install it on the agent you use, and it stops "generally helping you write a paper" and starts **working to one specific, quite demanding standard**:

- The first sentence of the abstract may not start from generic background 🙅
- Every contribution bullet is 65–90 English words — no more, no less
- A proof step whose purpose can't be stated gets deleted, not kept in the hope the reviewer won't ask
- A figure must be **obvious at a glance**; a difference that exists only in the numbers doesn't count
- Every number must be recomputable from the code, with zero old values left anywhere in the text
- Plan first; touch nothing until the author nods ✋

None of these were invented on the spot. They accumulated through repeated correction and repeated rejection.

---

## 🗺️ Coverage

The full chain, from **absolute beginner** to **submission**:

```
🌱 Getting started → 🎯 Topic → ✍️ Writing → 🔧 Revising → 📐 Math review
                                                              ↓
⚡ Review response ← 📮 Submission ← 📏 Typesetting ← 📊 Figures ← 🖥️ Simulation
```

| Stage | What's inside |
|---|---|
| 🌱 **Getting started** | How to begin if you've never written a paper: upload 3–5 papers you've read, reverse-engineer them, assess your real constraints |
| 🎯 **Topic** | An 11-stage workflow: extract the paper kernel → industry survey → cross-domain check → academic gap → Socratic narrowing → idea filing |
| ✍️ **Writing** | Abstract's five-sentence causal chain / contribution template / introduction narrowing section by section / no section may appear out of order |
| 🔧 **Revising** | Five anti-AI-tone rules / no synonym substitution for terminology / a 40+ word veto list / hard bans on top-journal register |
| 📐 **Math** | The rigor standard for control papers / eight "over-engineering" patterns / the minimal-sufficiency two questions / notation discipline |
| 🖥️ **Simulation** | Version regime / one variable per version / metric definitions / theory-code consistency / information-leak checks |
| 📊 **Figures** | 20 rules for 3D plots / inset zoom / color assignment / anti-fabrication red lines / human-visibility criterion |
| 📏 **Typesetting** | Measured font-size relations / over-wide equations / table skeleton / thousands separators / four-item compile acceptance |
| 📮 **Submission** | Collision checks / where the contribution boundary is / reweighting when changing venues |
| ⚡ **Review** | Four criteria for spotting an out-of-field reviewer / three-tier triage / the deferral-decision system |
| 🔍 **Self-review** | Seven reviewer hats / ten cross-domain checklists / 20 counterexample seeds / replacement tests for novelty / P0–P3 output / guards against over-nitpicking |
| ✨ **Polishing** | Contribution Map / restating the throughline section by section / local readability / four classes of limitations / defensive-writing removal (the default GPT/DeepSeek tic) |

---

## 🚀 Install

This skill is **not bound to any particular harness**. It's a pile of Markdown files plus one `SKILL.md` entry point. Anything that can read a skills/plugin directory can use it — Claude Code, Codex, Cursor, CLI agents, self-built harnesses, all the same.

### The general approach: drop the whole folder into that agent's skills directory

```bash
git clone https://github.com/1292562978lty/control-paper-forge.git
cp -r control-paper-forge <your agent's skills dir>/control-paper-forge
```

Common locations per harness (**check your tool's own docs — these are only typical defaults**):

| Harness / tool | Typical skills directory |
|---|---|
| Claude Code | `~/.claude/skills/` |
| Codex | `~/.codex/skills/` |
| Cursor / editor-embedded agents | `.agent/skills/` in the project, or per its docs |
| Self-built / local harness | your skills root, as long as it gets scanned |
| Anything supporting project-level skills | `./skills/control-paper-forge/` in the project |

### The only hard requirement: `SKILL.md` must be at the top level of that folder

```
<skills root>/
└── control-paper-forge/
    ├── SKILL.md      ← entry point; `name` in the frontmatter is the skill name
    ├── references/
    └── README.md
```

If your harness needs an index file (`skills.json`, `manifest.json`, …), add an entry pointing at `SKILL.md` in its own format — this repo doesn't ship one and doesn't need one.

### Manual / prompt-only use

No skill mechanism at all? Paste the contents of `SKILL.md` into your system prompt and pull in reference files as needed. Every rule is natural language written for a model to read; there are no code dependencies.

### After installing

The first activation runs a short setup (next section). Progress is stored in **`state.md` inside this skill's own directory** — it travels with the folder and depends on no external path.

---

## ⚙️ What happens once it's installed

### First activation: a short setup

It doesn't start working immediately. It asks four things, one at a time — never all at once:

**1️⃣ Identity**
> What should I call you? Chinese or English for the paper? Is this a journal paper, a thesis, or both?

**2️⃣ Where you are**
> - 🌱 Haven't written a paper yet, want to start from scratch
> - 🎯 Have an idea, looking for a direction
> - ✍️ Have a direction, about to write
> - 🔧 Have a draft, need revisions
> - ⚡ Received reviewer comments
> - 📊 Running simulations / making figures
> - 📮 Typesetting and submitting

**3️⃣ Whether to install the companion libraries** (see below)

**4️⃣ Record progress** into `state.md` in this skill's directory (already in `.gitignore`, so it never enters the repo)

Later activations read the progress file instead of asking again.

### After that: it only enters a stage when you say the trigger phrase

⚠️ **It does not run ahead on its own.** Say the word, it enters that stage, finishes, and stops.

| What you want | Say this |
|---|---|
| 🌱 Start from zero | `I've never written a paper` / `where do I start` / `first paper` |
| 🎯 Find a direction | `topic` / `find a direction` / `pick a topic` / `any collisions` |
| ✍️ Start writing | `write a draft` / `write the abstract` / `write the intro` / `write this section` |
| 🔧 Revise wording | `revise` / `polish` / `how should this read` |
| 📐 Check the math | `check the math` / `rigor` / `is this proof right` |
| 🖥️ Run simulations | `run the simulation` / `how to design the experiment` |
| 📊 Make figures | `make a figure` / `plot this` / `the figure looks bad` / `color` |
| 📏 Typeset | `typeset` / `compile` / `overfull` / `page count` |
| ⚡ Reviewer comments | `reviewer comments` / `reviewer` / `how to respond` |
| 📮 Venue | `which journal` / `pick a venue` |
| 🤖 Multi-agent | `spin up subagents` / `parallel` / `divide the work` |
| 🎓 Thesis | `thesis` / `dissertation` / `defense` |
| 🔍 Self-review | `self-review` / `review my own draft` / `any fatal flaws` / `cross-domain` / `counterexample` / `does the novelty hold` / `explain this paper` |

**Things that make it do nothing:** "look at this" (read only), "what do you think" (judgment only), "that's enough for now" (stop).

---

## 💬 What it opens with in each stage

Once you say the trigger phrase, it starts roughly like this — **straight to the point, no pleasantries**:

**🌱 Getting started**
> Send me the PDFs of 3–5 papers you've read recently, or ones closest to your direction. No need to organize them, no need to pick carefully — just the ones you actually read.

**🎯 Topic**
> Three things first: what problem does this paper solve? What do you actually have (code / data / equipment)? How much time?

**✍️ Writing**
> Which part? If it's the abstract or the contribution list, tell me the main contribution first. If it's a section, tell me what that section has to solve.

**🔧 Revising**
> Send me the paragraph. I'll read it and give you a problem list — I won't start rewriting.

**📐 Math review**
> Which part? I read only, I don't touch files. You'll get a verdict per item: holds / doesn't hold / needs what.

**🖥️ Simulation**
> Three things: which theoretical claim is this verifying? What are the baselines? How are the metrics defined?
> Then I produce the experiment design, and you sign off before any code.

**📊 Figures**
> What is this figure proving? State the conclusion of this one figure first, then how to draw it.

**📏 Typesetting**
> Point me at the tex. You'll get a checklist: layout / equations / tables / floats / cross-references / compile.

**⚡ Review response**
> Send me the comments. I do three things first: a full Chinese translation up front (not interleaved), a judgment on which comments are out of field, and a recommendation on where to start.

**📮 Submission**
> Where are you now — page count, simulations done, which tier are you aiming at?
> I give a three-tier read: **safe / reasonable / stretch**. No "this will definitely be accepted."

**🤖 Multi-agent**
> How many lanes? What does each own? I brief them with a fixed six-part template; all subagents are read-only, write access sits in exactly one place.

**🎓 Thesis**
> Chinese or English? How many chapters? What's the relation to already-published work (spliced / extended / new)?

**🔍 Self-review**
> Let me read the whole thing first and build the overall picture — then nitpick, not line by line.
> Which angle do you want to start from: full self-review / cross-domain challenge / counterexample stress test / replacement tests for novelty / walk me through the paper?

---

## 📦 Companion skill libraries

This skill **sets the standard; it doesn't do the execution**. These libraries do the work. **Download and pair them as you like:**

### 0. [academic-writing-dna-skill](https://github.com/yisyeasy-crypto/academic-writing-dna-skill)

> Distills the **writing fingerprint** of an author / group / journal from a corpus of papers, then writes new content in that style.

**First get how the target journal actually writes; then use this repo's standard to judge whether you measured up.**

```bash
git clone https://github.com/yisyeasy-crypto/academic-writing-dna-skill
```

### 1. [nature-skills](https://github.com/Yuan1z0825/nature-skills)

> 20 Nature-family workflows: writing, polishing, publication-grade figures, citation verification, response letters, literature pipelines

**The most used one.** Wording, figures, citations, and response letters all lean on it.

```bash
git clone https://github.com/Yuan1z0825/nature-skills
```

### 2. [academic-research-skills](https://github.com/Imbad0202/academic-research-skills)

> Paper-writing pipeline, 5-reviewer panel (including a Devil's Advocate), deep research (including a Socratic mode)

Handy during topic selection for surveying and for rehearsing the review.

```bash
git clone https://github.com/Imbad0202/academic-research-skills
```

### 3. [scientific-agent-skills](https://github.com/K-Dense-AI/scientific-agent-skills)

> 165 scientific-computing skills; this repo uses roughly 18 literature-and-writing ones

**Note:** 95% of that library is domain-specific (bioinformatics, chemistry, quantum, biomedicine). Take only the literature search, citation management, and journal template batch.

```bash
git clone https://github.com/K-Dense-AI/scientific-agent-skills
```

### 4. [superpowers](https://github.com/obra/superpowers)

> 14 development-workflow skills: parallel agent dispatch, plan execution, verification before completion, code review

Borrow from it for the multi-agent stage.

```bash
git clone https://github.com/obra/superpowers
```

**In one line:** **companions execute; this skill sets the standard.**

---

## 🧭 What makes it different

Most writing assistants offer **generic advice**: how to lay out a page, how to structure a paragraph, how to avoid grammar mistakes.

This one differs in three ways:

**① It takes positions, and they're positions you can argue with** 🗣️

> Control papers should not be nitpicked to the standard of pure mathematics. Some over-rigorous proofs make the design worse.
> I don't want to make control papers more and more complicated.

**② It has a decidable failure condition** ⚖️

> If a round of revision makes the paper longer, adds theoretical statements, or blurs the throughline, **that round counts as failed and must be reverted.**

**③ It records what you may not do** 🚫

> You may not hand a follower an artificial reference trajectory for plotting, and you may not post-process the trajectory.
> You may not write into the paper what you did to make the figure look good.
> You may not report work as complete when it isn't.

---

## 📂 Layout

```
control-paper-forge/
├── SKILL.md                    Entry: four hard rules + setup + trigger table + stage openers
├── README.md                   Chinese README (default)
├── README.en.md                English README (this file)
├── VERSION
├── references/
│   ├── 00-origin.md             Sources, coverage boundary, known gaps and conflicts
│   ├── 00-getting-started.md    How to begin if you've never written a paper
│   ├── 01-paper-structure.md    Abstract / contributions / intro / section order and paragraph placement / contribution positioning
│   ├── 02-language.md           Anti-AI tone / terminology / plain speech / word vetoes / top-journal register
│   ├── 03-math-rigor.md         Rigor standard / eight over-engineering patterns / equation flow / definition placement / proof style
│   ├── 04-typesetting.md        Layout / font sizes / equations / tables / number formats / compile acceptance
│   ├── 05-figures.md            3D plots / inset zoom / legends / color / human visibility
│   ├── 06-simulation.md         Version regime / experiment design / metrics / theory-code consistency
│   ├── 07-workflow-and-review.md Plan first / authorization scope / review triage / venue selection
│   ├── 08-multi-agent-and-thesis.md Brief template / convergence / triangulation / thesis differences
│   ├── 09-topic-selection.md    The 11-stage topic workflow + 8 parameterized prompts
│   ├── 10-agents-template.md    A copy-paste AGENTS.md template
│   ├── 11-abstract-intro-boilerplate.md  Fill-in-the-blank templates for abstract and introduction (seven-sentence pattern, five-paragraph skeleton, two contribution formats)
│   ├── 12-self-review.md        Self-review: turn a reviewer's eye on your own draft (cross-domain / counterexamples / replacement tests / P0–P3)
│   └── 13-innovation-expression.md  Polishing: innovation expression / boundaries / defensive writing
└── scripts/                    Maintainer-only (release tooling); users can ignore it
```

**About 470,000 characters, every rule carrying its original quotation or measured metric. Each rule lives in exactly one place; other spots cross-reference it.**

---

## ✅ Suitable / not suitable

**Suitable** 👍

- Journal papers and theses in control, automation, or industrial intelligence
- You're already writing but keep getting sent back, can't move the draft, can't say where the contribution is
- You want the AI to work to one fixed standard instead of being re-aligned every session

**Not suitable** 👎

- **Anyone who hasn't fully worked through 2–3 papers in the field** (see the warning at the top)
- Humanities, social sciences, experimental sciences (many rules target the "theory + simulation" paper shape)
- Situations where you need a fast draft
- People who won't accept being contradicted

---

## 📜 License

[MIT + NO CLAUDE License (MITNC-1.0)](LICENSE) © 2026 Ysu_LieBling

MIT-style terms for **everyone** — use it, change it, sell it, just credit the source.
**Anthropic, PBC and its affiliates are excluded**: they receive no license or rights (see Section 2 of the LICENSE).

> License text from [the-shop/mitnc](https://github.com/the-shop/mitnc).

---

## ☁️ Sponsor

**Sponsored by 晚照云 ☁️** — https://r0004.join.wanzhao.top
