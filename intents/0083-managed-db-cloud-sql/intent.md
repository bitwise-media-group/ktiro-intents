---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0083"
slug: managed-db-cloud-sql
title: Connect to Cloud SQL with gcp-iam auth and provision it from modules/google
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0091"]
milestone: later
tags: [database, managed, gcp]
classification:
  kind: feature
  reason: Adds a deployment option behind the existing connection contract; no API changes.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: store.Open with auth gcp-iam connects through the cloudsqlconn dialer with Workload Identity and no password, and refuses a superuser or BYPASSRLS role as password auth does.
    check: tests
  - id: O2
    text: terraform test proves ktiro-app-manifests' modules/google with database.provider cloudsql creates an instance with the ktiro, kagent and substrate databases and IAM roles, and publishes the same KTIRO_DATABASE_* keys.
    check: tests
  - id: O3
    text: ktiro's migrations and row-level security tests pass against Cloud SQL's PostgreSQL with no extension or privilege it disallows.
    check: tests
---

# Connect to Cloud SQL with gcp-iam auth and provision it from modules/google

## Request

ktiro's database is pluggable by design (ADR 0004). Implement the `gcp-iam` connector that is a stub today and add Cloud
SQL to ktiro-app-manifests' `modules/google`, filling the same seed variables, so a GCP install can use a managed
database.

## Context

- The plan puts managed databases later, possibly after this roadmap. kagent and Substrate read the same kind of
  reference.
- ADR 0010 moves `modules/google` to ktiro-app-manifests; the connector stays in ktiro's `internal/store`.

## Out of scope

- AWS: its own intent.

## References

- ADR 0004, PostgreSQL for runtime state: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
- internal/store and its connection contract: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/store/doc.go
- The connector stubs: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/store/connector.go
- The database secrets and backup bucket in modules/google: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/modules/google/database.tf
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
