---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0088"
slug: onboarding-value-metric
title: Define a greenfield tenant's value metric and its measurement in onboarding
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0067"]
milestone: M6
tags: [onboarding, value, policy]
classification:
  kind: feature
  reason: Adds an onboarding step and a generated first intent; no existing behaviour changes.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: Onboarding holds a conversation with the tenant's people about what value means for their product and records the agreed value metric (name, unit, definition, source) in policy.md, saying plainly what is measured and what is estimated.
    check: tests
  - id: O2
    text: When the metric cannot yet be measured from an existing source, onboarding raises the tenant's first intent, to build that measurement, before any other intent is pulled.
    check: tests
  - id: O3
    text: Until the measurement exists, intents are prioritised on the definer's estimate and runs record valueObserved only once a measured source is wired.
    check: tests
  - id: O4
    text: A person onboarding a greenfield product ends with a metric they agreed to and a first intent that makes it measurable.
    check: human
---

# Define a greenfield tenant's value metric and its measurement in onboarding

## Request

Every intent's value is in the tenant's one value metric, but a greenfield product rarely has a measured source for it.
Make defining the metric part of onboarding: a conversation that settles what value means, writes it into `policy.md`
honestly (what is measured, what is estimated), and, when nothing measures it yet, raises the tenant's first intent to
build that measurement, so ktiro's prioritisation becomes measured rather than estimated over time.

## Context

- ktiro's own metric (engineering hours saved) is half estimate, half measurement, which is the honest starting point
  this intent generalises.
- The policy record and its value metric: `docs/records/policy.md` in ktiro.
- The prototype's Setup screen shows the value metric as an onboarding step.

## Out of scope

- Product-level secondary metrics: 0089.

## References

- The prototype's Setup screen: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Setup.tsx
