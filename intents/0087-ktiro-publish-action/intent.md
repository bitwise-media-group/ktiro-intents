---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0087"
slug: ktiro-publish-action
title: Replace the patchy-publish action with ktiro-publish across the organisation
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/github-workflows
  - bitwise-media-group/ktiro
dependsOn: ["0086"]
milestone: M8
tags: [supply-chain, ci, patchy-port]
classification:
  kind: feature
  reason: Changes how every repository in the organisation publishes signed artifacts; a supply-chain change that needs security review.
sizing: { turns: 160, contextFit: 0.55 }
outcome:
  - id: O1
    text: github-workflows ships a ktiro-publish action with patchy-publish's inputs (edge and promote modes, registries, Workload Identity, signing key) plus a working directory and a per-package version, so one repository can publish several packages.
    check: tests
  - id: O2
    text: ktiro's own image and manifests publish through ktiro-publish, and the clusters that follow its edge channel keep receiving every push to main.
    check: human
  - id: O3
    text: Every repository that used patchy-publish publishes through ktiro-publish, and no workflow in the organisation references patchy-publish.
    check: tests
  - id: O4
    text: The reusable release workflow exposes release-please's per-path outputs, so a multi-package repository needs no version-planning script.
    check: tests
---

# Replace the patchy-publish action with ktiro-publish across the organisation

## Request

Once `ktiro build` exists, give the organisation's repositories a `ktiro-publish` action to publish with, and move them
all onto it, so patchy's deprecation leaves no repository unable to release.

Scope:

- The action in github-workflows, modelled on patchy-publish, adding what M2 found missing: a working directory, a
  per-package version, and promotion that tolerates a release commit changing the package's own tree.
- The reusable release workflow exposing release-please's per-path outputs.
- Moving each repository that calls patchy-publish onto ktiro-publish, ktiro first.

## Context

- M2 published ktiro's templates with `ktiro template publish` because patchy-publish cannot publish one version per
  package without workarounds (ADR 0007).

## Out of scope

- `ktiro build` itself: 0086.

## References

- patchy-publish: https://github.com/bitwise-media-group/github-workflows/blob/4c60ebc9f3048ce94965247cd9e6923fe266fba7/.github/actions/patchy-publish/action.yaml
- The reusable release workflow: https://github.com/bitwise-media-group/github-workflows/blob/4c60ebc9f3048ce94965247cd9e6923fe266fba7/.github/workflows/release.yaml
- ADR 0007: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0007-templates-as-signed-oci-artifacts.md
