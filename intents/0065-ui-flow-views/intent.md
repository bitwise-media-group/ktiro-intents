---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0065"
slug: ui-flow-views
title: Show flow, backlog, agents and insights in the UI from live data
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0062"]
milestone: M6
tags: [ui]
classification:
  kind: feature
  reason: Moves read-only views from demo data to the API.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: Flow, Backlog, Agents and Insights render from the API with the demo flag off, and their figures match the API's for a fixture tenant.
    check: tests
  - id: O2
    text: Insights shows usage measured at the gateway, never usage the agents reported themselves.
    check: tests
  - id: O3
    text: The demo build still renders all four views on its in-memory data.
    check: tests
---

# Show flow, backlog, agents and insights in the UI from live data

## Request

Switch Flow, Backlog, Agents and Insights from the demo store to the API, so the factory's state and cost are visible as
they are.

## Context

- Usage comes from the usage sink (M4) through the read API.

## Out of scope

- Knowledge: M7.

## References

- The prototype's flow view: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Flow.tsx
- The prototype's insights view: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Insights.tsx
- The prototype's prioritisation: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/priority.ts
