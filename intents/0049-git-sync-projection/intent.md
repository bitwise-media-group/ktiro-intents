---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0049"
slug: git-sync-projection
title: Project each tenant's ktiro-intents repository into PostgreSQL
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0036", "0037", "0041"]
milestone: M5
tags: [lifecycle, git-sync]
classification:
  kind: feature
  reason: New projection of git into PostgreSQL; git stays authoritative, so a projection bug cannot lose a record.
sizing: { turns: 170, contextFit: 0.6 }
outcome:
  - id: O1
    text: After a push to a tenant's ktiro-intents, the projection reflects the new commit, with each intent's phase and gate state derived from hil/ and runs/ alone.
    check: tests
  - id: O2
    text: Dropping the projection and syncing again from the same commit gives identical rows.
    check: tests
  - id: O3
    text: A commit that edits an answered interruption or a decided gate is not projected, the last good commit stays authoritative, and the violation is reported.
    check: tests
  - id: O4
    text: An answer or a gate decision committed to hil/ reaches the HIL inbox and resumes the paused Session exactly once.
    check: tests
---

# Project each tenant's ktiro-intents repository into PostgreSQL

## Request

Git is the source of truth for records, and PostgreSQL keeps a projection of it (ADR 0003). Make ktiro-controller sync
each tenant's `spec.repositories.intents` through its GitHub App: parse every record with `internal/records`, fill
`intents_projection` and the hil/ and runs/ state behind it, and derive each intent's phase and gate state.

Answers and gate decisions that people commit to `hil/` are picked up here and reach the waiting agent. Once this lands,
ktiro sees the tenant's records within moments of a push, and git wins every disagreement.

## Context

- Lint cannot see history, so the interruption and gate records say git sync enforces their immutability once answered
  or decided.
- The projection must be rebuildable from git at any commit; `intents_projection.repo_commit` already records which.
- Push webhooks keep latency low; a periodic poll covers missed deliveries.

## Out of scope

- Projecting pull requests and checks from the forge: the push and merge-set intents.

## References

- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- The Tenant type: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/api/v1alpha1/tenant_types.go
