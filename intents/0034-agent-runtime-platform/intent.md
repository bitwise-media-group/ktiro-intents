---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0034"
slug: agent-runtime-platform
title: Mirror and install kagent, Substrate and agentgateway with ktiro
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0091"]
milestone: M4
tags: [agent-runtime, platform]
classification:
  kind: feature
  reason: New runtime capability; it installs no provider credential and holds no tenant data on its own, but it adds cluster-scoped controllers and an image-policy exemption, so it needs security review.
sizing: { turns: 160, contextFit: 0.55 }
outcome:
  - id: O1
    text: ktiro-app-manifests mirrors the agentgateway, Agent Substrate and kagent charts and every image they launch, signed by its release workflow, and mirror validation passes for each entry; Substrate's bundled RustFS is not mirrored.
    check: tests
  - id: O2
    text: The manifests render the runtime's releases and dry-run apply them against their CRDs and the Gateway API v1.6.2 CRDs that GKE 1.37 installs, with each chart held to one minor (agentgateway 1.7.x, kagent 1.0.x, Substrate 1.0.x).
    check: tests
  - id: O3
    text: kagent and Substrate each read one database reference (host, port, name, sslmode, root CA and a client certificate Secret) that points at their own database in ktiro's CloudNativePG cluster, they log in by client certificate with no password anywhere, their values name no CloudNativePG type, and no copy of the database CA's private key reaches their namespaces.
    check: tests
  - id: O4
    text: kagent installs with no default ModelConfig and no provider key Secret, and with a session idle TTL of at least 48 hours.
    check: tests
  - id: O5
    text: Every image in the runtime's namespaces is verified against ktiro-app-manifests' signing identity, under a PolicyException that exempts those namespaces, and only those, from the platform image policy.
    check: tests
  - id: O6
    text: On the GKE dev cluster, after Flux reconciles, the kagent controller, Substrate with its gVisor worker pool and the agentgateway controller are Ready, kagent and Substrate have migrated their own databases, and a session snapshot round-trips through the GCS bucket that modules/google creates.
    check: human
---

# Mirror and install kagent, Substrate and agentgateway with ktiro

## Request

Everything else in M4 runs on kagent, Agent Substrate and agentgateway. ADR 0010 makes them ktiro's dependencies, not
the platform's: ktiro-app-manifests mirrors their charts and images and installs them with ktiro, at the versions ktiro
is tested against. Install agentgateway with its CRD chart, its controller and the `agentgateway` GatewayClass that the
controller creates. Install Substrate's four charts in its own install order, with a gVisor worker pool and its
snapshots in GCS. Install kagent with `providers: null`, so it creates no ModelConfig and no key Secret.

kagent and Substrate need PostgreSQL. They use the `kagent` and `substrate` databases and roles that ktiro's
`database-cnpg` component already creates, through the same kind of connection reference ktiro reads, so a later managed
database fills the same values.

Once this lands, a cluster that installs ktiro can host its agent gateway and its tenants' agents.

## Context

- The versions are patchy's `versions.env`: kagent v1.0.1, Substrate v1.0.1, agentgateway v1.7.0. Move them together,
  one minor at a time, in a reviewed ktiro-app-manifests release: agentgateway breaks every minor and kagent's Agent API
  is `v1alpha3`. Kubernetes 1.37 is the floor, because Substrate needs PodCertificateRequest and ClusterTrustBundle at
  GA.
- Gateway API: install no CRDs. GKE manages them, and 1.37 ships bundle v1.6.2, inside agentgateway 1.7.x's supported
  range of 1.4 to 1.6. The PoC's `GATEWAY_API_VERSION=v1.7.0` is outside that range, so validation pins v1.6.2 instead.
  When GKE's bundle moves, check it against agentgateway's range before bumping the test CRDs.
- The mirror entries were drafted in flux-containers and reverted there (#161, #162) before any of them was published.
  Start from them: eight entries (agentgateway-crds and agentgateway; substrate-crds, substrate-podcert,
  substrate-atelet and substrate; kagent-crds and kagent). Change Substrate's discovery values to turn off RustFS:
  `rustfs.enabled: false`, `atelet.storageBackend` and `objectStore.backend: gcs`, `ateApi.snapshotLocation` and
  `objectStorePlugin.transferServiceAccount`. Images the charts only name in custom resources or config maps, such as the
  gVisor worker and the agent harnesses, are `images.extra`.
- Upstream signs only agentgateway's images. Every Substrate and kagent chart and image is unsigned upstream and recorded
  as `provider: none`; the mirror's signature is their first provenance.
- Substrate's GCS snapshots need a bucket and a Google service account its API server impersonates, created in
  ktiro-app-manifests' `modules/google` beside the database's backup bucket.
- Logins are client certificates (ktiro ADR 0004, amended 2026-11-30). cert-manager owns the database CA in the `ktiro`
  namespace and issues one client certificate per login there, whose Secret (the client's key, `tls.crt` and `ca.crt`)
  is copied whole into the client's namespace. The CA's key stays in `ktiro`, and `ca.crt` arrives with the
  certificate, so nothing else distributes the CA. Neither chart mounts a client certificate for the Substrate API
  server, so its HelmRelease adds one with a post-renderer.
- kagent and Substrate each expect NOLOGIN `<name>_owner` and `<name>_readwrite` group roles, a schema owned by the owner
  role, and `ALTER DEFAULT PRIVILEGES` grants for the read/write role, which CloudNativePG can't declare. One login
  per component, a member of both roles, keeps one reference each; the grants run once as that login, before the
  component starts.
- Substrate's chart references key material only `ate-setup` creates: three CA pools in
  `podcertificate-controller-system`, and the actor JWT pool, actor CA pool and certificates, egress MITM CA pool and
  API authentication ConfigMap in `ate-system`. A bootstrap Job built on upstream's own tooling creates whichever are
  missing, in-cluster, and never overwrites them, so no key is in git or terraform state.
- Criterion 6 of the decision record needs a 24-hour suspend, so kagent's `config.sessions.idleTtl` must be `0s` or at
  least 48 hours; the chart's default, `604800s`, already is. Criterion 10 checks the cluster's mutating webhooks
  (kagent#3196), which include Kyverno's on the platform clusters.
- The CloudNativePG operator stays a platform component (flux-manifests, mirrored by flux-containers #160).

## Out of scope

- ktiro's own Gateways, backends, policies and cost catalog: 0035.
- EKS overlays, Bedrock and S3 snapshots: M8 (0079, 0080).
- Managed databases for kagent and Substrate: later.

## References

- ADR 0010, ktiro ships as an application image:
  https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
- patchy's agent runtime decision record:
  https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- patchy's kagent proof-of-concept runbook:
  https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/README.md
- The pinned runtime versions:
  https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/versions.env
- The PoC's images on GKE:
  https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/evidence/gke/c10-cluster.txt
- The reverted mirror entries:
  https://github.com/bitwise-media-group/flux-containers/commit/7badfeb72945eaf61fcb4d90b7e98d6b04c7ff88,
  https://github.com/bitwise-media-group/flux-containers/commit/0bdf73d1c8d5aa63f3b5ed25f27bdc26cedb9554 and
  https://github.com/bitwise-media-group/flux-containers/commit/677ae01a66b42825059ff4a88cac519013ae60a2
- agentgateway's supported versions: https://agentgateway.dev/docs/kubernetes/latest/release-notes/versions/
- The database-cnpg component:
  https://github.com/bitwise-media-group/ktiro/blob/728ccb25e588f403f052075c887dd8b755ac5755/manifests/components/database-cnpg/README.md
- ADR 0004, PostgreSQL for runtime state:
  https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
