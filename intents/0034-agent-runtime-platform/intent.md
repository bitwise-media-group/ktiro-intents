---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0034"
slug: agent-runtime-platform
title: Install kagent, Substrate and agentgateway as platform components
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/flux-manifests
  - bitwise-media-group/ktiro
milestone: M4
tags: [agent-runtime, platform]
classification:
  kind: feature
  reason: New platform capability; it installs no provider credential and holds no tenant data on its own.
sizing: { turns: 120, contextFit: 0.45 }
outcome:
  - id: O1
    text: flux-manifests' validation renders the kagent, Substrate and agentgateway components and dry-run applies them against their CRDs, pinned to kagent v1.0.1, Substrate v1.0.1, agentgateway v1.7.0 and Gateway API v1.7.0.
    check: tests
  - id: O2
    text: kagent and Substrate each read one database reference (host, port, name, sslmode, root CA and a password Secret) that points at their own database in ktiro's CloudNativePG cluster, and their values name no CloudNativePG type.
    check: tests
  - id: O3
    text: kagent installs with no default ModelConfig and no provider key Secret, and with a session idle TTL of at least 48 hours.
    check: tests
  - id: O4
    text: On the GKE dev cluster, after Flux reconciles, the kagent controller, Substrate with its gVisor worker pool and the agentgateway controller are Ready, and kagent and Substrate have migrated their own databases.
    check: human
---

# Install kagent, Substrate and agentgateway as platform components

## Request

Everything else in M4 runs on kagent, Agent Substrate and agentgateway. Make them platform components that a cluster
elects, the way the CloudNativePG operator already is: Gateway API CRDs where the cluster does not provide them,
agentgateway with its CRD chart, controller and the default `agentgateway` GatewayClass, Substrate with a gVisor worker
pool, and kagent installed with `providers=null`, so it creates no ModelConfig and no key Secret.

kagent and Substrate need PostgreSQL. They use the `kagent` and `substrate` databases and roles that ktiro's
`database-cnpg` component already creates, through the same kind of connection reference ktiro reads, so a later managed
database fills the same values.

Once this lands, a cluster that elects the components can host ktiro's agent gateway and its tenants' agents.

## Context

- Use exactly the versions in patchy's `versions.env` and bump them together: agentgateway ships breaking changes every
  release and kagent's Agent API is `v1alpha3`. Kubernetes 1.37 is the floor, because Substrate needs
  PodCertificateRequest and ClusterTrustBundle at GA.
- On GKE the Gateway API CRDs are managed by GKE (flux-manifests' `gateway` component ships none for Google). Check that
  agentgateway v1.7.0 works with the version GKE installs before adding CRDs of our own.
- Criterion 6 of the decision record needs a 24-hour suspend, so kagent's `config.sessions.idleTtl` must be `0s` or at
  least `48h`. Criterion 10 checks the cluster's mutating webhooks (kagent#3196), which include Kyverno's on the
  platform clusters.
- The CloudNativePG operator component is in flight on flux-manifests' `feat/cloudnative-pg` branch and is not yet on
  main.

## Out of scope

- ktiro's own Gateways, backends, policies and cost catalog: the next intent.
- EKS overlays, Bedrock and S3 snapshots: M8.
- Managed databases for kagent and Substrate: later.

## References

- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- patchy's kagent proof-of-concept runbook: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/README.md
- The pinned runtime versions: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/versions.env
- The kagent manifests of the PoC: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/manifests/base/kagent/runtime.yaml
- The database-cnpg component: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/manifests/components/database-cnpg/README.md
- flux-manifests' Gateway component: https://github.com/bitwise-media-group/flux-manifests/blob/492f01967d8df37652d05d976fca74539faab5e7/components/gateway/google/kustomization.yaml
- ADR 0004, PostgreSQL for runtime state: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
