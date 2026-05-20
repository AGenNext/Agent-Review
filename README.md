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
- review type definitions

Agent-Review does not own:

- final platform approval
- deployment approval
- runtime enforcement
- commit authority

## Review types

Agent-Review supports multiple review types, including:

- Agent Access Review
- Code Review
- Deployment Review
- Security Review
- Compliance Review
- Handoff Review
- Payment Review
- Evolution Review
- Incident Review
- Architecture Review

## Agent Access Review

Agent Access Review certifies, constrains, or recommends revocation of agent access across tools, data, SaaS apps, secrets, runtimes, workspaces, and delegated authority.

It should evaluate:

- current access held by the agent
- requested access
- business justification
- privilege level
- duration of access
- data exposure
- tool/action scope
- owner approval evidence
- policy compliance
- revocation or restriction recommendation

Agent Access Review produces findings and recommendations only.

Agent-Platform makes the final access decision, usually with Agent-IGA enforcement.

## Relationship

```txt
Agent-Review
  produces review findings/recommendations
  ↓
Agent-Platform
  makes final accept/reject decision
```
