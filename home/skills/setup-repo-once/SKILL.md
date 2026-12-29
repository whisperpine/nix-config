---
description: >
  Configure this repo for the engineering skills - set up its issue tracker,
  label vocabulary, and domain doc layout. Run once before first use of the
  other skills depending on the output of this skill.
disable-model-invocation: true
name: setup-repo-once
---

# Setup Repo Once

Scaffold the per-repo configuration that skills assume:

- Issue tracker - where issues live (GitHub by default).
- Labels - the strings used for canonical roles and the label axes and
  cardinality conventions.
- Domain docs - where `GLOSSARY.md` and ADRs live, and the consumer rules for
  reading them.

This is a prompt-driven skill, not a deterministic script.
Explore, present what you found, confirm with the user, then write.

The Process is written below.

## 1. Explore

Look at the current repo to understand its starting state.
Read whatever exists; don't assume:

- `git remote -v` and `.git/config` - is this a GitHub repo? Which one?
- `AGENTS.md` and `CLAUDE.md` at the repo root - does either exist?
  Is there already an `## Agent skills` section in either?
- `GLOSSARY.md` and `GLOSSARY-MAP.md` at the repo root.
- `docs/agents/` - does this skill's prior output already exist?
- `docs/adr/` and any `src/*/docs/adr/` directories.
- If the repo uses GitHub, the actual labels with
  `gh label list --limit 200 --json name,description`.

## 2. Present Findings and Ask

Summarise what's present and what's missing. Then walk the user through the
three decisions one at a time - present a section, get the user's answer, then
move to the next. Don't dump all three at once.

Propose the recommended answer first so the user can accept it quickly. Each
section starts with a short explainer about what the setting is and why the
skills need it.

### Section "A" - Issue Tracker

> Explainer: The "issue tracker" is where issues live for this repo. Skills
> such as `to-spec`, `to-tickets`, and `wayfinder` read from and write to it.
> They need to know whether to call `gh issue create` or follow some other
> workflow you describe.

Default posture: these skills are designed for GitHub. If a `git remote` points
at GitHub, propose that. Otherwise (or if the user prefers), offer:

- GitHub - issues live in the repo's GitHub Issues (uses the `gh` CLI).
- Other (Jira, Linear, etc.) - ask the user to describe the workflow in one
  paragraph; the skill records it as freeform prose.

Local markdown issue tracking is not supported.

A GitHub tracker needs a reachable repo. If no `git remote` points at GitHub,
get the repo URL from the user and wire it up before going further. Done when
`gh repo view` prints the project from inside this directory; if it cannot, stop
and tell the user what is missing.

### Section "B" - Label Vocabulary

> Explainer: Skills apply labels, and the repo uses labels on several
> independent axes. The label file records the prefix meanings and cardinality
> rules, the outcome values, the triage role mapping, and the wayfinder label
> composition. It also warns agents to verify the documented vocabulary against
> the labels that actually exist in the tracker.

Present the default vocabulary:

- Axes: `a-*` area (zero or more), `o-*` outcome (exactly one once known),
  `s-*` state (exactly one for triaged issues), `p-*` priority (zero or one),
  `d-*` difficulty (zero or one), `m-*` meta modifier (zero or more).
- Outcomes: `o-doc`, `o-impl`, `o-action`.
- Triage roles: `s-needs-triage`, `s-needs-info`, `s-for-agent`,
  `s-for-human`, `s-wontfix`.
- Wayfinder defaults: map `o-doc` + `m-map`; research `o-doc` + `m-research`;
  prototype `o-impl` + `m-prototype`; grilling `o-doc` + `m-discussion`; task
  `o-action` with no method modifier.

For GitHub, compare the defaults with the labels returned by `gh label list`.
Show missing, renamed, and extra labels as drift. Ask the user to confirm the
mapping before writing. Do not create, rename, or delete labels automatically.
The repo's actual labels are authoritative for what exists; the written file is
the intended convention.

### Section "C" - Domain Docs

> Explainer: Some skills read `GLOSSARY.md` to learn the project's domain
> language, and `docs/adr/` for past architectural decisions. They need to know
> whether the repo has one global glossary or multiple contexts so they look in
> the right place.

Default to single-context: one `GLOSSARY.md` plus `docs/adr/` at the repo root.
Offer multi-context only when exploration found several bounded contexts. A
multi-context repo uses `GLOSSARY-MAP.md` at the root pointing to per-context
`GLOSSARY.md` files.

## 3. Confirm and Edit

Show the user a draft of:

- The `## Agent skills` block to add to whichever of `CLAUDE.md` / `AGENTS.md`
  is being edited (see step 4 for selection rules).
- The contents of:
  - `docs/agents/issue-tracker.md`
  - `docs/agents/labels.md`
  - `docs/agents/domain.md`

Let them edit before writing.

## 4. Write

Pick the file to edit:

- If `CLAUDE.md` exists, edit it.
- Else if `AGENTS.md` exists, edit it.
- If neither exists, ask the user which one to create - don't pick for them.

Never create `AGENTS.md` when `CLAUDE.md` already exists (or vice versa) -
always edit the one that's already there.

If an `## Agent skills` block already exists in the chosen file, update its
contents in-place rather than appending a duplicate. Don't overwrite user edits
to the surrounding sections.

The block:

```markdown
## Agent skills

### Issue tracker

[one-line summary of where issues are tracked]. See `docs/agents/issue-tracker.md`.

### Labels

[one-line summary of the label vocabulary and drift check]. See `docs/agents/labels.md`.

### Domain docs

[one-line summary of layout - "single-context" or "multi-context"]. See `docs/agents/domain.md`.
```

Then write the three docs files using the seed templates in this skill folder as
a starting point:

- [issue-tracker-github.md](./issue-tracker-github.md) - GitHub issue tracker.
- [labels.md](./labels.md) - label vocabulary and mappings.
- [domain.md](./domain.md) - domain doc consumer rules and layout.

For "other" issue trackers, write `docs/agents/issue-tracker.md` from scratch
using the user's description.

## 5. Done

Tell the user the setup is complete. Mention they can edit
`docs/agents/*.md` directly later; re-running this skill is only necessary if
they want to switch issue trackers or restart from scratch.
