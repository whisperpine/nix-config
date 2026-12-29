# Skills for Agents

## Native Skills

These skills are written from scratch.

- [conform-frontmatter](./conform-frontmatter/SKILL.md)
- [conform-issue-title](./conform-issue-title/SKILL.md)
- [conform-markdown](./conform-markdown/SKILL.md)
- [conform-pr-title](./conform-pr-title/SKILL.md)
- [conventional-commits](./conventional-commits/SKILL.md)
- [respect-formatter](./respect-formatter/SKILL.md)
- [respect-lsp](./respect-lsp/SKILL.md)
- [section-separator](./section-separator/SKILL.md)

## Internalized Skills

These skills are copied from somewhere else, and modified for my use cases.

See [INTERNALIZED.md](./INTERNALIZED.md) for deliberate amendments to
internalized skills.

Originated from [mattpocock/skills](https://github.com/mattpocock/skills):

- [code-review](./code-review/SKILL.md)
- [codebase-design](./codebase-design/SKILL.md)
- [domain-modeling](./domain-modeling/SKILL.md)
- [grill-me](./grill-me/SKILL.md) (user-invoked)
- [grill-with-docs](./grill-with-docs/SKILL.md) (user-invoked)
- [grilling](./grilling/SKILL.md)
- [handoff](./handoff/SKILL.md) (user-invoked)
- [implement](./implement/SKILL.md) (user-invoked)
- [improve-codebase-architecture](./improve-codebase-architecture/SKILL.md)
  (user-invoked)
- [prototype](./prototype/SKILL.md) (user-invoked)
- [research](./research/SKILL.md)
- [retro](./retro/SKILL.md) (user-invoked)
- [setup-repo-once](./setup-repo-once/SKILL.md) (user-invoked)
- [tdd](./tdd/SKILL.md)
- [to-spec](./to-spec/SKILL.md) (user-invoked)
- [to-tickets](./to-tickets/SKILL.md) (user-invoked)
- [wait-what](./wait-what/SKILL.md) (user-invoked)
- [wayfinder](./wayfinder/SKILL.md) (user-invoked)
- [writing-for-agents](./writing-for-agents/SKILL.md)

Skills workflow:

Single-session idea:\
`grill-with-docs` (sharpen the thinking and record domain docs)
  -> `to-spec` (synthesize the discussion into a spec)
  -> `to-tickets` (split the spec into blocking slices)
  -> `implement` per ticket

Huge, foggy effort too big for one session:\
`wayfinder` (resolve decision tickets until the map is clear)
  -> `to-spec` (collapse the decisions into a spec)
  -> `to-tickets` (split the spec into blocking slices)
  -> `implement` per ticket

## Installed Skills

These skills are installed from external sources and kept intact
(see [.skill-lock.json](../vercel-skills/.skill-lock.json)).
