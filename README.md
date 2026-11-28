<p align="center">
  <a href="https://mightytonylun.github.io/stewrd/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/brand/stewrd-mark-light.svg">
      <img alt="STEWRD mark: an arched doorway" src="docs/brand/stewrd-mark-dark.svg" width="72" height="72">
    </picture>
  </a>
</p>

<h1 align="center">STEWRD Skills</h1>

<p align="center">
  <b>A heritage conservation copilot that puts significance first.</b><br>
  Five Burra Charter commands for Claude Code that read the documents a place already has,<br>
  assess its significance and condition, and help decide what conservation works to do.
</p>

<p align="center">
  <a href="https://mightytonylun.github.io/stewrd/"><img alt="Part of STEWRD" src="https://img.shields.io/badge/Part%20of-STEWRD-5c6a2b?style=flat-square"></a>
  <a href="https://github.com/mightytonylun/stewrd-skills/releases"><img alt="Release" src="https://img.shields.io/github/v/release/mightytonylun/stewrd-skills?style=flat-square&color=8b3a2f&label=Release"></a>
  <img alt="Framework: Burra Charter 2013" src="https://img.shields.io/badge/Framework-Burra%20Charter%202013-8a6f4a?style=flat-square">
  <img alt="Runs in Claude Code" src="https://img.shields.io/badge/Runs%20in-Claude%20Code-c0a882?style=flat-square">
  <a href="LICENSE.md"><img alt="Licence: CC BY-NC-SA 4.0" src="https://img.shields.io/badge/Licence-CC%20BY--NC--SA%204.0-6b6b6b?style=flat-square"></a>
</p>

<p align="center">
  <a href="#install"><b>Install</b></a> ·
  <a href="#the-commands">The commands</a> ·
  <a href="https://mightytonylun.github.io/stewrd/">STEWRD Heritage Copilot</a>
</p>

<br>

```mermaid
flowchart LR
    B[heritage-brief<br/><i>read the documents</i>] --> S[heritage-significance<br/><i>why it matters</i>]
    S --> C[heritage-condition<br/><i>what state it is in</i>]
    C --> R[heritage-recommend<br/><i>what to do, in what order</i>]
    B -.-> A[heritage-assess<br/><i>all of it, end to end</i>]
    style A fill:#e6ead3,stroke:#5c6a2b
    style R fill:#e6ead3,stroke:#5c6a2b
```

<p align="center"><sub>Significance first, then condition, then works. <code>heritage-assess</code> runs the whole sequence.</sub></p>

