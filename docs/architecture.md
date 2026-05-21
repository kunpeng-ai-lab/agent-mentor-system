<!-- CDX: architecture note for mentor/student workflow. -->

# Architecture

## Roles

The system has three human/agent-facing roles:

- **Owner**: the human operator.
- **Mentor**: the supervising agent, currently CDX.
- **Student**: a worker agent terminal such as DST or OCH.

## Control Flow

```text
Owner request
  -> Mentor classifies risk and target student
  -> Mentor creates task instructions or review
  -> Student executes one bounded phase
  -> Student reports evidence and verification
  -> Mentor reviews and injects lessons if needed
  -> Owner approves continuation or publication
```

## Artifact Types

- `handoff`: task instructions from mentor to student.
- `review`: mentor findings after a student patch or diagnosis.
- `lesson`: durable experience injected after a recurring failure.
- `rule`: standing behavior requirement.
- `profile`: student-specific runtime and risk description.

## Safety Boundary

The mentor does not assume student autonomy is safe for long or public actions. Public posts, GitHub issues, PRs, destructive commands, and broad framework changes require discussion-first handling unless the owner explicitly authorizes execution.

