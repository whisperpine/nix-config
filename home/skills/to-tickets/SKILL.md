---
description: |
  Break a plan, spec, or the current conversation into a set of tracer-bullet
  tickets, each declaring its blocking edges, published to the configured
  issue tracker.
disable-model-invocation: true
name: to-tickets
---

# To Tickets

Break a plan, spec, or conversation into a set of *tickets*: tracer-bullet
vertical slices, each declaring the tickets that *block* it.

The issue tracker and label vocabulary should have been provided to you; label
conventions live in `docs/agents/labels.md`. If not, tell the user to run
`/setup-repo-once`.

## Process

### 1. Gather Context

Work from whatever is already in the conversation context. If the user passes a
reference (a spec path, an issue number or URL) as an argument, fetch it and
read its full body and comments.

### 2. Explore the Codebase (Optional)

If you have not already explored the codebase, do so to understand the current
state of the code. Ticket titles and descriptions should use the project's
domain glossary vocabulary, and respect ADRs in the area you're touching.

Look for opportunities to prefactor the code to make the implementation easier.
"Make the change easy, then make the easy change."

### 3. Draft Vertical Slices

Break the work into *tracer bullet* tickets.

<vertical-slice-rules>

- Each slice cuts a narrow but COMPLETE path through every layer (schema, API,
  UI, tests): vertical, NOT a horizontal slice of one layer.
- A completed slice is demoable or verifiable on its own.
- Each slice is sized to fit in a single fresh context window.
- Any prefactoring should be done first.

</vertical-slice-rules>

Give each ticket its *blocking edges*: the other tickets that must complete
before it can start. A ticket with no blockers is ready to start immediately.

*Wide refactors are the exception to vertical slicing.* A *wide refactor* is
one mechanical change (rename a column, retype a shared symbol) whose *blast
radius* fans across the whole codebase, so a single edit breaks thousands of
call sites at once and no vertical slice can land green. Don't force it into a
tracer bullet; sequence it as *expand-contract*. First expand: add the new
form beside the old so nothing breaks. Then migrate the call sites over in
batches sized by blast radius (per package, per directory), each batch its own
ticket blocked by the expand, keeping CI green batch to batch because the old
form still exists. Finally contract: delete the old form once no caller remains,
in a ticket blocked by every migrate batch. When even the batches can't stay
green alone, keep the sequence but let them share an integration branch that all
block a final integrate-and-verify ticket; green is promised only there.

### 4. Quiz the User

Present the proposed breakdown as a numbered list. For each ticket, show:

- Title: short descriptive name.
- Blocked by: which other tickets (if any) must complete first.
- What it delivers: the end-to-end behaviour this ticket makes work.

Ask the user:

- Does the granularity feel right? (too coarse / too fine)
- Are the blocking edges correct: does each ticket only depend on tickets that
  genuinely gate it?
- Should any tickets be merged or split further?

Iterate until the user approves the breakdown.

### 5. Publish the Tickets to the Configured Tracker

Publish the approved tickets to the configured issue tracker. Publish one issue
per ticket in dependency order (blockers first) so each ticket's blocking edges
can reference real identifiers. Use the platform's native relationships
(sub-issues and blocking links) as the single source of truth; do not duplicate
parent or blocking information in the issue body. If the source was an existing
issue, make each ticket its sub-issue (tracker doc's operation). Apply the
configured ready-for-agent triage role from `docs/agents/labels.md` unless
instructed otherwise; the tickets are agent-grabbable by construction. If the
`conform-issue-title` skill is available, call the Skill tool with
"conform-issue-title" before creating the issues.

Work the *frontier*: any ticket whose blockers are all done. For a purely
linear chain that means top to bottom.

Do NOT close or modify any parent issue.

<issue-template>

### What to Build

The end-to-end behaviour this ticket makes work, from the user's perspective,
not layer-by-layer implementation.

### Acceptance Criteria

- [ ] Criterion 1
- [ ] Criterion 2

</issue-template>

In every ticket, avoid specific file paths or code snippets: they go stale fast.
Exception: if a prototype produced a snippet that encodes a decision more
precisely than prose can (state machine, reducer, schema, type shape), inline it
and note briefly that it came from a prototype. Trim to the decision-rich parts,
not a working demo, just the important bits.
