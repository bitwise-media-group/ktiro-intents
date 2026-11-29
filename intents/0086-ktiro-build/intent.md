---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0086"
slug: ktiro-build
title: Port patchy build into a ktiro build command group
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/patchy
milestone: M8
tags: [supply-chain, patchy-port]
classification:
  kind: feature
  reason: Moves image and artifact builds, signing and scanning into ktiro; a supply-chain change that needs security review.
sizing: { turns: 260, contextFit: 0.75 }
outcome:
  - id: O1
    text: ktiro build --all builds every images and manifests entry of a repository's build config for its architectures, and a --dry-run reports each entry's digest without pushing.
    check: tests
  - id: O2
    text: Images build multi-arch through buildx from the build host's platform, and manifests entries package as Flux OCI artifacts byte-identical to patchy build's for the same tree.
    check: tests
  - id: O3
    text: Every pushed artifact is signed keylessly or with a KMS key, as configured, and verifies with ktiro template verify, cosign and the clusters' Kyverno policy.
    check: tests
  - id: O4
    text: ktiro build promote adds vX.Y.Z to the newest X.Y.Z edge build of each entry, refusing to move an existing tag.
    check: tests
  - id: O5
    text: Images are scanned before they are pushed, failing the build at the configured severity, with per-entry allowlists as patchy has.
    check: tests
---

# Port patchy build into a ktiro build command group

## Request

Every repository in the organisation builds, signs, scans and promotes its images and Flux artifacts with `patchy build`.
patchy is being deprecated, and ktiro must not depend on a tool it deprecates. Port `patchy build` into a `ktiro build`
command group, so ktiro and every other repository can publish without patchy.

Scope:

- The build config: read the same `build` block patchy reads today (from `patchy.yaml`, and from a `ktiro.yaml` once the
  repository moves), so a repository can switch tools without rewriting its config.
- Images through buildx, multi-arch from the host platform; manifests entries as Flux OCI artifacts through
  `internal/oci`'s packer, which already matches patchy's format.
- Signing (keyless and KMS) and promotion on the signer and promote that `ktiro template publish` introduced in M2.
- Scanning before push, and the mirroring patchy does for third-party images, where repositories still rely on it.

## Context

- ADR 0001 records the decision: patchy's supply chain moves into the ktiro CLI before patchy is deprecated.
- `internal/oci` already packs Flux artifacts, pushes without moving tags, attaches cosign v3 bundles as referrers and
  verifies them; template publishing uses it from M2.

## Out of scope

- The GitHub Action that runs it in CI: 0087.
- Deleting patchy's build code: 0082.

## References

- patchy's build engine: https://github.com/bitwise-media-group/patchy/blob/197021bd7c61dea639445b06362ebb9899003e88/internal/build/doc.go
- patchy's promotion: https://github.com/bitwise-media-group/patchy/blob/197021bd7c61dea639445b06362ebb9899003e88/internal/build/promote.go
- patchy's Flux artifact format: https://github.com/bitwise-media-group/patchy/blob/197021bd7c61dea639445b06362ebb9899003e88/internal/build/fluxartifact/fluxartifact.go
- patchy's mirroring and signing: https://github.com/bitwise-media-group/patchy/blob/197021bd7c61dea639445b06362ebb9899003e88/internal/mirror/doc.go and https://github.com/bitwise-media-group/patchy/blob/197021bd7c61dea639445b06362ebb9899003e88/internal/mirror/sign/doc.go
- ADR 0001: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
