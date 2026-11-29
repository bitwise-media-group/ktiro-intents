---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0054"
slug: changeset-push
title: Validate agents' changesets and push them as pull requests
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0040", "0036"]
milestone: M5
tags: [changeset, forge]
classification:
  kind: feature
  reason: Ports the only path that uses a push credential; it adds a capability and must keep patchy's guarantees, so it needs security review.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: A valid changeset from a session becomes a commit on a new branch of a repository the plan targets, pushed through the tenant's installation, and the pull request is recorded against the intent and its slice.
    check: tests
  - id: O2
    text: A changeset for a repository outside the plan's targets, against a stale base, or touching a path the validation refuses is rejected with a reason the agent can read, and nothing is pushed.
    check: tests
  - id: O3
    text: "Branches are create-only: a second, different changeset for the same branch is refused instead of force-pushed."
    check: tests
  - id: O4
    text: Only the push package uses an installation token with contents write, which a test of the package graph enforces.
    check: tests
---

# Validate agents' changesets and push them as pull requests

## Request

Code leaves an agent only as a changeset, which the controller validates and pushes (ADR 0001). Port patchy's changeset
validation and `internal/ghpush` into ktiro: take a changeset from the workspace intake, check it against the intent's
plan, and push it to a new branch with a pull request through the tenant's GitHub App.

Once this lands, an engineering agent's work becomes a reviewable pull request without the agent ever holding a
credential.

## Context

- In patchy, `ghpush` is the only place a push credential exists; ADR 0001 says ktiro must keep that property.
- Patchy's changeset wire shape already round-trips through the intake (the workspace intent); this intent adds the
  validation and the push.
- The decision record's finding 3: the remediation report needs a changeset digest field; ktiro's run report can carry
  it.

## Out of scope

- Merging: the merge-set intent.

## References

- patchy's push path: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/ghpush/ghpush.go
- patchy's changeset wire shape: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/envelope/envelope.go
- The plan record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/plan.md
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
