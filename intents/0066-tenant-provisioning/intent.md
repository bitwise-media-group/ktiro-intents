---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0066"
slug: tenant-provisioning
title: Provision a tenant from templates with its repositories, namespace and keys
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0060", "0037"]
milestone: M6
tags: [onboarding, templates, tenancy]
classification:
  kind: feature
  reason: New onboarding capability; steps that need a person's authority wait for them, so nothing is created on anyone's behalf.
sizing: { turns: 200, contextFit: 0.65 }
outcome:
  - id: O1
    text: Provisioning creates the Tenant and its ktiro-intents and ktiro-agents repositories, rendered from templates verified on its channel, each with a .ktiro/template.lock.
    check: tests
  - id: O2
    text: A template whose signature does not verify against ktiro's release identity stops provisioning before anything is created.
    check: tests
  - id: O3
    text: Re-running provisioning after a failure at any step finishes without duplicating repositories, keys, buckets or subjects.
    check: tests
  - id: O4
    text: Steps a person must authorise (installing the GitHub App, applying the KMS key and archive bucket) wait in the tenant's setup state and resume once done.
    check: tests
  - id: O5
    text: A person agrees what adopting the real toolchain and github-workflows means for bitwise-media-group's lock files and updates, recorded in an ADR.
    check: human
---

# Provision a tenant from templates with its repositories, namespace and keys

## Request

Onboarding a tenant today is a list of manual steps. Carry out the prototype's Setup sequence in ktiro-server: create
the Tenant, render its intents and agents repositories from the M2 OCI templates through its GitHub App, wait for the
keys and archive bucket a person applies, write its policy, and invite its people.

Once this lands, a new tenant goes from nothing to agents ready in its own namespace through one resumable sequence.

## Context

- This uses M2's `internal/oci` (channel resolution, digest pull and signature verification) and the published
  templates.
- ADR 0007 leaves what adopting means for the bitwise tenant's lock file and updates to the time that tenant is
  provisioned; it is a product decision for a person.
- Onboarding needs a GitHub App installation, a KMS key, a namespace and two repositories that a person authorises (ADR
  0005).
- ADR 0010 moves the terraform a person applies for a tenant's keys and archive bucket to ktiro-app-manifests'
  `modules/google`; provisioning waits for it as before.

## Out of scope

- The Setup screen itself: the next intent.
- Forges other than GitHub: not planned.

## References

- The prototype's onboarding sequence: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Setup.tsx
- ADR 0005, multi-tenancy from day one: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0005-multi-tenancy-from-day-one.md
- ADR 0007, templates as signed OCI artifacts: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0007-templates-as-signed-oci-artifacts.md
- The Tenant type: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/api/v1alpha1/tenant_types.go
- The tenant KMS keys in modules/google: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/modules/google/kms.tf
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