> [!NOTE]
> **Made for the people who care for small, low-resource heritage places.** Community-run
> historic houses, small religious buildings, inherited listed homes, council assets managed by
> generalists, and rural sites far from specialist advice. STEWRD Skills is Agent 0 of
> [STEWRD Heritage Copilot](https://github.com/mightytonylun/stewrd) and runs on its own in
> Claude Code.

<p align="center">
  <a href="#why-significance-first">Why significance first</a> ·
  <a href="#the-commands">The commands</a> ·
  <a href="#install">Install</a> ·
  <a href="#status">Status</a> ·
  <a href="#the-stewrd-family">The STEWRD family</a> ·
  <a href="#licence-and-credits">Licence</a>
</p>

<br>

<table>
  <tr>
    <td width="25%" valign="top">
      <h3>📄 Reads what exists</h3>
      CMPs, condition reports, listings and statements of significance, turned into a plain-English Place Brief.
    </td>
    <td width="25%" valign="top">
      <h3>🏛️ Significance leads</h3>
      No conservation works are recommended until significance has been assessed.
    </td>
    <td width="25%" valign="top">
      <h3>🔎 Doesn't invent</h3>
      Extracts and assesses only what the evidence shows. Gaps are flagged, never guessed.
    </td>
    <td width="25%" valign="top">
      <h3>🧩 Use one or all</h3>
      Each command gives a complete result on its own, or runs the whole assessment end to end.
    </td>
  </tr>
</table>

## Why significance first

When a heritage professional *has* produced a Conservation Management Plan or a condition
report, it usually sits in a filing cabinet. What fabric is significant, what is vulnerable
and what must not be altered never reaches the volunteer who picks up the management task.

And ask a general-purpose AI assistant about an old building with a problem, and it tells you
how to fix the problem. In conservation that is the wrong order: *what you do to a place is
decided by what is significant about it*, not by what is broken.

Heritage practice has a settled answer. Assess significance **first**, then let it govern every
later decision. **The Burra Charter**, *The Australia ICOMOS Charter for Places of Cultural
Significance (2013)*, is the standard used across Australia, with one cautious principle at its
centre:

> *Do as much as necessary to care for the place and to make it useable, but otherwise change it
> as little as possible so that its cultural significance is retained.*

## The commands

Run the whole sequence, or go straight to the one piece of work you need:

1. **`/heritage-brief`: read the documents.** CMPs, condition reports, listings and statements
   of significance become a plain-English **Place Brief**, a structured Place Profile and
   walk-round prompts.
2. **`/heritage-significance`: why it matters.** Assesses cultural significance against the
   Burra Charter value categories, giving a **Statement of Significance** and element grading.
3. **`/heritage-condition`: what state it is in.** From photos or notes, a **condition
   snapshot** with each element rated Good, Fair, Poor or Critical.
4. **`/heritage-recommend`: what to do, in what order.** Combines significance and condition
   into **prioritised conservation recommendations**.

**`/heritage-assess`** runs all four, end to end, into a **full conservation assessment report**.

**Independent entry points, one discipline.** The commands are independent, but not
pick-and-mix: significance still leads. Run `/heritage-recommend` cold and it asks for
significance first, or points you to `/heritage-significance`. You can enter the process at the
right point for your task; you can't skip the thinking.

<details>
<summary><b>The rules every command keeps</b></summary>

<br/>

| # | Rule | Basis |
|---|------|-------|
| 1 | **Significance leads.** No conservation works recommended before significance is assessed. | Burra Charter Art. 2.2 |
| 2 | **Cautious approach.** As much as necessary, as little as possible. | Art. 3 |
| 3 | **Retain significant fabric.** Repair before replace; prefer reversible change. | Art. 4, 15 |
| 4 | **Do not invent.** Extract and assess only what the evidence shows; gaps are flagged, never guessed. | — |
| 5 | **Respect all values,** including Aboriginal, community and spiritual associations. | Art. 24–26 |
| 6 | **State the limit.** Every output notes it is a draft, not a substitute for a qualified practitioner. | — |

</details>

## Install

The commands are packaged for **Claude Code**. Clone the repository and copy them into your
skills folder:

```bash
git clone https://github.com/mightytonylun/stewrd-skills.git
cp -R stewrd-skills/skills/* ~/.claude/skills/
```

That installs all five. Each is a self-contained folder (a `SKILL.md` plus its `reference/`
files), with no dependencies and no build step. To install just one, copy only that folder, for
example `cp -R stewrd-skills/skills/heritage-brief ~/.claude/skills/`.

Then invoke a command directly:

```text
/heritage-brief          summarise the documents a place has
/heritage-significance   draft or review a Statement of Significance
/heritage-condition      a condition check from photos
/heritage-recommend      prioritised conservation works
/heritage-assess         the full assessment, end to end
```

Or just ask in natural language, such as *"summarise this Conservation Management Plan"* or
*"what conservation works does this cottage need?"*, and the matching command runs.

## Status

> [!IMPORTANT]
> **Status:** STEWRD Skills is an early release. What works today, what is partial and what's
> next:
>
> - **Works today:** all five commands in Claude Code. Tested end to end on a real 184-page
>   Conservation Management Plan (the Queen Victoria Market CMP, 2003).
> - **Partly there:** worked examples. There is no complete anonymised `heritage-assess` run in
>   the repository yet.
> - **Next:** worked examples for a public building and a cultural landscape; CMP drafting
>   support; Aboriginal cultural heritage handled with appropriate care and protocols;
>   frameworks beyond the Burra Charter; agent environments beyond Claude Code.
>
> Release notes are in [CHANGELOG.md](CHANGELOG.md).

**Use with care.** The commands are a copilot, not a conservator.

- **Draft guidance only.** Every output is a reviewable draft. AI can misread a document or a
  photo, so check what it tells you against the source.
- **Call a professional.** They don't replace a qualified heritage practitioner, a structural
  engineer or statutory heritage advice. Consult one before acting on significant fabric, safety
  or structural concerns, or anything that may need a heritage permit.
- **No invention, no automated decisions.** They don't make up history, significance or document
  content, and every output is for a person to review.
- **Your documents.** Files you give them are processed by the AI service you run them in, under
  that service's terms. Check you are allowed to share them.
- **No warranty.** Provided as is, and you use them at your own risk.

**Contributing.** Contributions are welcome, especially from practising heritage professionals:
anonymised worked examples, refinements to the significance method, condition rubric or
document-extraction structure, corrections to the traditional-materials guidance, and new
framework adaptations. Please open an issue before a substantial pull request. Contributions are
accepted under the same licence.

<details>
<summary><b>Repository layout</b></summary>

```text
stewrd-skills/
├── README.md, CHANGELOG.md, LICENSE.md, NOTICE, ATTRIBUTION.md, CITATION.cff
├── docs/brand/                the STEWRD mark
├── scripts/sync-references.sh
└── skills/
    ├── heritage-brief/        SKILL.md + reference/place_profile.md
    ├── heritage-significance/ SKILL.md + reference/significance_assessment.md
    ├── heritage-condition/    SKILL.md + reference/{condition_rubric, heritage_materials}.md
    ├── heritage-recommend/    SKILL.md + reference/heritage_materials.md
    └── heritage-assess/       SKILL.md + reference/ (all four)
```

Each command bundles the reference files it uses, so every command folder installs and runs on
its own. The shared reference files are therefore copied into several folders on purpose. Edit
the copy in `skills/heritage-assess/reference/`, then run `scripts/sync-references.sh` to update
the others; `scripts/sync-references.sh --check` reports any copies that have drifted.

</details>

---

## The STEWRD family

STEWRD runs heritage care as a regular check-up around one cycle:
**Notice → Record → Read → Tend**. These commands are its Agent 0, the one-off setup a
professional runs from the documents a place already has.

| | Part | What it's for | Status | Open |
|:-:|---|---|---|---|
| **A0** | **Heritage Document Analyser** | `/heritage-brief` here: the Place Brief, a Place Profile that keeps the documents' own element codes, and walk-round prompts for the Notice step of each check-up. | Live | This repository |
| **A1** | **Condition Assessor** | Photograph an element; the AI rates it with the same four headlines as `/heritage-condition`: Stable (Good), Monitor (Fair), Engage a tradesperson (Poor), Refer to a specialist (Critical). | Live | [Open](https://mightytonylun.github.io/stewrd/agent-1/) |
| **A2** | **Condition Report Digitiser** | A guided ten-section on-site form for structured condition recording. | Live | [Open](https://mightytonylun.github.io/stewrd/agent-2/) |
| **A3** | **Maintenance Planner** | Ranks repairs by urgency, cost tier and consequence of inaction. | Planned | [In the demo](https://mightytonylun.github.io/stewrd/demo/) |
| **A4** | **Archive Organiser** | Structures accumulated records into a discoverable, publishable archive. | Planned | |
| | **STEWRD Heritage Copilot** | The tools, the Waller House demo and the research, presented at the ICOMOS General Assembly 2026 in Kuching. | Early access | [Website](https://mightytonylun.github.io/stewrd/) · [GitHub](https://github.com/mightytonylun/stewrd) |

## Licence and credits

STEWRD Skills is licensed under
[Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International](LICENSE.md)
(CC BY-NC-SA 4.0). You may use, share and adapt it for non-commercial purposes, provided you
credit the author and release adaptations under the same licence. Commercial use, such as paid
consulting work or building it into a product, is not covered; for that,
[contact the author](https://github.com/mightytonylun). Versions up to and including v0.3 were
released as the heritage-copilot skill pack under the MIT License, and those copies remain under
MIT. Copyright (c) 2026 Yilun Zhu. Required notices are in [NOTICE](NOTICE).

The conservation process and principles followed are those of **The Burra Charter: The Australia
ICOMOS Charter for Places of Cultural Significance, 2013**, © Australia ICOMOS Incorporated. The
commands don't reproduce the Charter's text; they describe the process and cite Article numbers,
and the authoritative wording is at [australia.icomos.org](https://australia.icomos.org). The
three-question decision test and the traditional-materials guidance draw on **Conservation
Guidelines for Building Surveyors** by Peter Phillips and Don Truman, © Australia ICOMOS Inc.
2002, paraphrased for non-commercial training use with acknowledgement. Each source is listed in
[ATTRIBUTION.md](ATTRIBUTION.md). STEWRD Skills is an independent aid to applying these documents
and is **not** endorsed by, affiliated with or produced by Australia ICOMOS.

"STEWRD" and "NRRT" are names reserved by the author and are not covered by the licence. Adapted
versions must not use them or suggest endorsement.

If you use or discuss STEWRD Skills in research, please cite it: GitHub's **Cite this
repository** button (from [`CITATION.cff`](CITATION.cff)) gives the reference in APA and BibTeX.

<p align="center">
  <a href="https://mightytonylun.github.io/stewrd/"><img alt="STEWRD" src="docs/brand/stewrd-mark-dark.svg" width="28"></a><br>
  <sub>Part of STEWRD, an independent research project by <a href="https://github.com/mightytonylun">Yilun Zhu</a>, heritage consultant, Melbourne. Not a product of the author's employer.</sub>
</p>
