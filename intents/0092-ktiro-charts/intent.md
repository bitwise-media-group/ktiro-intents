---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0092"
slug: ktiro-charts
title: Publish ktiro as the ktiro-crds and ktiro Helm charts
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0091"]
milestone: M4
tags: [deployment, release]
classification:
  kind: feature
  reason: Repackages an existing deployment as charts with no change to what runs; the charts are a new signed release artifact.
sizing: { turns: 120, contextFit: 0.45 }
outcome:
  - id: O1
    text: Each ktiro release publishes the ktiro-crds and ktiro charts to oci://ghcr.io/bitwise-media-group/ktiro/charts/, keyless-signed by ktiro's release.yaml on main, and cosign verifies each chart against that identity.
    check: tests
  - id: O2
    text: ktiro-crds holds every CRD controller-gen generates and the ktiro chart holds none, and `helm template` of the ktiro chart with its default values passes kubeconform against Kubernetes 1.37.
    check: tests
  - id: O3
    text: "`mise run codegen` renders the kustomize under ktiro's manifests/ from the two charts, and CI fails when it drifts."
    check: tests
  - id: O4
    text: ktiro-app-manifests deploys ktiro through HelmReleases of both charts, each in a semver range its release moves, and the render matches 0091's for the demo cluster's inputs apart from Helm's own labels.
    check: tests
  - id: O5
    text: The demo cluster runs the prototype from the ktiro chart, with the chart's signature verified by its OCIRepository.
    check: human
---

# Publish ktiro as the ktiro-crds and ktiro Helm charts

## Request

ADR 0010 keeps ktiro's packaging in the ktiro repository as two Helm charts: `ktiro-crds` for the CRDs, because Helm
never upgrades a chart's `crds/`, and one `ktiro` chart for everything else, not patchy's split into `patchy` and
`patchy-config`. Publish both, signed, with every release, and render plain kustomize under `manifests/` from them, so
that ktiro can be installed without Flux. Then switch ktiro-app-manifests from the kustomize it moved in 0091 to
HelmReleases of the charts.

## Context

- The charts start with what ktiro deploys today: the prototype server, its Service, and the Tenant CRD. `ktiro-server`
  (0059) and the controllers grow them later.
- Cloud- and install-specific objects stay in ktiro-app-manifests: the HTTPRoute, the health check policy, secret syncs,
  service accounts and the image policy. The chart takes values for anything those objects need.
- Renovate bumps the chart ranges in ktiro-app-manifests, and a minor bump moves only with a ktiro-app-manifests release,
  as the agent runtime's ranges do.
- `manifests/crds/` is what controller-gen writes today, and CI already fails on its drift. The rendered kustomize joins
  the same check.

## Out of scope

- The agent runtime's charts: 0034 mirrors them in ktiro-app-manifests.
- `ktiro-server`, the controllers and their configuration: 0059 and the M5 intents add them to the chart.

## References

- ADR 0010, ktiro ships as an application image:
  https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
- patchy's two charts, the split this rejects:
  https://github.com/bitwise-media-group/patchy-app-manifests/blob/235e25c453d810258e9b9bd1a5870b37a22ee90b/manifests/common/resourceset.yaml
- ktiro's CRD generation: https://github.com/bitwise-media-group/ktiro/blob/728ccb25e588f403f052075c887dd8b755ac5755/hack/codegen.sh
