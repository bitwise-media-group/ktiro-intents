---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0068"
slug: evidence-store-and-deployments
title: Store evidence outside git and record every deployment of a merge set
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0053", "0044"]
milestone: M7
tags: [records, evidence, deployments]
classification:
  kind: feature
  reason: New storage and two new record writers; evidence can hold customer data, so it needs security review.
sizing: { turns: 120, contextFit: 0.5 }
outcome:
  - id: O1
    text: The controller writes deployments/NNN-<environment>.yaml once Flux has applied a merge set's artifacts and Flagger has concluded, with every artifact's digest and how its signature was verified, and ktiro lint accepts it.
    check: tests
  - id: O2
    text: Evidence blobs are stored at evidence://<tenant>/<digest>, encrypted under the tenant subject's DEK, and a blob whose bytes do not match its digest is refused on write and on read.
    check: tests
  - id: O3
    text: For a tenant that retains conversations, evidence lands in its locked-retention archive; for any other tenant, blobs are deleted 90 days after outcome-confirmed while evidence.yaml keeps their digests.
    check: tests
  - id: O4
    text: The controller writes evidence.yaml pinning the dark deployment it was captured against, and the results-accepted gate pins evidence.yaml.
    check: tests
---

# Store evidence outside git and record every deployment of a merge set

## Request

Business review decides on evidence of the dark-deployed change, and that evidence can show customer data. Build the
per-tenant evidence store that ADR 0009 describes, and the controller paths that write the two records business review
pins: one `deployments/NNN-<environment>.yaml` per deployment event, and `evidence.yaml` pinning the deployment its
items were captured against. The schemas are agreed and `ktiro lint` already validates both records.

## Context

- The records: `docs/records/deployment.md` and `docs/records/evidence.md` in ktiro; the decision:
  `docs/adr/0009-evidence-blobs-outside-git.md`.
- The evidence store reuses the archive seam that intent 0044 builds for conversations (ADR 0008), so retained tenants
  share one locked bucket and one retention setting.
- Signature verification for the deployment record is the same sigstore check as `ktiro template verify`
  (`internal/oci`).

## Out of scope

- Capturing the evidence itself (screenshots and video against the dark deployment): the dark-deploy intent.
- The docs-preview view with highlighted changes: the docs-hosting intent.

## References

- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
