---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0076"
slug: scc-wiz-intake
title: Raise security intents from Google SCC and Wiz findings
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0075"]
milestone: M8
tags: [security, findings]
classification:
  kind: feature
  reason: New intake from two more scanners; their credentials stay with the controller.
sizing: { turns: 160, contextFit: 0.55 }
outcome:
  - id: O1
    text: SCC and Wiz findings that map to a tenant repository raise one security intent each, with origin.finding source google-scc or wiz, deduplicated across deliveries.
    check: tests
  - id: O2
    text: A finding that maps to no tenant repository is recorded and reported, not dropped and not raised against a guessed repository.
    check: tests
  - id: O3
    text: SCC and Wiz credentials are held by ktiro's controller only and are unreachable from any agent.
    check: tests
---

# Raise security intents from Google SCC and Wiz findings

## Request

Port patchy's SCC and Wiz integrations, with the asset-to-repository resolution they rely on, so their findings become
security intents too.

## Context

- patchy's `internal/scc`, `internal/wiz`, `internal/wizapi` and `internal/gcpasset` are the prior art.

## References

- patchy's SCC intake: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/scc/scc.go
- patchy's Wiz intake: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/wiz/wiz.go
- patchy's Wiz resolver: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/wiz/resolver.go
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
