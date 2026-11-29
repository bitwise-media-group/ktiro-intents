---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0085"
slug: evidence-agent
title: Capture business-review evidence with the evidence agent
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0068", "0070"]
milestone: M7
tags: [evidence, agents, business-review]
classification:
  kind: feature
  reason: A new agent that drives a browser and the desktop against production behind a flag; it needs security review for how it signs in and what it can reach.
sizing: { turns: 220, contextFit: 0.65 }
outcome:
  - id: O1
    text: After a promoted dark deployment, the evidence agent captures items for the intent's visible outcomes and the controller writes evidence.yaml pinning that deployment, with every item's covers naming an outcome id.
    check: tests
  - id: O2
    text: For a web surface the agent records video and screenshots through a driven browser (method browser) or computer use (method computer-use) against the dark deployment, signed in only as the product's seeded review account.
    check: tests
  - id: O3
    text: For a native app the planner adds a visual-test slice covering the visible outcomes, and the evidence agent runs those committed tests against the built artifact, recording each item's method visual-test and its script at the merged commit.
    check: tests
  - id: O4
    text: The agent holds no credential; ktiro's tools broker a short-lived session for the seeded review account, and a capture attempted without one is refused.
    check: tests
  - id: O5
    text: A business reviewer can approve or reject a ktiro change from the evidence alone, without setting anything up.
    check: human
---

# Capture business-review evidence with the evidence agent

## Request

Business review should be quick: the reviewer looks at what the dark-deployed change does and approves or rejects it,
without setting anything up. Add a tenth agent, `evidence`, that captures that proof after a promoted dark deployment.
It is blind to the implementation, like the review agent: it works from `intent.md`'s outcome rubric and the plan's
`covers`, and shows each outcome as a user would meet it.

Scope:

- The `evidence` agent in the agents template: its system prompt, an AgentTemplate with browser and computer-use tools,
  and two skills, `web-capture` and `native-capture`. Writing its own prompt through ktiro is part of the point.
- Web and API capture: a driven browser (Playwright through MCP) or computer use against the dark deployment, recording
  video, screenshots and HTTP exchanges into the evidence store.
- Native capture: the planner's `plan-writing` skill adds a visual-test slice (XCUITest or snapshot tests) whenever an
  outcome is visible in an iOS or macOS app; the evidence agent runs those committed tests against the built artifact on
  a simulator and curates the results. Anything the agent writes for itself stays scratch.
- The seeded review account: a per-product setting naming the synthetic reviewer and its seed data, and a ktiro tool
  that brokers a short-lived session for it with the flag on. The agent never holds a credential.

## Context

- The records are agreed: `docs/records/evidence.md` (`captured.method` is `browser`, `computer-use` or `visual-test`;
  a visual test records its `script`) and `docs/records/deployment.md`. Blobs live outside git, encrypted under the
  tenant's own key (`docs/adr/0009-evidence-blobs-outside-git.md`).
- The seeded account keeps real customer data out of evidence, on top of the encryption.
- Where the per-product setting lives (beside the planned product-level secondary metrics in `policy.md`, or on the
  Tenant) is a decision for this intent's plan.

## Out of scope

- The evidence store and the deployment record writer: 0068.
- The docs-preview view with highlighted changes: the docs-hosting intent.
- Capture for Android or Windows apps.

## References

- The prototype's evidence model: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/types.ts
- The agents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/README.md
