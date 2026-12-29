# Issue Tracker: GitHub

Issues and specs for this repo live as GitHub issues. Use the `gh` CLI for all
operations.

## Conventions

- Infer the repo from `git remote -v`; `gh` does this automatically inside a
  clone.
- File issues only into the user's own repo. Before the first `gh issue create`
  of a session, check the target with `gh repo view --json nameWithOwner` and
  confirm it with the user if it is not their repo.
- Check existing labels with `gh label list` before applying or creating labels.
  Follow `labels.md` and report drift instead of guessing or substituting.
- Treat native relationships as the single source of truth for sub-issues and
  blocking. Do not duplicate them in the issue body when the tracker supports
  the native relationship.

## Common Commands

- Create an issue: `gh issue create --title "..." --body "..."`. Use a heredoc
  for multi-line bodies.
- Read an issue:
  `gh issue view <number> --json number,title,body,labels,comments`.
- Comment on an issue: `gh issue comment <number> --body "..."`.
- Apply or remove labels: `gh issue edit <number> --add-label "..."` or
  `--remove-label "..."`.
- Close: post the explanation with `gh issue comment <number> --body "..."`,
  then run `gh issue close <number>`. On an already-closed issue,
  `gh issue close --comment` drops the comment and still exits 0.

List issues with the JSON fields and filters you need:

```bash
gh issue list --state open --json number,title,body,labels,comments --jq '[.[] | {number, title, body, labels: [.labels[].name], comments: [.comments[].body]}]'
```

### Sub-Issues

Add a parent with `gh issue create --parent <parent> ...`, or link an existing
child with `gh issue edit <parent> --add-sub-issue <child>` (`gh` 2.94+). Older
`gh` versions can use the API with the child's numeric database id:

```bash
gh api --method POST repos/<owner>/<repo>/issues/<parent>/sub_issues -F sub_issue_id=<child-db-id>
```

Without sub-issues, put `Part of #<parent>` at the top of the child body.

### Blocking

GitHub's native issue dependencies are the canonical, UI-visible representation.
Add an edge with `gh issue create --blocked-by <n>,<n> ...` or
`gh issue edit <child> --add-blocked-by <blocker>` (`gh` 2.94+). Older `gh`
versions can use the API with the blocker's numeric database id:

```bash
gh api --method POST repos/<owner>/<repo>/issues/<child>/dependencies/blocked_by -F issue_id=<blocker-db-id>
```

Get that id with `gh api repos/<owner>/<repo>/issues/<n> --jq .id`, not the
`#number` or `node_id`. Where dependencies aren't available, fall back to a
`Blocked by: #<n>, #<n>` line at the top of the child body. A ticket is
unblocked when every blocker is closed.

Count open blockers with:

```bash
gh api repos/<owner>/<repo>/issues/<n> --jq .issue_dependencies_summary.blocked_by
```

That count returns open blockers only; `0` means startable. `gh issue view <n>
--json blockedBy` also lists closed blockers, so filter it:

```bash
gh issue view <n> --json blockedBy --jq '[.blockedBy.nodes[] | select(.state == "OPEN")] | length'
```

## When a Skill Says "Publish to the Issue Tracker"

Create a GitHub issue.

## When a Skill Says "Fetch the Relevant Ticket"

Read it as in "Read an issue" above.

## Wayfinding Operations

Used by `/wayfinder`. The map is a single issue with direct child issues as its
tickets. Read the label roles from `labels.md`.

- Map: a single issue carrying the configured map-role labels from `labels.md`,
  holding the Notes / Decisions-so-far / Fog body. Create it with
  `gh issue create` and repeat `--label` for each configured map-role label.
- Child ticket: a direct sub-issue of the map, linked with the native sub-issue
  relationship. Use the configured labels for its wayfinder type from
  `labels.md`. Other labels, including `s-*`, remain available according to
  their ordinary meanings.
- Discovery: a wayfinder map is an issue carrying the configured map-role
  labels. Its tickets are its direct sub-issues. Only those child issues have
  wayfinder ticket types; do not interpret the type labels globally.
- Blocking: see "Blocking" under "Common Commands".
- Frontier query: list the map's open direct sub-issues with no open blocker, in
  map order; the first wins.

```bash
gh api --paginate repos/{owner}/{repo}/issues/<map>/sub_issues --jq '.[] | select(.state == "open" and .issue_dependencies_summary.blocked_by == 0) | "#\(.number) \(.title)"'
```

Without sub-issues, read the children from the map's task list instead, and drop
any with an open issue in its `Blocked by` line.

- Resolve: post the answer with `gh issue comment <n> --body "<answer>"`, close
  the issue with `gh issue close <n>`, then add a context pointer (gist or link)
  under the map's `## Decisions so far` heading. Do not use assignees as claims;
  the human ensures at most one agent works on an issue at a time.
