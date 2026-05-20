# Agent-Review

Agent-Review provides review mechanics, review findings, comments, recommendations, and structured review outputs for AGenNext.

## Decision

Agent-Review does not own the final platform approval.

Agent-Platform is the final review authority.

## Scope

Agent-Review owns:

- review workflows
- review findings
- review annotations
- review comments
- review recommendations
- structured review outputs
- review evidence linking

Agent-Review does not own:

- final platform approval
- deployment approval
- runtime enforcement
- commit authority

## Relationship

```txt
Agent-Review
  produces review findings/recommendations
  ↓
Agent-Platform
  makes final accept/reject decision
```
