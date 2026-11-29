---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0071"
slug: ramp-and-burn-in
title: Ramp accepted work against a control group and confirm its outcome
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-intents
dependsOn: ["0070"]
milestone: M7
tags: [delivery, value]
classification:
  kind: feature
  reason: New rollout control that measures each step against a control group and pauses on regression.
sizing: { turns: 170, contextFit: 0.6 }
outcome:
  - id: O1
    text: After results-accepted, the flag ramps through policy.md's steps, each held until its checks pass against the control group, and a regression pauses the ramp.
    check: tests
  - id: O2
    text: At 100% the burn-in runs for its policy period before runs/operate.md is written with the ramp, the burn-in and the value observed.
    check: tests
  - id: O3
    text: The observed value is read from the source policy.md declares for the tenant's value metric, in its unit.
    check: tests
  - id: O4
    text: "A person agrees bitwise-media-group's value metric in policy.md: one, measurable, never subjective."
    check: human
---

# Ramp accepted work against a control group and confirm its outcome

## Request

Acceptance starts the ramp. Raise the intent's flag in steps against a control group, hold the burn-in at 100%, record
the ramp, the burn-in and the observed value in `runs/operate.md`, and open the `outcome-confirmed` gate.

This is also where the tenant's value metric becomes real: defined in `policy.md` with a source ktiro reads, so the
value an intent claimed can be compared with what it delivered.

## Context

- `value` is deliberately absent from intents until the metric exists; once it does, the definer estimates in its unit.

## Out of scope

- Removing the flag: the next intent.

## References

- The prototype's record types: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
- The placeholder policy.md of the intents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/intents/files/policy.md
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
