---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0082"
slug: deprecate-patchy
title: Deprecate patchy once its findings run in ktiro
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/patchy
  - bitwise-media-group/patchy-app-manifests
  - bitwise-media-group/ktiro
dependsOn: ["0081", "0080", "0086", "0087"]
milestone: M8
tags: [patchy, deprecation]
classification:
  kind: feature
  reason: Retires a system whose work has moved; nothing is deleted until its findings are migrated.
sizing: { turns: 100, contextFit: 0.45 }
outcome:
  - id: O1
    text: patchy's findings intake is off for every tenant ktiro has taken over, and no open finding is left unmigrated.
    check: human
  - id: O2
    text: patchy's README and docs say it is deprecated and point at ktiro.
    check: grader
  - id: O3
    text: A person decides what happens to patchy's supply-chain tooling that ktiro's own release uses (patchy build and patchy-publish), recorded as an ADR in ktiro.
    check: human
  - id: O4
    text: patchy's deployment is removed from the clusters' manifests, with no remaining component depending on it.
    check: tests
---

# Deprecate patchy once its findings run in ktiro

## Request

With findings, investigation and remediation in ktiro and both clouds through the gate, deprecate patchy: switch off its
intake, remove its deployment, and say so in its docs.

## Context

- ADR 0001 does not decide the fate of patchy's supply-chain tooling, which ktiro's release depends on; it needs a
  person and a new ADR before patchy can be archived.

## Out of scope

- Archiving the patchy repository itself: after the supply-chain decision.

## References

- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
