---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0037"
slug: tenant-reconciler
title: Reconcile each Tenant into a namespace where its agents can run
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0035"]
milestone: M4
tags: [tenancy, controller, agent-runtime]
classification:
  kind: feature
  reason: New controller for a resource that nothing reconciles yet; tenant isolation is the point, but no tenant data exists to expose today.
sizing: { turns: 170, contextFit: 0.6 }
outcome:
  - id: O1
    text: Under envtest, applying a Tenant creates its namespace, its Substrate WorkerPool and its agentgateway audience entries, and sets NamespaceReady and Ready with the observed generation.
    check: tests
  - id: O2
    text: Each tenant's audiences are accepted only on that tenant's routes, so a test token with one tenant's audience is refused on another tenant's ktiro-llm, ktiro-tools and ktiro-workspace routes.
    check: tests
  - id: O3
    text: On start-up the controller runs ktiro's migrations under the advisory lock as the migrator role, and on a Tenant's first reconcile registers its slug in the tenants table.
    check: tests
  - id: O4
    text: "`patchy build --all --dry-run` builds the ktiro-controller image beside the prototype image, and ktiro-app-manifests' manifests deploy it with the KTIRO_DATABASE_* contract."
    check: tests
---

# Reconcile each Tenant into a namespace where its agents can run

## Request

Agents run in each tenant's own namespace (ADR 0005), and the `Tenant` CRD exists, but nothing reconciles it. Start
`cmd/ktiro-controller` with a controller-runtime manager and a Tenant reconciler that gives a tenant everything its
agents need before they can run: its namespace, its Substrate WorkerPool, and its `spec.gateway.audience` entries on
ktiro's agentgateway, with the Ready, NamespaceReady and Stalled conditions the type already declares.

The controller also owns the database from here: it runs ktiro's embedded migrations at start-up and registers each
tenant in the `tenants` table, so later controllers can work under `WithTenant`.

Once this lands, adding a Tenant resource through GitOps is enough to give a new tenant an isolated place to run agents.

## Context

- ADR 0002 lists `cmd/ktiro-controller` under M5. It starts in M4 because the tenant namespace is a precondition of
  running agents at all; M5 adds git sync, the lifecycle and the outbox to the same binary.
- The controller follows the server's deployment shape: an image built by `patchy build`, a ResourceSet in
  ktiro-app-manifests' manifests (ADR 0010), and the database contract from `store.ConfigFromEnv`.
- The agents template expects the WorkerPool named by its `runtime.workerPool` input (`ktiro-default` for
  bitwise-media-group) in the tenant's namespace.

## Out of scope

- Deleting a tenant, and what happens to its namespace, keys and rows: it needs its own decision.
- Reconciling the tenant's ktiro-agents repository: the next intent.
- Onboarding a tenant from the UI: M6.

## References

- The Tenant type: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/api/v1alpha1/tenant_types.go
- ADR 0002, a Go backend in patchy's style: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0002-go-backend-in-patchys-style.md
- ADR 0005, multi-tenancy from day one: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0005-multi-tenancy-from-day-one.md
- internal/store and its connection contract: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/store/doc.go
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
- The ktiro server's ResourceSet: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/manifests/common/resourceset.yaml
- The bitwise-media-group inputs of the agents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/examples/bitwise-media-group.yaml
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
