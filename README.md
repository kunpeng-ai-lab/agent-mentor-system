<!-- CDX: initial open-source-ready project scaffold for the mentor/student agent workflow. -->

# Agent Mentor System

By **鲲鹏AI探索局** · [kunpeng-ai.com](https://kunpeng-ai.com/)

Agent Mentor System is a lightweight operating model for supervising multiple AI agent terminals through a mentor/student workflow.

The mentor agent defines task boundaries, reviews evidence, injects reusable lessons, and prevents student agents from repeating unsafe or low-precision behaviors. Student agents execute bounded work, report progress, and load signed lessons before continuing.

## Status

This project is an early local draft. It is designed to become an open-source project later, but the current version is intentionally simple and file-based.

## Core Concepts

- **Mentor**: the coordinating agent. In the current local workflow, this is CDX.
- **Student**: an execution agent supervised by the mentor.
- **Owner**: the human operator who approves risky work and receives concise reports.
- **Lesson**: a reusable experience record written after a failure, misdiagnosis, or durable workaround.
- **CDX attribution**: all mentor-authored rules, lessons, scripts, and framework changes must be signed so students can self-audit and learn.

## Current Local Students

These are examples for the current workspace, not hard-coded product requirements:

- `DST`: DeepSeek-TUI terminal connected to DeepSeek V4 Pro.
- `OCH`: OpenCode terminal connected to HY3.

## Repository Layout

```text
agent-mentor-system/
  README.md
  ROADMAP.md
  LICENSE
  docs/
    architecture.md
    mentor-student-sop.md
    experience-injection.md
    open-source-plan.md
  rules/
    attribution.md
    diagnostics.md
    long-task-safety.md
    student-registry.md
  skills/
    mentor-agent/
      SKILL.md
      references/
      scripts/
    student-agent/
      SKILL.md
      references/
  templates/
    handoff.md
    lesson.md
    review.md
    student-self-check.md
  examples/
    dst-profile.md
    och-profile.md
```

## Quick Start

1. Read `docs/mentor-student-sop.md`.
2. Register students in `rules/student-registry.md`.
3. Use `skills/mentor-agent/SKILL.md` when coordinating, reviewing, or injecting lessons.
4. Use `skills/student-agent/SKILL.md` when a student needs to execute bounded work under mentor rules.
5. Use templates in `templates/` for handoffs, reviews, and lesson records.

## Design Principles

- Evidence before conclusion.
- Small phases before long autonomous loops.
- Dry-run before destructive action.
- Signed mentor changes before student self-learning.
- Public artifacts must be redacted by default.

## Current Limitations

- No package manager or installer yet.
- No automated sync into Codex/OpenCode/DeepSeek-TUI skill directories yet.
- Student loading behavior is still manual.
- Examples are workspace-specific and should be generalized before publication.

## Author

Created and maintained by **鲲鹏AI探索局**.

- Website: [https://kunpeng-ai.com/](https://kunpeng-ai.com/)
- GitHub: [https://github.com/kunpeng-ai-lab](https://github.com/kunpeng-ai-lab)
