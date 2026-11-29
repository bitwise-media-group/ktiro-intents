---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0041"
slug: ask-for-help-inbox
title: Let agents ask people for help through ktiro's tools server
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0039", "0037"]
milestone: M4
tags: [hil, mcp, agent-runtime]
classification:
  kind: feature
  reason: New capability for agents to reach people; it writes records only through validated, tenant-scoped paths.
sizing: { turns: 160, contextFit: 0.55 }
outcome:
  - id: O1
    text: An interruption raised through the tool is validated against the interruption schema, takes the next hil/ number for its intent, lands in the HIL inbox, and queues exactly one outbox entry whose file passes ktiro lint.
    check: tests
  - id: O2
    text: Revising the options of an open interruption updates the inbox and queues the revised file, and revising or withdrawing an answered interruption is refused.
    check: tests
  - id: O3
    text: Recording an answer resumes the paused Session with the answer as its next turn exactly once, even when the answer is recorded twice.
    check: tests
  - id: O4
    text: A call whose actor identity resolves to another tenant's session, or to no session, is refused.
    check: tests
---

# Let agents ask people for help through ktiro's tools server

## Request

The `ask-for-help` skill tells agents to raise interruptions through the `ktiro` MCP server, which the agents template
already declares as a RemoteMCPServer behind `ktiro-tools`, but there is no server. Build it, with its first tools:
raise an interruption, revise its options, withdraw it, and read its state.

The server resolves the caller from the actor identity the gateway forwards to a session, and so to a tenant and an
intent. It validates the record with `internal/records`, keeps it in a HIL inbox table in PostgreSQL, and queues
`hil/NNN-interruption.md` in the outbox. When an answer is recorded, the driver resumes the Session with it. Once this
lands, an agent that reaches a decision it should not take alone can stop and ask, and carry on when a person answers.

## Context

- Interruptions and gates share one number sequence per intent. No answer is ever accepted by timeout.
- The outbox table exists; the worker that commits its entries is M5. Until then the entries wait, which is enough for
  the tests here.
- Which binary serves the tools is the plan's choice. ktiro-controller exists from M4; ktiro-server arrives in M6.

## Out of scope

- Assigning interruptions to people and reassigning them: M6.
- Answering from git or the CLI: M5.
- The conversation around an interruption: the conversations intent.
- Records, lease and changeset tools: M5.

## References

- The ask-for-help skill: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/skills/ask-for-help/SKILL.md
- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The interruption schema: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/schemas/records/interruption.schema.json
- The agents template's tools and workspace egress: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/manifests/tools.yaml.tmpl
- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
