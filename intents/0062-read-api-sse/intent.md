---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0062"
slug: read-api-sse
title: Stream intents, flow and each person's work over the API
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0060", "0061"]
milestone: M6
tags: [api, sse]
classification:
  kind: feature
  reason: New read API over existing projections, scoped to the caller's tenant.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: The API returns intents with their records, the flow per phase with WIP, and the backlog in the lifecycle's pull order, for the caller's tenant only.
    check: tests
  - id: O2
    text: My work lists exactly the interruptions and gates assigned to the caller.
    check: tests
  - id: O3
    text: Changes to the projection, the HIL inbox or the outbox reach the caller's tenant's server-sent event streams and never another tenant's.
    check: tests
  - id: O4
    text: An event reaches connected clients within 1 s at p95 of the change being committed in PostgreSQL, with 100 clients connected.
    check: benchmark
  - id: O5
    text: A write still waiting in the outbox shows as pending until its commit lands.
    check: tests
---

# Stream intents, flow and each person's work over the API

## Request

Give the UI what it reads today from the demo store: intents and their records, the flow and backlog, each person's
work, and usage, from ktiro-server's API, with server-sent events so views update as the controller works.

Writes reach git asynchronously through the outbox (ADR 0003), so the API shows them as pending until they land.

## Context

- patchy's status server streams over SSE (`internal/web/sse.go`); PostgreSQL LISTEN/NOTIFY is one way to fan out.

## Out of scope

- Writes: the next intent.

## References

- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
- The prototype's record types: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
- The prototype's prioritisation: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/priority.ts
- patchy's SSE: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/web/sse.go
