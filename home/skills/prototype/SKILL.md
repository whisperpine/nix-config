---
description: |
  Build a throwaway prototype to answer a design question. Use when the user
  wants to sanity-check whether a state model or logic feels right, or explore
  what a UI should look like.
name: prototype
---

# Prototype

A prototype is *throwaway code that answers a question*.
The question decides the shape.

## Pick a Branch

Identify which question is being answered, using the user's prompt, the
surrounding code, or by asking if the user is around:

- *"Does this logic / state model feel right?"* -> read [LOGIC.md](./LOGIC.md).
- *"What should this look like?"* -> read [UI.md](./UI.md).

The two branches produce very different artifacts, so getting this wrong wastes
the whole prototype. If the question is genuinely ambiguous and the user isn't
reachable, default to whichever branch better matches the surrounding code (a
backend module -> logic; a page or component -> UI) and state the assumption at
the top of the prototype.

## Rules That Apply to Both

- *Throwaway from day one, and clearly marked as such.* Locate the prototype
  code close to where it will actually be used (next to the module or page it's
  prototyping for) so context is obvious, but name it so a casual reader can see
  it's a prototype, not production. For throwaway UI routes, obey whatever
  routing convention the project already uses; don't invent a new top-level
  structure.
- *Trivial to run.* A UI prototype starts from one command in the project's task
  runner: `just <subcommand>`, `mise run <task>`, `python <path>`,
  `bun run <task>`, etc. A logic demo is a single HTML file the user
  double-clicks. Either way, no thinking required to start it.
- *No persistence by default.* State lives in memory. Persistence is the thing
  the prototype is *checking*, not something it should depend on. If the
  question explicitly involves a database, hit a scratch DB or a local file with
  a clear "PROTOTYPE, wipe me" name.
- *Skip the polish.* No tests, no error handling beyond what makes the
  prototype *runnable*, no abstractions. The point is to learn something fast.
- *Surface the state.* After every action (logic) or on every variant switch
  (UI), print or render the full relevant state so the user can see what
  changed.

## Capture It When Done

Fold any validated decision into the real code. Then capture the prototype as a
*primary source* without leaving a remote branch behind:

1. Commit the prototype on a temporary local branch or detached HEAD. Do not
   push it.
2. Generate one patch against the base commit:
   `git format-patch --binary --base=<base-sha> --stdout <base>..HEAD > <name>.patch`.
   Keep the base SHA in the issue; the patch can conflict if the base moves.
3. Upload the patch to the related issue with
   `gh issue artifact create <issue> <name>.patch`.
4. Link the artifact URL or number from the issue together with the base commit,
   the verdict, and how to apply it with `git am` or `git am --3way`.
5. Keep the local branch or detached commit intact for human review and
   experiments. Ask whether to switch back to the previous branch; delete the
   branch only when the human explicitly confirms.
6. Close the issue only when the workflow resolves it, not as part of upload or
   cleanup.

The main branch keeps only the validated decision. The artifact is the durable
*primary source*; the local branch is a convenience for the current human.
Capture the verdict and the question it settled in the issue.
