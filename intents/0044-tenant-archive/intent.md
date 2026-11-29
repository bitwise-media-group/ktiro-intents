---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0044"
slug: tenant-archive
title: Give each tenant a create-only archive with a locked retention period
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0091"]
milestone: M4
tags: [archive, compliance, tenancy]
classification:
  kind: feature
  reason: New per-tenant storage for retained conversations; nothing is retained today, so no data is at risk.
sizing: { turns: 110, contextFit: 0.45 }
outcome:
  - id: O1
    text: The ported archive writes each object only if it does not exist, succeeds on a retry with the same sha256, and fails with a conflict on a different body, against both GCS and S3 fakes.
    check: tests
  - id: O2
    text: The Tenant CRD takes an archive setting, a retention period or none, defaulting to none, and envtest proves its validation rules.
    check: tests
  - id: O3
    text: terraform test in ktiro-app-manifests' modules/google proves that each retained tenant gets its own bucket with a locked retention policy of its period, where ktiro's identity can create objects but cannot delete or overwrite them.
    check: tests
---

# Give each tenant a create-only archive with a locked retention period

## Request

Some tenants must keep their HIL conversations and agent transcripts unaltered for years; others would rather keep
nothing (ADR 0008). Port patchy's `internal/archive`, the create-only object store over GCS and S3, and add a per-tenant
`archive` setting on the `Tenant` CRD: a retention period, or none, which is the default.

Locked retention is a property of a bucket, so a retained tenant needs its own bucket. Add it to ktiro-app-manifests'
`modules/google` with a locked retention policy and a create-only grant for ktiro. Once this lands, a tenant can choose
retention and get storage that no one, including ktiro and its operators, can alter before the period ends.

## Context

- patchy's archive conditions every write on the object not existing (S3 If-None-Match, GCS DoesNotExist) and converges
  on retries by comparing sha256.
- A locked retention policy cannot be shortened or removed, and a bucket cannot be deleted while it holds objects in
  retention. The module must make locking a deliberate input, and a person applies it; ADR 0008 recommends 7 years for
  tenants that need retention.
- ADR 0010 moves ktiro's terraform to ktiro-app-manifests; the archive code and the Tenant field stay in ktiro.

## Out of scope

- Writing conversations or transcripts into the archive: the seal intent.
- S3 Object Lock buckets in ktiro-app-manifests' modules/aws: M8.

## References

- patchy's internal/archive: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/archive/doc.go
- patchy's run archive: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/runarchive/doc.go
- ADR 0008, HIL conversations in a compliance-hold archive: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0008-hil-conversations-in-a-compliance-hold-archive.md
- The Tenant type: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/api/v1alpha1/tenant_types.go
- The tenant KMS keys in modules/google: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/modules/google/kms.tf
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
