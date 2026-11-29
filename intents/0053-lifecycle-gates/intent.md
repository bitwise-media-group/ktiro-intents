---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0053"
slug: lifecycle-gates
title: Open, decide and auto-skip gates at each phase boundary
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0052", "0050"]
milestone: M5
tags: [lifecycle, gates]
classification:
  kind: feature
  reason: Ports the prototype's phase transitions; a gate skipped wrongly would bypass a person, so the never-skip rules are part of the rubric.
sizing: { turns: 160, contextFit: 0.6 }
outcome:
  - id: O1
    text: Each phase boundary opens exactly one gate whose subject entries fit the gate table and bind repository, commit, path and digest.
    check: tests
  - id: O2
    text: A gate that meets a policy.md auto-skip rule is recorded as auto-skipped with the rule id and the evidence values the rule read, and one that does not waits for a person.
    check: tests
  - id: O3
    text: After changes-requested the intent returns to its phase, and the next gate opens with a new number on the revised bytes.
    check: tests
  - id: O4
    text: Business review of a functional change, a net-new ADR, a change to an existing ADR and a breaking change are never auto-skipped.
    check: tests
  - id: O5
    text: A fast-path intent skips business review and never takes a WIP slot.
    check: tests
---

# Open, decide and auto-skip gates at each phase boundary

## Request

Port the transitions of `ui/src/store.ts` into `internal/lifecycle`: when a phase's run report lands, open the
boundary's gate on the exact bytes to decide, write `hil/NNN-gate.md` through the outbox, and advance once a person
decides or a policy rule skips it. After `changes-requested`, send the intent back and open a new gate on the revised
subject.

Once this lands, every phase boundary has a recorded decision bound to what the approver saw, and policy can wave
through what does not need a person without ever waving through what does.

## Context

- The gate record defines the six gates, their subjects and the definition seam: an approved or auto-skipped
  `intent-accepted` makes lint require the definition fields of `intent.md`.
- The decisions that always need a person come from policy.md's description in the intents template.

## Out of scope

- results-accepted and outcome-confirmed need delivery: M7.

## References

- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
- The placeholder policy.md of the intents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/intents/files/policy.md
- The gate schema: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/schemas/records/gate.schema.json
