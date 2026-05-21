<!-- CDX: initial student registry rule and local example entries. -->

# Student Registry

## Schema

Each student entry should include:

- Label.
- Runtime.
- Model/provider.
- Primary role.
- Known risks.
- Mentor handling rules.

## Local Example: DST

- Label: `DST`
- Runtime: DeepSeek-TUI terminal
- Model/provider: DeepSeek V4 Pro
- Role: codebase work, harness improvements, diagnostics, handoff execution
- Risks: may overfit to one visible error signal; may require explicit evidence checklist
- Mentor rule: require evidence chain before root-cause declaration

## Local Example: OCH

- Label: `OCH`
- Runtime: OpenCode terminal
- Model/provider: HY3
- Role: implementation and development tasks
- Risks: long streaming tasks may stall; terminal TUI may leak mouse escape sequences after abnormal exit
- Mentor rule: require phase boundaries and log-based stall diagnosis

