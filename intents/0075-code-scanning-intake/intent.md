---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0075"
slug: code-scanning-intake
title: Raise security intents from GitHub code scanning alerts
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0057"]
milestone: M8
tags: [security, findings]
classification:
  kind: feature
  reason: New intake that turns existing alerts into security intents; it changes no code itself.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: An open code scanning alert on a tenant repository raises one security intent whose origin.finding names its source, id and rule, and a repeated delivery raises nothing new.
    check: tests
  - id: O2
    text: Alert counts and states live in PostgreSQL and update the intent's projection, and are never written into intent.md.
    check: tests
  - id: O3
    text: When an intent's merged change fixes the alert, the alert's closure is recorded against the intent's finding outcome.
    check: tests
---

# Raise security intents from GitHub code scanning alerts

## Request

In ktiro a security fix is an intent like any other (ADR 0001). Port patchy's code scanning intake (`internal/ghas` and
the alert calls of `internal/ghclient`) so that each open alert on a tenant's repositories raises one security intent.

## Context

- The intent schema's `origin.finding` already takes `github-code-scanning`, an id, a rule and an advisory.

## Out of scope

- SCC and Wiz: the next intent.

## References

- patchy's code scanning intake: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/ghas/ghas.go
- patchy's alert calls: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/ghclient/alerts.go
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
- The intent record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/intent.md
