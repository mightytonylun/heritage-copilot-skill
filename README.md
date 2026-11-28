<div align="center">

# heritage-copilot skill pack

[![Part of STEWRD](https://img.shields.io/badge/Part%20of-STEWRD-5c6a2b?style=flat-square)](https://mightytonylun.github.io/stewrd-heritage-copilot/)&nbsp;
[![Release](https://img.shields.io/github/v/release/mightytonylun/heritage-copilot-skill?style=flat-square&color=8b3a2f&label=Release)](https://github.com/mightytonylun/heritage-copilot-skill/releases)&nbsp;
![Framework](https://img.shields.io/badge/Framework-Burra%20Charter%202013-8a6f4a?style=flat-square)&nbsp;
![Claude Code](https://img.shields.io/badge/Runs%20in-Claude%20Code-c0a882?style=flat-square)&nbsp;
[![Licence](https://img.shields.io/badge/Licence-CC%20BY--NC--SA%204.0-6b6b6b?style=flat-square)](LICENSE.md)

**A heritage conservation copilot that puts significance first.**

**[Install](#install)** · [The commands](#the-commands) · [Releases](https://github.com/mightytonylun/heritage-copilot-skill/releases) · [STEWRD Heritage Copilot](https://mightytonylun.github.io/stewrd-heritage-copilot/)

</div>

Five commands for the people who care for small, low-resource heritage places. They
read the documents a place already has, assess its significance and condition, and
help decide what conservation works to do, in that order. The pack is Agent 0 of
[STEWRD Heritage Copilot](https://github.com/mightytonylun/stewrd-heritage-copilot)
and runs on its own in Claude Code.

```mermaid
flowchart LR
    B[heritage-brief<br/><i>read the documents</i>] --> S[heritage-significance<br/><i>why it matters</i>]
    S --> C[heritage-condition<br/><i>what state it is in</i>]
    C --> R[heritage-recommend<br/><i>what to do, in what order</i>]
    B -.-> A[heritage-assess<br/><i>all of it, end to end</i>]
    style A fill:#e6ead3,stroke:#5c6a2b
    style R fill:#e6ead3,stroke:#5c6a2b
```

---

## The problem

Most heritage places are not grand institutions with conservation budgets. They are
community-run historic houses, small religious buildings, inherited listed homes,
council assets managed by generalists, and rural sites far from specialist advice.
The people who care for them know the place matters; they just don't know what to do
next.

The pack addresses two gaps for those custodians.

**1. The knowledge that never arrives.** When a heritage professional *has* produced
a Conservation Management Plan or a condition report, it usually sits in a filing
cabinet. What fabric is significant, what is vulnerable and what must not be altered
never reaches the volunteer who picks up the management task.

**2. The wrong order.** Ask a general-purpose AI assistant about an old building with
a problem and it tells you how to fix the problem. In conservation that is the wrong
order: *what you do to a place is decided by what is significant about it*, not by
what is broken.

Heritage practice has a settled answer. Assess significance **first**, then let it
govern every later decision. **The Burra Charter**, *The Australia ICOMOS Charter for
Places of Cultural Significance (2013)*, is the standard used across Australia, with
one cautious principle at its centre:

> *Do as much as necessary to care for the place and to make it useable, but
> otherwise change it as little as possible so that its cultural significance is
> retained.*

---

## The commands

Run the whole sequence, or go straight to the one piece of work you need. Each command
produces a complete, useful result on its own, and shows it on screen as it works.

| Command | What it does | Output |
|---------|--------------|--------|
| `/heritage-brief` | Reads the heritage documents a place already has: CMPs, condition reports, listings, statements of significance | Plain-English **Place Brief**, structured Place Profile and walk-round prompts |
| `/heritage-significance` | Assesses cultural significance against the Burra Charter value categories | **Statement of Significance** and element grading |
| `/heritage-condition` | Assesses physical condition from photos or notes | **Condition snapshot**, each element Good, Fair, Poor or Critical |
| `/heritage-recommend` | Combines significance and condition into a plan | **Prioritised conservation recommendations** |
| `/heritage-assess` | Runs the whole sequence end to end | **Full conservation assessment report** |

**Independent entry points, one discipline.** The commands are independent, but not
pick-and-mix: significance still leads. `/heritage-recommend` will not produce
conservation works without a significance assessment. Run it cold and it asks for
significance first, or points you to `/heritage-significance`. You can enter the
process at the right point for your task; you cannot skip the thinking.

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

---

## Install

The pack is packaged for **Claude Code**. Clone the repository and copy the commands
into your skills folder:

```bash
git clone https://github.com/mightytonylun/heritage-copilot-skill.git
cp -R heritage-copilot-skill/skills/* ~/.claude/skills/
```

That installs all five commands. Each is a self-contained folder (a `SKILL.md` plus its
`reference/` files), with no dependencies and no build step. To install just one, copy
only that folder, for example
`cp -R heritage-copilot-skill/skills/heritage-brief ~/.claude/skills/`.

## Use

Invoke any command directly:

```text
/heritage-brief          summarise the documents a place has
/heritage-significance   draft or review a Statement of Significance
/heritage-condition      a condition check from photos
/heritage-recommend      prioritised conservation works
/heritage-assess         the full assessment, end to end
```

Or just ask in natural language, such as *"summarise this Conservation Management
Plan"* or *"what conservation works does this cottage need?"*, and the matching command
runs.

---

## Use with care

The pack is a copilot, not a conservator.

- **Draft guidance only.** Every output is a reviewable draft. AI can misread a
  document or a photo, so check what it tells you against the source.
- **Call a professional.** It does not replace a qualified heritage practitioner, a
  structural engineer or statutory heritage advice. Consult one before acting on
  significant fabric, safety or structural concerns, or anything that may need a
  heritage permit.
- **No invention, no automated decisions.** It does not make up history, significance
  or document content, and every output is for a person to review.
- **Your documents.** Files you give it are processed by the AI service you run it in,
  under that service's terms. Check you are allowed to share them.
- **No warranty.** The pack is provided as is, and you use it at your own risk.

---

## How it fits STEWRD

The pack grew out of **[STEWRD Heritage Copilot](https://mightytonylun.github.io/stewrd-heritage-copilot/)**,
a research project on care tools for small and low-budget heritage places, presented
at the ICOMOS General Assembly 2026 in Kuching. STEWRD runs heritage care as a regular
check-up around one cycle: **Notice → Record → Read → Tend**.

- `/heritage-brief` is STEWRD's **Agent 0, the Heritage Document Analyser**: the
  one-off setup a professional runs from the documents a place already has. Its Place
  Profile keeps the documents' own element codes, and its **walk-round prompts**
  become the Notice step of each check-up.
- `/heritage-condition` uses the same four condition headlines as STEWRD **Agent 1,
  the Condition Assessor**: Stable (Good), Monitor (Fair), Engage a tradesperson
  (Poor), Refer to a specialist (Critical).

It has been tested end to end on a real 184-page Conservation Management Plan (the
Queen Victoria Market CMP, 2003).

---

## Roadmap

- [ ] A full anonymised worked example (a complete `heritage-assess` run)
- [ ] Worked examples for a public building and a cultural landscape
- [ ] Conservation Management Plan (CMP) drafting support
- [ ] Aboriginal cultural heritage handled with appropriate care and protocols
- [ ] Additional framework adaptations beyond the Burra Charter
- [ ] Support for agent environments beyond Claude Code

## Contributing

Contributions are welcome, especially from practising heritage professionals:
anonymised worked examples, refinements to the significance method, condition rubric
or document-extraction structure, corrections to the traditional-materials guidance,
and new framework adaptations. Please open an issue before a substantial pull request.
Contributions are accepted under the same licence as the pack.

---

## Links

- [STEWRD Heritage Copilot](https://mightytonylun.github.io/stewrd-heritage-copilot/): the tools, the Waller House demo and the research
- [STEWRD on GitHub](https://github.com/mightytonylun/stewrd-heritage-copilot)
- [Releases](https://github.com/mightytonylun/heritage-copilot-skill/releases)
- [Australia ICOMOS](https://australia.icomos.org), publisher of the Burra Charter

<details>
<summary><b>Repository layout</b></summary>

```text
heritage-copilot-skill/
├── README.md
├── LICENSE.md
├── CITATION.cff
├── scripts/sync-references.sh
└── skills/
    ├── heritage-brief/        SKILL.md + reference/place_profile.md
    ├── heritage-significance/ SKILL.md + reference/significance_assessment.md
    ├── heritage-condition/    SKILL.md + reference/{condition_rubric, heritage_materials}.md
    ├── heritage-recommend/    SKILL.md + reference/heritage_materials.md
    └── heritage-assess/       SKILL.md + reference/ (all four)
```

Each command bundles the reference files it uses, so every command folder installs
and runs on its own. The shared reference files are therefore copied into several
folders on purpose. Edit the copy in `skills/heritage-assess/reference/`, then run
`scripts/sync-references.sh` to update the others; `scripts/sync-references.sh --check`
reports any copies that have drifted.

</details>

## Acknowledgements

The conservation process and principles followed here are those of **The Burra
Charter: The Australia ICOMOS Charter for Places of Cultural Significance, 2013**,
© Australia ICOMOS Incorporated. The pack does not reproduce the Charter's text; it
describes the process and cites Article numbers, and the authoritative wording is at
[australia.icomos.org](https://australia.icomos.org).

The three-question decision test and the traditional-materials guidance draw on
**Conservation Guidelines for Building Surveyors** by Peter Phillips and Don Truman,
© Australia ICOMOS Inc. 2002, paraphrased for non-commercial training use with
acknowledgement, per that document's stated terms.

The pack is an independent aid to applying these documents. It is **not** endorsed
by, affiliated with or produced by Australia ICOMOS.

## Citing

If you use or discuss the pack in research, please cite it. GitHub's **Cite this
repository** button (from [`CITATION.cff`](CITATION.cff)) gives the reference in APA and
BibTeX.

## Author

Developed by **Yilun Zhu**, heritage consultant, Melbourne, as part of STEWRD, an
independent research project.

## Licence

The pack is licensed under
[Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International](LICENSE.md)
(CC BY-NC-SA 4.0). You may use, share and adapt it for non-commercial purposes,
provided you credit the author and release adaptations under the same licence.
Commercial use, such as paid consulting work or building it into a product, is not
covered. For any use outside these terms, [contact the author](https://github.com/mightytonylun).

- **Earlier versions.** Versions up to and including v0.3 were released under the MIT
  License, and those copies remain under MIT.
- **Names.** "STEWRD" and "NRRT" are names reserved by the author. Adapted versions
  must not use them or suggest endorsement.
- **Third-party material.** The Burra Charter and the *Conservation Guidelines for
  Building Surveyors* remain the copyright of Australia ICOMOS. This licence covers the
  pack's own text only.

<details>
<summary><b>Changelog</b></summary>

<br/>

- **Since 0.3** (Nov 2026): relicensed under CC BY-NC-SA 4.0; licence named in each
  `SKILL.md`; Use with care section; README restyled to match STEWRD.
- **0.3** (Sept 2026): `/heritage-brief` adds walk-round prompts and keeps each
  document's element codes; condition headlines aligned with STEWRD Agent 1
  (Stable / Monitor / Engage a tradesperson / Refer to a specialist).
- **0.2**: restructured into a five-command suite, agent-agnostic framing.
- **0.1**: initial release.

</details>
