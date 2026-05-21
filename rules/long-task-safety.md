<!-- CDX: long-task safety rule for student agents. -->

# Long-Task Safety

If a task may require more than 10 tool calls, more than 3 files, or more than 10 minutes, the student must split it into phases.

## Required Student Behavior

1. Propose 2-5 phases.
2. Complete only the first coherent phase.
3. Report files touched, evidence, verification, and remaining risk.
4. Wait for owner or mentor confirmation before continuing if the next phase is risky.

## Standard Sentence

```text
This task is long and may be risky for the current model/runtime. I recommend splitting it into these phases: 1. <phase>, 2. <phase>, 3. <phase>. I will complete the first phase and report back before continuing.
```

