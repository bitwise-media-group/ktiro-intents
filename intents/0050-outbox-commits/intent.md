---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0050"
slug: outbox-commits
title: Commit outbox entries to git through the tenant's GitHub App
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0036"]
milestone: M5
tags: [outbox, git]
classification:
  kind: feature
  reason: New write path to records; collisions with people's commits are handled visibly, so no edit is silently overwritten.
sizing: { turns: 130, contextFit: 0.5 }
outcome:
  - id: O1
    text: A pending outbox entry becomes exactly one commit on its repository and branch, and the entry records the commit sha and sent time.
    check: tests
  - id: O2
    text: When a person's commit lands first, the worker rebases onto the new head and retries, and a real conflict on the same file fails the entry visibly instead of overwriting the person's change.
    check: tests
  - id: O3
    text: Two workers never send the same entry, and an entry whose claim has gone stale is claimed again.
    check: tests
  - id: O4
    text: Commits are authored by the ktiro App and carry no person's name or email.
    check: tests
---

# Commit outbox entries to git through the tenant's GitHub App

## Request

ktiro never writes to git while handling a request: it queues the change in the outbox and the controller commits it
(ADR 0003). Add the worker that claims outbox entries, commits them through the tenant's GitHub App, and retries or
rebases when people's commits land first.

Once this lands, every record ktiro writes (interruptions, gates, plans, run reports) reaches the tenant's repository,
in order, with a single place that retries.

## Context

- The outbox table already has the claim, retry and stale-claim columns (`state`, `attempts`, `not_before`,
  `claimed_at`).
- ADR 0003 leaves the retry and conflict semantics to M5; record what was chosen in the plan.

## Out of scope

- Pushing agents' code: changesets take the push intent's path, not the outbox.

## References

- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
- patchy's GitHub App client: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/ghclient/app.go
