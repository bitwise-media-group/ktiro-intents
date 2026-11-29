---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0081"
slug: migrate-patchy-findings
title: Migrate patchy's open findings into ktiro security intents
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/patchy
dependsOn: ["0075", "0076", "0077"]
milestone: M8
tags: [patchy, migration, security]
classification:
  kind: feature
  reason: Moves open work between systems; it is idempotent and dry-runnable so no finding is lost or doubled.
sizing: { turns: 130, contextFit: 0.5 }
outcome:
  - id: O1
    text: A migration run turns every open patchy Finding into one security intent with origin.finding, and running it again creates nothing new.
    check: tests
  - id: O2
    text: Each migrated intent references patchy's archived run evidence for its finding by a pinned location, and carries no personal data.
    check: tests
  - id: O3
    text: A dry run reports the intents it would create and writes nothing.
    check: tests
  - id: O4
    text: A person reviews the dry run on bitwise-media-group's patchy install and accepts the migration.
    check: human
---

# Migrate patchy's open findings into ktiro security intents

## Request

Before patchy is deprecated its open findings must move. Define the migration format and a migration command that turns
each open patchy Finding into a ktiro security intent, linked to the evidence patchy archived for it.

## Context

- ADR 0001's deprecation path writes the migration format and the retirement steps as M8 intents.

## Out of scope

- Closed findings: their history stays in patchy's archive.

## References

- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
- patchy's run archive: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/runarchive/doc.go
- The intent record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/intent.md
