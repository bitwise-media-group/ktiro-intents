---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0069"
slug: rollout-flags
title: Ship every functional change dark behind an OpenFeature flag served by flagd
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0055"]
milestone: M7
tags: [delivery, flags]
classification:
  kind: feature
  reason: New delivery control; changes ship off for customers, so exposure only falls.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: A plan for a functional change without a rollout flag is refused at the plan gate, and a fast-path intent needs none.
    check: tests
  - id: O2
    text: When an intent's merge set lands, its flag exists in the tenant's flagd, off for customers and on only for its business reviewers.
    check: tests
  - id: O3
    text: The engineering and review skills tell agents to guard new behaviour with the intent's flag through OpenFeature, and the review verdict names any functional change left unguarded.
    check: grader
---

# Ship every functional change dark behind an OpenFeature flag served by flagd

## Request

Every functional change should reach production switched off. Run flagd for each tenant, create each intent's flag from
its plan's `rollout.flag` when its merge set lands, and enforce the plan field from M7, as the plan record says. Teach
the engineering and review agents to guard new behaviour with that flag through OpenFeature.

## Context

- A ramp changes flag state often; where that state lives follows the data placement rule (ADR 0004).
- flagd serves only ktiro's tenants, so by ADR 0010 it ships with ktiro in ktiro-app-manifests, not as a platform
  component.

## Out of scope

- Ramping the flag: the ramp intent.

## References

- The plan record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/plan.md
- The prototype's record types: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
- ADR 0004, PostgreSQL for runtime state: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
- The go-service skill: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/skills/go-service/SKILL.md
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
