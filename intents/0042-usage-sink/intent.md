---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0042"
slug: usage-sink
title: Measure each session's usage at the gateway and cap its spend
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0035", "0039"]
milestone: M4
tags: [usage, agent-runtime]
classification:
  kind: feature
  reason: New measurement and budget control; it changes no existing behaviour and stores no personal data.
sizing: { turns: 130, contextFit: 0.5 }
outcome:
  - id: O1
    text: Each agentgateway access-log record lands once in a usage table with tenant, session, model, input, output, cache-read and cache-write tokens and cost, and a replayed batch is not counted twice.
    check: tests
  - id: O2
    text: A record whose actor maps to no session is kept as unattributed and reported, never dropped and never charged to another tenant.
    check: tests
  - id: O3
    text: When a session's cumulative cost passes its cap, the driver cancels the running task and records why.
    check: tests
---

# Measure each session's usage at the gateway and cap its spend

## Request

Usage that each CLI reports about itself is not trustworthy; the gateway's is. Add `internal/usagesink`, an OTLP logs
receiver that takes agentgateway's access-log records into a PostgreSQL `usage` table, attributed through the actor to
its session, intent and tenant.

agentgateway has rate limits, not lifetime caps, so ktiro keeps a cumulative cap per session from the measured usage and
cancels the A2A task when it is reached. Once this lands, every agent turn has a measured cost, and no session can spend
without bound.

## Context

- The decision record's criterion 5 needs tokens and `llm.cost` within 2% of the provider console; cache reads and
  writes are where gateways and bills usually disagree, so keep the four token classes separate.
- Until policy.md has a schema, the cap comes from the controller's configuration; M5 moves it into policy.
- A global rate limit per actor at agentgateway stays the backstop.

## Out of scope

- Showing usage in the UI: M6.
- Summarising usage into runs/ reports: M5.

## References

- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- The PoC's usage collector: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/manifests/base/agentgateway/usage-collector.yaml
- The PoC's usage report: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/scripts/usage-report.sh
- ADR 0004, PostgreSQL for runtime state: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
