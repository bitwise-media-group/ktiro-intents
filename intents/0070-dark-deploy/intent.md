---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0070"
slug: dark-deploy
title: Deploy merged work dark and record each deployment with Flagger's canary result
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/flux-manifests
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0069", "0068"]
milestone: M7
tags: [delivery, canary]
classification:
  kind: feature
  reason: Adds deployment safety checks before business review; a failed canary rolls back instead of shipping.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: ktiro follows the Flagger Canary of each repository in a merged set and records its result and analysis in the deployment record (deployments/NNN-<environment>.yaml), with strategy dark.
    check: tests
  - id: O2
    text: A failed canary returns the intent to engineering with Flagger's reason, and business review does not open.
    check: tests
  - id: O3
    text: Only a promoted dark deployment hands the intent to the evidence agent; business review opens once evidence.yaml pins that deployment.
    check: tests
  - id: O4
    text: A merged ktiro change reaches the dev cluster through Flagger, flag off, before any reviewer sees it.
    check: human
---

# Deploy merged work dark and record each deployment with Flagger's canary result

## Request

After a merge set lands, its deployment rolls out through Flagger with the flag off for customers, so deployment safety
is checked before anyone reviews the result. Record each deployment, with Flagger's canary result, as a deployment record,
and hand the intent to the evidence agent only when the canary promotes.

Once this lands, ktiro itself ships this way.

## Context

- The prototype runs Flagger when the merge set lands, before business review, with the flag off for customers
  (`ui/src/types.ts`).
- Flagger stays a platform component in flux-manifests, because any application's repository canaries through it.
  ktiro's own Canary belongs with its deployment in ktiro-app-manifests (ADR 0010).

## Out of scope

- Ramping exposure to customers: the ramp intent.

## References

- The prototype's record types: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
