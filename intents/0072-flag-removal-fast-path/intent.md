---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0072"
slug: flag-removal-fast-path
title: Raise a fast-path intent to remove each fully rolled-out flag
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0071"]
milestone: M7
tags: [delivery, fast-path]
classification:
  kind: feature
  reason: Automates removing dead flags; the change it raises has no functional effect.
sizing: { turns: 90, contextFit: 0.4 }
outcome:
  - id: O1
    text: When a flag reaches 100% and its burn-in passes, ktiro raises a fast-path intent whose fastPath.parent is the original intent, to remove the flag from the code.
    check: tests
  - id: O2
    text: The fast-path intent skips business review and takes no WIP slot, and the parent is done only once the flag is gone from the code and from flagd.
    check: tests
  - id: O3
    text: The review verdict on a flag-removal intent confirms it changes no behaviour beyond the flag's 100% state.
    check: grader
---

# Raise a fast-path intent to remove each fully rolled-out flag

## Request

Done means the flag is at 100% and gone from the code. Raise the removal as a fast-path intent, which skips business
review, so finished work never leaves flags behind.

## Context

- The prototype does this in `raiseFlagRemoval` and `runFastPath`.

## References

- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
- The intent record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/intent.md
- The prototype's record types: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
