# Internalized Skills

Origin: [mattpocock/skills](https://github.com/mattpocock/skills)

Last synced commit: `558baad362af1352fb24c7998d758ba15ed8d581`

This file records deliberate amendments to internalized skills and, most
importantly, why they exist. When following upstream changes, preserve these
amendments unless the reason no longer applies and the change is explicitly
revisited.

Formatting for all markdown files follows `conform-markdown` and `.rumdl.toml`.
Rules already enforced by rumdl are not repeated here. Personal preferences not
enforced by rumdl still apply, such as never using bold text in markdown files.

## Skill Mapping

| Local skill | Upstream path |
| - | - |
| `code-review` | `skills/engineering/code-review` |
| `codebase-design` | `skills/engineering/codebase-design` |
| `domain-modeling` | `skills/engineering/domain-modeling` |
| `grill-me` | `skills/productivity/grill-me` |
| `grill-with-docs` | `skills/engineering/grill-with-docs` |
| `grilling` | `skills/productivity/grilling` |
| `handoff` | `skills/productivity/handoff` |
| `implement` | `skills/engineering/implement` |
| `improve-codebase-architecture` | `skills/engineering/improve-codebase-architecture` |
| `prototype` | `skills/engineering/prototype` |
| `research` | `skills/engineering/research` |
| `retro` | `skills/engineering/retro` |
| `setup-repo-once` | `skills/engineering/setup-matt-pocock-skills` |
| `tdd` | `skills/engineering/tdd` |
| `to-spec` | `skills/engineering/to-spec` |
| `to-tickets` | `skills/engineering/to-tickets` |
| `wait-what` | `skills/productivity/wait-what` |
| `wayfinder` | `skills/engineering/wayfinder` |
| `writing-for-agents` | `skills/productivity/writing-for-agents` |

Skills without an entry are synced from upstream with formatting changes only.

## Deliberate Amendments

### Handoff

- Removed upstream's `argument-hint` frontmatter field.
  Why: the local skill validator accepts only the supported skill frontmatter
  keys.

### Setup-Repo-Once

- Renamed from `setup-matt-pocock-skills` to `setup-repo-once`.
  Why: the setup is repo-wide configuration for this skill collection, not
  specific to the upstream author's name.
- Uses `docs/agents/labels.md` instead of `triage-labels.md`, covering label
  axes and cardinality, outcome labels, triage role mapping, wayfinder label
  composition, and label drift.
  Why: skills should read per-repo label conventions instead of hard-coding
  literal labels. The drift warning exists because the documented vocabulary is
  a snapshot and the tracker is authoritative for which labels actually exist.
- Checks actual tracker labels during setup, reports drift, and never creates,
  renames, or deletes labels automatically.
  Why: labels are managed centrally in `whisperpine/.github` and cloned into
  repos. Destructive or automatic label changes should be explicit human
  decisions.
- Removed the local markdown issue tracker entirely.
  Why: the author has never used it and does not plan to use it. Keeping an
  unused tracker path adds complexity and contradictions.
- Supports GitHub and freeform "Other" trackers; the upstream GitLab template is
  not internalized.
  Why: the author's repositories use GitHub, and freeform prose covers other
  trackers when needed.
- Wayfinding operations in the GitHub tracker template use configured map/type
  labels, direct sub-issues, and no assignment claim.
  Why: see the wayfinder amendments below.

### Wayfinder

- Replaced the dedicated `wayfinder:map` and `wayfinder:<type>` labels with
  composition of existing labels configured in `docs/agents/labels.md`.
  Why: labels should stay orthogonal and reusable. A map, research, grilling,
  prototype, or task can be described by existing outcome and modifier labels,
  and those modifier labels keep their meanings outside wayfinder.
- Discovers the map by its configured map-role labels and treats only direct
  sub-issues of a map as wayfinder tickets.
  Why: ordinary issues already use `m-research`, `m-discussion`, and
  `m-prototype`; scoping type interpretation to map children avoids collisions.
- Removed the assignment-as-claim mechanism.
  Why: although the upstream author used assignees as a mutex for parallel
  sessions, the simplest chosen solution is for the human to ensure at most one
  agent works on the same issue. Assignees no longer encode wayfinder state, and
  the frontier is simply the open, unblocked child issues.
- Allows all label axes, including `s-*`, on wayfinder issues and treats labels
  as flexible properties rather than rigid combination rules.
  Why: `s-*` is orthogonal to wayfinding, and open/closed, blocking, and labels
  are general issue-tracker concepts rather than wayfinder-only mechanisms.
- Reads wayfinder role labels from `docs/agents/labels.md` instead of repeating
  literal label strings.
  Why: label conventions are per-repo configuration, so wayfinder should adapt
  when a repo uses different label strings.

### Prototype

- Captures the finished prototype as a `git format-patch` artifact attached to
  the related issue with `gh issue artifact create`, instead of keeping a
  throwaway remote branch.
  Why: remote prototype branches accumulate and are annoying to clean up.
  GitHub issue artifacts can store the patch programmatically and serve as a
  durable primary source that another agent can download and apply with
  `git am`.
- Keeps the temporary local branch after upload and asks before switching
  branches or deleting it.
  Why: humans may want to review the prototype or experiment on the local
  branch. Deletion is only safe after explicit confirmation and switching away.
- Uses task runner examples matching the author's repos (`just`, `mise`,
  `python`, `bun`) instead of upstream's package-manager-specific examples.
  Why: these are the runners commonly used in the author's projects.

### To-Spec

- Applies the configured ready-for-human triage role rather than upstream's
  ready-for-agent role, and treats the spec as shared context for agents
  implementing sub-issues.
  Why: humans need to read and manage how a spec gets implemented, including
  splitting it into tickets. A spec is typically not assigned directly to an
  agent, but agents implementing sub-issues still need to zoom out and learn the
  bigger picture from it.

### Implement

- Uses a branch and dedicated PR per ticket instead of only committing to the
  current branch.
  Why: each ticket gets its own reviewable change.
- Does not add labels or milestones to PRs.
  Why: issue labels and milestones are the single source of truth; duplicating
  them on PRs lets the two drift apart.
- Keeps the PR description concise and treats it as part of the squash commit
  message instead of duplicating the issue or detailing the diff.
  Why: the PR is squash merged with its title and description as the commit
  message, and the diff plus linked issue already contain the details.

### To-Tickets

- Does not add `Parent` or `Blocked by` sections to the issue template and
  relies on native tracker relationships. Why: GitHub and GitLab natively
  represent these relationships. Duplicating them in the issue body lets the
  body drift from the real relationship.
- Removed the local markdown ticket template and publish path.
  Why: see the removal of the local tracker under `setup-repo-once`.
- Reads the configured ready-for-agent triage role from
  `docs/agents/labels.md` instead of hard-coding `s-for-agent`.
  Why: label conventions are per-repo configuration, and labels should not be
  duplicated in skill prose.
- Calls the `conform-issue-title` skill when available.
  Why: the author maintains a local issue-title convention skill.
- Does not include upstream updates that reintroduce `Parent` or `Blocked by`
  sections.
  Why: that conflicts with the deliberate reliance on native relationships.
- Heading style in issue templates is formatter output, not a semantic
  amendment.
