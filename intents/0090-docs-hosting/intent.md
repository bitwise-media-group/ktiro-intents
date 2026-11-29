---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0090"
slug: docs-hosting
title: Host product docs in ktiro and review docs changes with highlights
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/technical-docs-app-manifests
dependsOn: ["0064", "0068"]
milestone: M7
tags: [docs, review, evidence]
classification:
  kind: feature
  reason: Serves documentation sites from ktiro and adds a review view; sign-in and site isolation need security review.
sizing: { turns: 200, contextFit: 0.65 }
outcome:
  - id: O1
    text: ktiro serves each product's documentation site behind its own sign-in, built on tldr's deploy model, or links to a site hosted elsewhere (for example GitHub Pages) when the tenant prefers.
    check: tests
  - id: O2
    text: A merge set's docs changes publish as a non-live deploy, and an evidence docs-preview item points at it.
    check: tests
  - id: O3
    text: In technical and business review, a reviewer sees the changed pages with the changes highlighted against the live site.
    check: human
  - id: O4
    text: Promoting a reviewed docs deploy to live is atomic and old deploys are pruned, as tldr does today.
    check: tests
---

# Host product docs in ktiro and review docs changes with highlights

## Request

Documentation changes ship with the code, so reviewers should see them the way readers will. Host each product's docs
in ktiro (or link a site hosted elsewhere), publish a merge set's docs changes as a preview deploy, and show reviewers
the changed pages with the changes highlighted, in technical and business review.

## Context

- tldr (technical-docs-app-manifests) already serves every project's site from a bucket behind a sign-in, keeps each
  upload as an immutable deploy under `sites/<site>/deploys/<deploy-id>/`, and switches the live one through
  `site.json`: preview deploys are a deploy that is not yet live.
- The evidence record's `docs-preview` kind already points at such a deploy (`docs/records/evidence.md` in ktiro).
- Whether ktiro embeds tldr's serving or runs tldr beside it is a decision for this intent's plan.

## Out of scope

- Writing the docs: the knowledge agent (0074).

## References

- tldr: https://github.com/bitwise-media-group/technical-docs-app-manifests/blob/5abe72712d12d0c45bb031bb0e23b83de7b82099/README.md
- The prototype's evidence model: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
