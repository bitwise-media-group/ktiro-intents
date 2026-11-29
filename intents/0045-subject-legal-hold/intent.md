---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0045"
slug: subject-legal-hold
title: Block crypto-shredding while a subject is under legal hold
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
milestone: M4
tags: [compliance, crypto]
classification:
  kind: feature
  reason: Adds a compliance control on erasure; no hold exists today, so no data is shredded against one.
sizing: { turns: 50, contextFit: 0.25 }
outcome:
  - id: O1
    text: Shredding a subject whose legal_hold_until is in the future fails with a distinct error and leaves its DEK and profile intact.
    check: tests
  - id: O2
    text: After the hold passes or is cleared, shredding succeeds as before.
    check: tests
  - id: O3
    text: The migration runs as ktiro_migrator with no superuser, and ktiro_app can set or clear a hold only within its own tenant under row-level security.
    check: tests
---

# Block crypto-shredding while a subject is under legal hold

## Request

Erasing a person is deleting their DEK, which makes their archived messages unreadable. Sometimes a record must stay
readable, for example during a legal matter. Add `subjects.legal_hold_until`, and make shredding refuse while it is in
the future, so a hold always wins over an erasure request until it ends.

## Context

- ADR 0008 lists this as a follow-up. Shredding is `Keyring.Shred` in `internal/crypto`, and the subjects table is in
  the first migration; crypto does not import store, so the check belongs where the two meet.

## Out of scope

- Who may set a hold, and any UI for it: M6.

## References

- ADR 0008, HIL conversations in a compliance-hold archive: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0008-hil-conversations-in-a-compliance-hold-archive.md
- ADR 0006, application-level envelope encryption: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0006-application-level-envelope-encryption.md
- internal/crypto: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/crypto/doc.go
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
