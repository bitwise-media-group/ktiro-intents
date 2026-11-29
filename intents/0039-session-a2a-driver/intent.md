---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0039"
slug: session-a2a-driver
title: Drive one kagent Session per intent with an A2A driver
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
milestone: M4
tags: [agent-runtime, session]
classification:
  kind: feature
  reason: New capability that talks to kagent's API; it holds no credential and stores only session ids and state.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: "Starting work on an intent twice gives one Session: the driver records kagent's context id in a sessions table and reuses it for every later turn."
    check: tests
  - id: O2
    text: Against a fake A2A server, a turn streams to completion or to a reported failure, and a stream cut mid-turn resumes without losing or duplicating events.
    check: tests
  - id: O3
    text: Cancelling a running turn stops the task through CancelTask and records the session as cancelled with the reason.
    check: tests
  - id: O4
    text: The sessions table carries tenant_id under FORCE ROW LEVEL SECURITY, and a read from another tenant returns nothing.
    check: tests
---

# Drive one kagent Session per intent with an A2A driver

## Request

ktiro's lifecycle needs to talk to its agents. Add `internal/session`, the A2A driver the decision record planned as
patchy's Phase 2: it starts a kagent Session for an intent, sends a message as the next turn, streams the task's events,
survives the actor suspending between turns, and cancels a task on request. One intent is one Session (`contextId`), so
later phases are later turns with the context of earlier ones.

Record each Session in a new `sessions` table (tenant, intent, agent, context and task ids, state) so the usage sink,
the tools server and the controller can map an actor back to its intent.

## Context

- The PoC's `run-session.sh` is the reference for the A2A calls kagent 1.0.1 accepts, including the resume after a
  24-hour suspend (criterion 6) and CancelTask (the budget path).
- Migrations are goose files embedded in the binary, portable to Cloud SQL and RDS, with RLS on every tenant table.

## Out of scope

- Deciding when to start or advance a Session: the lifecycle, M5.
- Archiving transcripts: the seal intent.

## References

- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- The PoC's session driver script: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/scripts/run-session.sh
- internal/store and its connection contract: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/store/doc.go
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
- ADR 0004, PostgreSQL for runtime state: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
