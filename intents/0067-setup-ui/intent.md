---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0067"
slug: setup-ui
title: Onboard a tenant from the Setup screen
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0066", "0064"]
milestone: M6
tags: [onboarding, ui]
classification:
  kind: feature
  reason: Wires the existing Setup view to the provisioning API.
sizing: { turns: 130, contextFit: 0.5 }
outcome:
  - id: O1
    text: Each of the six Setup steps (product, forge, repositories, cluster, policy and people) calls the provisioning API and shows its real progress over server-sent events.
    check: tests
  - id: O2
    text: The value metric from the product step and the limits from the policy step are written into the new tenant's policy.md, which ktiro lint accepts.
    check: tests
  - id: O3
    text: A person onboards a scratch tenant from the Setup screen alone, and its agents become Ready in its own namespace.
    check: human
---

# Onboard a tenant from the Setup screen

## Request

Wire the Setup view's six steps to tenant provisioning, so a person onboards a product from the UI and sees each step's
real state.

## Context

- The prototype's Setup view already shows the sequence and the inputs each step needs.

## Out of scope

- The GitLab and Forgejo options the prototype shows: not planned.

## References

- The prototype's onboarding sequence: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Setup.tsx
- The placeholder policy.md of the intents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/intents/files/policy.md
