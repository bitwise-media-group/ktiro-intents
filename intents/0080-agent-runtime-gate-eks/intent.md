---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0080"
slug: agent-runtime-gate-eks
title: Pass the agent runtime decision record's ten criteria on EKS
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0079", "0043"]
milestone: M8
tags: [agent-runtime, gate, eks]
classification:
  kind: feature
  reason: Proves the runtime on the second cloud before patchy is retired; it adds evidence, not behaviour.
sizing: { turns: 160, contextFit: 0.55 }
outcome:
  - id: O1
    text: Criteria 1, 2, 4, 5, 6 and 7 pass on EKS with Bedrock, each with evidence committed in ktiro.
    check: human
  - id: O2
    text: Criteria 3, 8, 9 and 10 pass on EKS, including Substrate snapshots on S3 through IRSA, or each failure is a gap a person accepted.
    check: human
  - id: O3
    text: ktiro's agent runtime decision record gives the EKS result of every criterion with links to its evidence.
    check: grader
---

# Pass the agent runtime decision record's ten criteria on EKS

## Request

ADR 0001 makes EKS passing the gate part of M8. Run ktiro's criterion kit on an EKS 1.37 cluster with Bedrock, and
record the results beside GKE's.

## Context

- There is no official kagent EKS guide; check the cluster's mutating webhooks before installing Substrate (criterion
  10).
- The runtime installs from ktiro-app-manifests' EKS overlay (ADR 0010), not from flux-manifests; the evidence
  stays in ktiro.

## References

- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- patchy's kagent proof-of-concept runbook: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/README.md
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
