<!-- CDX: canonical SOP for local mentor/student operation. -->

# Mentor/Student SOP

## 1. Intake

Capture:

- Owner request.
- Target student.
- Target repository or runtime.
- Whether the task is diagnostic, implementation, review, posting, or publication.
- Whether the task can cause external side effects.

## 2. Classify Risk

High-risk tasks include:

- Public forum posts.
- GitHub issue or PR creation.
- File deletion, service restart, process kill, or credential changes.
- Multi-file framework changes.
- Long autonomous coding runs.

High-risk tasks require an explicit phase plan and owner-visible checkpoint.

## 3. Assign Student Work

A student assignment must include:

- Goal.
- Scope.
- Files or systems allowed to change.
- Evidence required.
- Verification command.
- Stop condition.

## 4. Require Evidence

For diagnosis, require at least two evidence paths when practical:

- Logs.
- Config.
- Process/network state.
- Source code path.
- Smoke test.
- Official docs or upstream issue search.

## 5. Inject Lessons

Create a lesson when a student:

- Misdiagnoses root cause.
- Stops after one evidence path.
- Repeats a known tool failure.
- Needs a new safety pattern.

Lessons must be CDX-signed and include symptom, root cause, evidence, wrong shortcut, checklist, and verification.

## 6. Review

Mentor reviews should lead with findings:

- Severity.
- File/path reference.
- Behavioral impact.
- Required fix.

Summaries and praise are secondary.

