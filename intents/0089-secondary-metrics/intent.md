---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0089"
slug: secondary-metrics
title: Guard rollouts with product-level secondary metrics
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0071"]
milestone: M7
tags: [metrics, rollout, policy]
classification:
  kind: feature
  reason: Adds rollout guardrails per product; a ramp that breaches one pauses rather than ships.
sizing: { turns: 170, contextFit: 0.6 }
outcome:
  - id: O1
    text: policy.md accepts an optional products map whose entries declare secondary metrics (name, unit, better direction, source), without changing any existing field.
    check: tests
  - id: O2
    text: Secondary metrics never affect pull order; the prioritisation tests pass unchanged with secondary metrics declared.
    check: tests
  - id: O3
    text: A flag ramps to its next step only when every secondary metric of the product improves, or slips by no more than a statistically significant margin against the control group, and the operate run records each comparison.
    check: tests
  - id: O4
    text: A ramp that breaches a secondary metric pauses and raises an interruption naming the metric and the evidence.
    check: tests
---

# Guard rollouts with product-level secondary metrics

## Request

The value metric decides what to build; it should not be the only thing a rollout watches. Let each product declare
secondary metrics that never affect prioritisation but guard every flag ramp: each must improve, or slip by no more than
a statistically significant margin against the control group, before exposure grows.

## Context

- `policy.md` reserves an optional `products` map beside `valueMetric` for exactly this, so adding it is not a breaking
  change (`docs/records/policy.md` in ktiro).
- The operate run already records canary-against-control metrics (`docs/records/run.md` in ktiro).
- Stars and feature upvotes are natural secondary metrics for an open-source product such as ktiro once it has a
  following.

## Out of scope

- Defining the primary value metric: 0088.

## References

- The prototype's canary model: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
