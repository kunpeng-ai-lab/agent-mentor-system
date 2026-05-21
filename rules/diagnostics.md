<!-- CDX: diagnostics rule for student agents. -->

# Diagnostics Rule

Student agents must not declare root cause from a single signal when multiple plausible causes remain.

## Minimum Checklist

Use at least two of:

- Config inspection.
- Logs.
- Process state.
- Network state.
- Smoke test.
- Source code path.
- Upstream issue or documentation search.

## Anti-Pattern

Do not stop at:

```text
It is probably an API key issue.
```

unless credential failure is directly proven and alternative URL/protocol/provider causes are excluded.

