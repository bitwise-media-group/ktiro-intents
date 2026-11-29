---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0040"
slug: workspace-origin
title: Serve pinned source to agents and take their changesets on the workspace origin
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0036", "0039"]
milestone: M4
tags: [workspace, changeset]
classification:
  kind: feature
  reason: New intake path for agent output; it is the only way code leaves an agent, so it needs security review, but nothing is exposed today.
sizing: { turns: 170, contextFit: 0.6 }
outcome:
  - id: O1
    text: An agent fetches a repository at a pinned commit as a tarball whose sha256 matches the digest its session was given, and a request for another tenant's artifact is refused.
    check: tests
  - id: O2
    text: A changeset uploaded to the intake route decodes strictly as the changeset wire shape (renames, deletes, binary files, symlinks, modes and non-ASCII paths exact), is stored by digest as a changeset, and is recorded against the uploading actor's session.
    check: tests
  - id: O3
    text: Uploads without the workspace identity, with a model-traffic identity, over the size cap, or with a body that does not match the digest in the path are refused.
    check: tests
  - id: O4
    text: The workspace skill's changeset script round-trips against ktiro's intake handler both directly and through an HTTP proxy, as patchy's skill tests prove against patchy's.
    check: tests
---

# Serve pinned source to agents and take their changesets on the workspace origin

## Request

An agent works on a checkout it fetched, and code leaves it only as a changeset. Build the workspace service behind
`ktiro-workspace`: it serves a repository at a pinned commit, fetched with the tenant's GitHub App, as a sha256-verified
tarball, and takes `PUT /intake/<sha256>` changesets bound to the actor and session that uploaded them. Port patchy's
`internal/artifact` and the `envelope.Changeset` wire shape for it, and move patchy's workspace skill into the agents
template.

Changesets are their own kind of blob, not gzip tarballs, and are never served back on the artifact route. Once this
lands, an agent in a tenant namespace can read exactly the code it was given and hand back a fix, with no credential and
no other way out.

## Context

- ADR 0001 places changeset intake in M5. The intake half moves to M4 because decision-record criterion 7 (a 5 MiB
  changeset lands bound to the actor; uploads without the right token are refused) is part of the M4 gate. Validating
  and pushing changesets stays in M5.
- The decision record's findings 1, 2 and 5 apply: changesets need their own kind, the intake route needs a token in
  every configuration, and whether intake blobs are readable at all is decided here (this intent says no).
- kagent's harness images have only bash, git and busybox, so the skill sends a raw HTTP/1.1 PUT over /dev/tcp and
  escapes JSON with awk; keep the intake compatible with it.

## Out of scope

- Validating a changeset against the plan and pushing it: M5.
- Dependency fetches (Go modules, npm, PyPI) for agents: not planned in this roadmap.

## References

- patchy's blob store: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/artifact/blob.go
- patchy's changeset wire shape: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/envelope/envelope.go
- patchy's workspace skill: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/skills/patchy-workspace/SKILL.md
- patchy's skill tests: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/skilltest/skill_test.go
- The agents template's tools and workspace egress: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/manifests/tools.yaml.tmpl
- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
