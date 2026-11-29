---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0060"
slug: oidc-sign-in
title: Sign people in with Dex and act as their subject in their tenant
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0059"]
milestone: M6
tags: [auth, tenancy]
classification:
  kind: feature
  reason: Adds sign-in before any real data is served; the prototype serves only demo data today, so nothing is exposed now, but this is the access boundary and needs security review.
sizing: { turns: 140, contextFit: 0.55 }
outcome:
  - id: O1
    text: A person who signs in through Dex gets a session bound to one subject and one tenant, and every API request on it runs under that tenant's row-level security.
    check: tests
  - id: O2
    text: A request with no session, with a tampered session, or for another tenant's data is refused.
    check: tests
  - id: O3
    text: The lookup from identity to subject stores no plaintext name or email, and a shredded subject can no longer sign in.
    check: tests
  - id: O4
    text: ktiro-app-manifests' manifests declare a DexClient for ktiro-server, and the API is not reachable without sign-in.
    check: tests
---

# Sign people in with Dex and act as their subject in their tenant

## Request

The prototype is public because it holds demo data. Real records and people's profiles need sign-in. Add OIDC sign-in
through the platform's Dex to ktiro-server, map each identity to a subject in a tenant, and run every request as that
subject under `WithTenant`.

Once this lands, a person sees and acts on their own tenant's work and nothing else.

## Context

- ADR 0005 leaves how sign-in maps a person to a tenant to M6.
- The identity behind a subject is personal data, so it is encrypted like the profile (ADR 0006); a lookup that needs
  equality must not store it in plaintext.
- patchy's status server has an auth and authz layer that is prior art.
- ADR 0010 puts the DexClient with the rest of ktiro's deployment, in ktiro-app-manifests.

## Out of scope

- Roles within a tenant beyond member: not needed for one tenant.

## References

- ADR 0005, multi-tenancy from day one: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0005-multi-tenancy-from-day-one.md
- ADR 0006, application-level envelope encryption: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0006-application-level-envelope-encryption.md
- patchy's web auth: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/web/auth
- The first migration: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/migrations/00001_init.sql
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
