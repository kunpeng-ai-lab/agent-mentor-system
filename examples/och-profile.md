<!-- CDX: local example profile for OCH. -->

# OCH Profile

OCH is the OpenCode student connected to HY3.

## Strengths

- Implementation tasks.
- Fast iteration in an existing workspace.

## Risks

- Long HY3 streaming tasks may stall after many tool loops.
- TUI terminal state may leak mouse escape sequences after abnormal exit.

## Mentor Handling

- Require long-task phase boundaries.
- Use dry-run before destructive actions.
- Diagnose stalls through logs, TCP state, and smoke tests before blaming credentials.

