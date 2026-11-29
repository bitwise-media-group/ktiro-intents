---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0059"
slug: ktiro-server
title: Serve ktiro's API and embedded UI from ktiro-server
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0091"]
milestone: M6
tags: [server, ui]
classification:
  kind: feature
  reason: Replaces the prototype's Bun server with the Go binary; the demo page keeps working, so no user-visible behaviour is lost.
sizing: { turns: 100, contextFit: 0.4 }
outcome:
  - id: O1
    text: A withui build of ktiro-server serves the UI bundle, and a bare go build serves a stub.
    check: tests
  - id: O2
    text: "`patchy build --all --dry-run` builds the ktiro-server image, and ktiro-app-manifests' manifests deploy it in place of the Bun server on the same host and route."
    check: tests
  - id: O3
    text: The UI's demo build still runs on its in-memory data with no server, behind its build flag.
    check: tests
---

# Serve ktiro's API and embedded UI from ktiro-server

## Request

Add `cmd/ktiro-server`, the binary that serves ktiro's API, server-sent events and the UI it embeds, and make the
`Dockerfile`, `patchy.yaml` and ktiro-app-manifests' manifests ship it instead of the Bun `server.ts`.

Once this lands, the one signed image that serves the prototype today can serve the real API as it is added.

## Context

- `ui/` already has `embed_ui.go` and `embed_stub.go` for the `withui` tag, following patchy's `internal/web`.
- ADR 0002 keeps the deployed prototype unbroken until this point.
- ADR 0010 moves the deployment to ktiro-app-manifests: the image is built here and deployed from there.

## Out of scope

- Sign-in and the API's endpoints: the next intents.

## References

- ADR 0002, a Go backend in patchy's style: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0002-go-backend-in-patchys-style.md
- The UI's embed: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/embed_ui.go
- The Bun server it replaces: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/server.ts
- The ktiro server's ResourceSet: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/manifests/common/resourceset.yaml
- patchy's web server: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/web/server.go
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
