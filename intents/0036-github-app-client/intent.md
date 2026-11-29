---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0036"
slug: github-app-client
title: Port patchy's GitHub App client into ktiro
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0091"]
milestone: M4
tags: [forge, github]
classification:
  kind: feature
  reason: Moves tested code that handles the GitHub App key into ktiro; it adds a capability and no new exposure, but it handles a credential.
sizing: { turns: 110, contextFit: 0.45 }
outcome:
  - id: O1
    text: A client built for one tenant mints installation tokens only for that tenant's spec.forge.appInstallationID, and a test proves a request for another installation is refused.
    check: tests
  - id: O2
    text: The tests of the moved patchy files pass in ktiro against ported fakes, and ktiro imports nothing from patchy.
    check: tests
  - id: O3
    text: Primary and secondary rate-limit responses back off and retry as they do in patchy, under the ported rate-limit tests.
    check: tests
  - id: O4
    text: The App's private key is read only from a mounted file, never from an environment variable or flag, and never appears in logs or errors; terraform test proves ktiro-app-manifests' modules/google creates its Secret Manager container.
    check: tests
---

# Port patchy's GitHub App client into ktiro

## Request

ktiro needs GitHub for its workspace's source fetch in M4, and for git sync, outbox commits, changeset pushes and merges
in M5. Move patchy's `internal/ghclient` into ktiro as ADR 0001 decides, reshaped for tenants: a client is always for
one tenant's App installation, and nothing can mint a token for an installation it was not built for.

Bring the App authentication, installation tokens, rate-limit handling, repositories, contents, pull requests and the
push primitives, with their tests. Once this lands, any ktiro package can act on one tenant's repositories with a
short-lived installation token, and nothing else.

## Context

- ADR 0001 says the destination package names are decided in the intents; keeping `internal/ghclient` makes the port and
  later carry-over fixes easiest while both repositories hold a copy.
- Every tenant has its own installation (ADR 0005), so a token minted for one tenant can only reach that tenant's
  organisation.
- Like the KMS keys and database passwords, the App key's container is created by terraform and its version is added out
  of band, so the key never touches terraform state.
- ADR 0010 moves `modules/google` and the manifests that mount the key into ktiro-app-manifests; the client stays in
  ktiro.

## Out of scope

- Code scanning alerts (`alerts.go`, `listalerts.go`): M8, with findings intake.
- Issues: projections live in PostgreSQL, not in GitHub issues.
- Webhook deliveries: git sync in M5 decides whether it needs them.

## References

- patchy's GitHub App client: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/ghclient/app.go
- patchy's rate-limit handling: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/ghclient/ratelimit.go
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
- ADR 0005, multi-tenancy from day one: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0005-multi-tenancy-from-day-one.md
- The Tenant type: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/api/v1alpha1/tenant_types.go
- The database secrets and backup bucket in modules/google: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/modules/google/database.tf
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
