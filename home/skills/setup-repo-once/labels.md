# Labels

Label vocabulary and conventions for this repo's issue tracker.

## Axes and Cardinality

Label prefixes identify orthogonal axes:

- `a-*` (area): zero or more values.
- `o-*` (outcome): exactly one value once the outcome is known.
- `s-*` (state): exactly one value.
- `p-*` (priority): zero or one value.
- `d-*` (difficulty): zero or one value.
- `m-*` (meta modifier): zero or more values.

Labels describe properties, not prescribed workflows. Agents may compose them
when it makes sense rather than following rigid combination rules.

## Outcome Labels

Outcome labels are mutually exclusive. Choose the primary outcome:

| Label | Meaning |
| - | - |
| `o-doc` | The outcome is a document, spec, or decision recorded in docs or the issue itself. |
| `o-impl` | The outcome is a change in the repository (code, config, tests, and so on). |
| `o-action` | The outcome is a one-off action outside the repository, such as signing up for a service, provisioning access, or moving data. |

An implementation that also updates docs is `o-impl`, not `o-impl` + `o-doc`.

## Triage Roles

Skills speak in terms of canonical triage roles. This table maps them to the
actual label strings used in this repo's issue tracker:

| Role | Label | Meaning |
| - | - | - |
| `needs-triage` | `s-needs-triage` | Maintainer needs to evaluate this issue. |
| `needs-info` | `s-needs-info` | Waiting on reporter for more information. |
| `ready-for-agent` | `s-for-agent` | Fully specified, ready for an AFK agent. |
| `ready-for-human` | `s-for-human` | Requires human implementation or management. |
| `wontfix` | `s-wontfix` | Will not be actioned. |

When a skill mentions a triage role, use the corresponding label string from
this table.

## Wayfinder Composition

Wayfinder reads its role labels from this table. The default composition is:

| Wayfinder role | Labels |
| - | - |
| Map | `o-doc`, `m-map` |
| Research | `o-doc`, `m-research` |
| Prototype | `o-impl`, `m-prototype` |
| Grilling | `o-doc`, `m-discussion` |
| Task | `o-action` with no method modifier |

The labels remain reusable outside wayfinder. In particular, ordinary issues
may carry `m-research`, `m-discussion`, or `m-prototype` according to their
ordinary meanings. Only direct sub-issues of a map are wayfinder tickets.

## Label Drift

This file is a documented snapshot, not proof that a label exists in the
tracker. Before applying labels, list the tracker's actual labels and compare
them with this file. Treat the tracker as authoritative for what exists. If you
find missing, renamed, or extra labels, report the drift and ask before applying
or creating anything. Do not silently substitute a similar label.
