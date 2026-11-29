---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0052"
slug: lifecycle-pull-order
title: Pull intents into phases by criticality, value and importance within WIP limits
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0049"]
milestone: M5
tags: [lifecycle]
classification:
  kind: feature
  reason: Ports the prototype's prioritisation rules to Go; they decide what runs next but change no stored data.
sizing: { turns: 120, contextFit: 0.45 }
outcome:
  - id: O1
    text: The Go ordering matches ui/src/priority.ts on a shared fixture set that both the Go and the UI test suites read.
    check: tests
  - id: O2
    text: A phase never holds more active intents than its policy.md WIP limit, fast-path intents ride outside the limit, and an intent with an open dependency is not pulled.
    check: tests
  - id: O3
    text: While bugs hold less than the reserved share of work in flight, the top waiting bug takes the next slot ahead of a feature.
    check: tests
  - id: O4
    text: A WIP lease expires unless renewed, and an expired lease frees its slot for the next pull.
    check: tests
---

# Pull intents into phases by criticality, value and importance within WIP limits

## Request

Add `internal/lifecycle`, starting with the pull rules from `ui/src/priority.ts`: criticality first, then value, then a
person's importance, then age; WIP limits per phase from `policy.md`; the bug reserve; dependencies that block; and
fast-path intents that take no slot. WIP leases in the `leases` table say who holds an intent's phase, until when.

Once this lands, ktiro decides what to work on next the same way the prototype shows it, and never takes on more than
the tenant's policy allows.

## Context

- While the demo mode exists the same rules live in two languages (ADR 0002), so a shared fixture keeps them from
  drifting.
- The tenant's value metric is not defined yet, so intents may have no `value`. The plan has to say how they order
  against valued ones within a kind.

## Out of scope

- Gates and phase transitions: the next intent.

## References

- The prototype's prioritisation: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/priority.ts
- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
- The placeholder policy.md of the intents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/intents/files/policy.md
- ADR 0002, a Go backend in patchy's style: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0002-go-backend-in-patchys-style.md
