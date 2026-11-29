---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0084"
slug: managed-db-rds
title: Connect to RDS or Aurora with aws-iam auth and provision it from modules/aws
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0079"]
milestone: later
tags: [database, managed, aws]
classification:
  kind: feature
  reason: Adds a deployment option behind the existing connection contract; no API changes.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: store.Open with auth aws-iam mints an RDS IAM token in pgx's BeforeConnect for each new connection, and refuses a superuser or BYPASSRLS role as password auth does.
    check: tests
  - id: O2
    text: terraform test proves modules/aws with database.provider rds creates an RDS or Aurora PostgreSQL instance with the ktiro, kagent and substrate databases and IAM roles, and publishes the same KTIRO_DATABASE_* keys.
    check: tests
  - id: O3
    text: ktiro's migrations and row-level security tests pass against RDS PostgreSQL with no extension or privilege it disallows.
    check: tests
---

# Connect to RDS or Aurora with aws-iam auth and provision it from modules/aws

## Request

Implement the `aws-iam` connector and add RDS or Aurora to `modules/aws`, filling the same seed variables, so an AWS
install can use a managed database.

## Context

- The plan puts managed databases later, possibly after this roadmap.

## References

- ADR 0004, PostgreSQL for runtime state: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
- internal/store and its connection contract: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/store/doc.go
- The connector stubs: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/store/connector.go
