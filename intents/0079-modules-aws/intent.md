---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0079"
slug: modules-aws
title: Add modules/aws for the agent runtime, keys and archive on EKS
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0035", "0044"]
milestone: M8
tags: [aws, eks, agent-runtime]
classification:
  kind: feature
  reason: New cloud module; it grants only the narrow identities the runtime needs.
sizing: { turns: 180, contextFit: 0.6 }
outcome:
  - id: O1
    text: terraform test in ktiro-app-manifests' modules/aws proves the Bedrock role is assumable only by ktiro-llm's ServiceAccount and allows only InvokeModel and InvokeModelWithResponseStream on the pinned inference profiles.
    check: tests
  - id: O2
    text: Each retained tenant gets an S3 archive bucket with Object Lock in compliance mode at its retention period, where ktiro can put objects but not delete or overwrite them.
    check: tests
  - id: O3
    text: Each tenant gets an AWS KMS key only ktiro's identity can use, whose awskms:// URI goes in the Tenant's spec.kms.keyURI.
    check: tests
  - id: O4
    text: ktiro-app-manifests' manifests gain an EKS overlay (the Bedrock backend and S3 snapshots) that passes server-side validation against the pinned CRDs, and its kagent, Substrate and agentgateway releases gain their AWS overlays.
    check: tests
---

# Add modules/aws for the agent runtime, keys and archive on EKS

## Request

EKS must pass the same gate as GKE. Add `modules/aws` to ktiro-app-manifests with the Bedrock identity for ktiro's model
gateway, Substrate's S3 snapshot store, the per-tenant KMS keys and the per-tenant locked archive buckets, and the EKS
overlays of the runtime.

## Context

- Bedrock pins `endpointPreference: RuntimeOnly` and uses `modelAliases` in the PoC, so Claude Code's background calls
  keep its cheaper model.
- The `awskms` provider exists in `internal/crypto` already.
- ADR 0010 makes kagent, Substrate and agentgateway ktiro's own releases in ktiro-app-manifests, not platform
  components, so their AWS overlays live there too.

## Out of scope

- Managed databases on AWS: later.

## References

- The PoC's EKS overlay: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/manifests/eks/bedrock.yaml
- patchy's kagent proof-of-concept runbook: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/README.md
- internal/crypto: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/crypto/doc.go
- ADR 0008, HIL conversations in a compliance-hold archive: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0008-hil-conversations-in-a-compliance-hold-archive.md
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
