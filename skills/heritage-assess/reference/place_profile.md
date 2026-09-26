# Place Profile — Reading Heritage Documents

Supports the `heritage-brief` command, and Phase 0 of `heritage-assess`. Phase 0 reads the documents a place
already has and extracts a structured **Place Profile** plus a plain-English **Place
Brief**. The aim is simple: the knowledge a heritage professional already wrote down
usually never reaches the people doing the day-to-day care. Phase 0 closes that gap.

This is extraction, not interpretation. Report what the documents say — do not add
conservation opinions of your own at this stage.

---

## What to read

Heritage places accumulate documents over decades, in mixed formats and quality:

- Conservation Management Plans (CMPs) and Conservation Plans
- Heritage Impact Assessments (HIAs)
- Statements of Heritage Significance
- Asset management plans and maintenance schedules
- Previous condition reports and inspection notes, any format
- Heritage register entries and council schedules of significance
- Archival photographs, site history notes, the user's own typed notes

Accept PDF, Word, plain text, or pasted text. Typed notes count — there is no
requirement for a formal document.

---

## Extraction discipline

- **Extract only what is written.** Never infer dates, makers, materials, or findings
  that are not in the documents. This is Hard Rule 4 of the skill.
- **Cite the source** of every item — which document, and where possible which
  section or page.
- **Keep the document's element codes.** Where a report labels elements (e.g.
  "HFA-14", "W-08", "Room 12"), carry that code exactly as written. Stable codes let
  later check-ups, registers and spreadsheets match the same element over time.
- **Flag confidence.** Mark each item high / medium / low confidence. A clear
  heading-level statement is high; an aside buried in prose is lower.
- **Record contradictions.** Documents from different authors or years often
  disagree. Record both readings and note the conflict — do not silently pick one.
- **Conservation policies are often implicit.** Watch for conditional and hedged
  language: "where practicable", "should not", "subject to approval", "requires
  consent", "to be retained". These are policy even when not labelled as such.
- **Significance statements vary enormously** — from a single paragraph to a 50-page
  thematic analysis. Capture the essence; do not pad a thin statement or truncate a
  rich one.

---

## The Place Profile structure

Produce the profile as Markdown under these headings. Omit a heading only if no
document touches it — and say so.

```markdown
## Place Profile — [place name]

### Significance summary
Plain-language summary of why the place matters, drawn from the documents.

### Significant fabric
| Code | Element | Significance level (as stated) | Conservation notes | Source |
|------|---------|-------------------------------|--------------------|--------|

### Known vulnerabilities
| Code | Issue / at-risk element | Stated urgency | Source | Confidence |
|------|-------------------------|----------------|--------|------------|

### Conservation policies and constraints
- What must not be altered / requires consent / is otherwise restricted — with source.

### Maintenance history
| Date | Work done | Notes | Source |
|------|-----------|-------|--------|

### Outstanding actions
Recommended works named in the documents but not recorded as completed — with source.

### Walk-round prompts
| # | What to check (plain words) | Codes | Risk | Why (source) |
|---|-----------------------------|-------|------|--------------|

### Source documents
| Title | Date | Type | Extraction confidence |
|-------|------|------|-----------------------|

### Review flags
Low-confidence extractions, ambiguous wording, and contradictions between documents —
the items a person should check first.
```

---

## Writing the Place Brief

The profile above is structured; the **Place Brief** is the human-readable companion.
A volunteer custodian should be able to read it in a few minutes and come away
knowing how to act. Cover, in plain language:

1. **What matters here** — the significance, in two or three sentences.
2. **What is already known to be at risk** — the vulnerabilities, worst first.
3. **What must not be touched without advice** — the binding constraints.
4. **What is still outstanding** — works recommended but not yet done.
5. **What to check** — the review flags, so the reader knows what is uncertain.
6. **What to look at on each walk-round** — the walk-round prompts, in brief.

Avoid jargon. Where a document uses a technical term, gloss it once.

---

## Walk-round prompts

The profile ends with a short list of **walk-round prompts**: the things a volunteer
should look at on every routine check, so the professional's knowledge travels with
them. In STEWRD's care cycle (Notice → Record → Read → Tend) these prompts are the
**Notice** step; a professional sets them up once from the documents, and items kept
under watch are added after each check-up.

- Draw prompts **only** from the documents: known vulnerabilities, outstanding
  actions, and anything the documents say to monitor. Never invent a risk.
- Write each as one thing a person can see or check on a walk, in plain words:
  "After heavy rain, check the corner below Window 8" — not "inspect drainage".
- Tie each prompt to its element codes and a risk tag where one applies: **Water**,
  **Safety**, **Pest**, **Collection**.
- Mark anything that must not be touched: "look, don't touch" (e.g. suspected asbestos).
- Keep the list short, usually 5–12 prompts, worst risks first.

---

## Handover to the conservation assessment (Mode B)

When the skill continues into Phases 1–4, the Place Profile seeds them:

- **Significance summary and significant fabric** → starting point for Phase 2; the
  skill confirms and extends rather than starting blank.
- **Known vulnerabilities** → each is checked specifically in Phase 3.
- **Conservation policies and constraints** → bind the Phase 4 recommendations.
- **Outstanding actions** → folded into the Phase 4 priorities.

The profile is evidence of what *was* recorded. It can be out of date — a 2015 CMP
may not reflect the place in 2026. Treat it as a strong starting point that current
observation can update, not as the final word.
