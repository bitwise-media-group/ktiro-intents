---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0055"
slug: merge-sets
title: Merge an intent's pull requests as one merge set through an enforced merge lane
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0054", "0053"]
milestone: M5
tags: [lifecycle, merge]
classification:
  kind: feature
  reason: ktiro starts merging; merging the wrong head would ship unreviewed code, so head binding is part of the rubric.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: The ready-for-review gate binds each pull request's head commit, and a push after approval invalidates it.
    check: tests
  - id: O2
    text: ktiro merges a set in the plan's mergeOrder only when every head matches the approved one and its required checks pass.
    check: tests
  - id: O3
    text: No more intents merge at once than policy.md's merge lane allows, even with several controller replicas.
    check: tests
  - id: O4
    text: If one merge in a set fails, the remaining merges stop, the intent is blocked with the reason, and nothing merges out of order.
    check: tests
---

# Merge an intent's pull requests as one merge set through an enforced merge lane

## Request

An intent can span repositories, and its pull requests merge together or not at all. Make ktiro merge an intent's merge
set once its technical review passes, in the plan's `mergeOrder`, through a merge lane whose limit comes from
`policy.md` and is enforced, not advisory.

Once this lands, ktiro merges its own work, and only the exact heads a person or policy approved.

## Context

- The prototype drains merges one lane at a time (`drainMerges` in `ui/src/store.ts`).
- Until M7 there is no dark deployment, so business review follows the merge only in M7; in stage B the merge follows
  the technically-sound gate.

## Out of scope

- Deploying merged work dark: M7.

## References

- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- The plan record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/plan.md
- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
- patchy's push path: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/ghpush/ghpush.go
