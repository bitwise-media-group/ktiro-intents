---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0091"
slug: ktiro-app-manifests
title: Move ktiro's deployment into ktiro-app-manifests
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro-app-manifests
  - bitwise-media-group/ktiro
  - bitwise-media-group/cloud-accounts
milestone: M4
tags: [deployment, platform]
classification:
  kind: feature
  reason: Moves an existing deployment to a new repository without changing what it deploys; it touches signing identities and the image policy, so it needs security review.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: ktiro-app-manifests publishes the signed Flux artifact oci://<registry>/manifests/ktiro as an edge build on every push to main and promotes it on each release, and its render and schema harness passes in CI.
    check: tests
  - id: O2
    text: For the demo cluster's inputs, the artifact renders the same objects as ktiro's manifests/google at the commit it moved from, except for the artifact's own source and signing identity.
    check: tests
  - id: O3
    text: ktiro-app-manifests' modules/google installs the artifact through the cluster module's modules/application with the ktiro-manifests seed contract, and its terraform tests pass, including the KMS and database tests that moved with it.
    check: tests
  - id: O4
    text: ktiro no longer contains manifests/{common,google}, manifests/components or modules/google, and its patchy.yaml publishes images/ktiro only.
    check: tests
  - id: O5
    text: The demo cluster switches to the new module in one terraform apply, and the prototype keeps serving at its host throughout, with at most one rollout.
    check: human
---

# Move ktiro's deployment into ktiro-app-manifests

## Request

ADR 0010 makes `bitwise-media-group/ktiro-app-manifests` ktiro's application image. Bootstrap that repository on
patchy-app-manifests' layout and seed contract, and move ktiro's deployment into it unchanged:
`manifests/{common,google}`, the `database-cnpg` component, and `modules/google` with its KMS, database and secret
resources and their tests. Publish the artifact from its own release workflow, and switch the demo cluster's install to
its module.

ktiro keeps the code and the image. Its `manifests/crds/` stays where controller-gen writes it, until the charts intent
packages it.

## Context

- The repository already exists and is empty. Follow patchy-app-manifests' layout: `manifests/` as the image root, its
  `scripts/validate.sh` and `tests/` harness, `patchy.yaml` and the release workflow, `modules/{aws,google}` as the
  installers. Use the toolchain's containers archetype, which the agent runtime mirror (0034) needs next.
- The seed contract's names: `ResourceSetInputProvider` and `ResourceSet` `ktiro-manifests`, `Kustomization` `ktiro`,
  ConfigMap `ktiro-vars`, all in `flux-system`, created by the cluster modules' `modules/application`.
- Signing: the artifact is signed by ktiro-app-manifests' `release.yaml` on main, so cloud-accounts needs a manifests
  publisher service account for the new repository and the cluster's `manifest_signers` must admit it. The ktiro image
  stays signed by ktiro's `release.yaml`, and the moved `verify-ktiro-signature` policy keeps trusting that identity.
- The cut-over: the module's seed objects are new objects with new names, so plan the apply so that the old
  `manifests/ktiro` Kustomization is pruned after the new one is Ready, not before it.
- ktiro's own docs must follow the move: the README's deployment section, `AGENTS.md`'s layout, and the ADRs' Links to
  `manifests/` and `modules/google`.

## Out of scope

- The `ktiro-crds` and `ktiro` charts, and deploying ktiro through them: 0092.
- Mirroring and installing the agent runtime: 0034.
- `modules/aws`: 0079.

## References

- ADR 0010, ktiro ships as an application image:
  https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
- patchy-app-manifests' layout and seed contract:
  https://github.com/bitwise-media-group/patchy-app-manifests/blob/235e25c453d810258e9b9bd1a5870b37a22ee90b/README.md
- ktiro's deployment as it is today:
  https://github.com/bitwise-media-group/ktiro/tree/728ccb25e588f403f052075c887dd8b755ac5755/manifests and
  https://github.com/bitwise-media-group/ktiro/tree/728ccb25e588f403f052075c887dd8b755ac5755/modules/google
- The database-cnpg component:
  https://github.com/bitwise-media-group/ktiro/blob/728ccb25e588f403f052075c887dd8b755ac5755/manifests/components/database-cnpg/README.md
