---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0064"
slug: ui-my-work
title: Work in the UI on my work, intents, questions, gates and conversations
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0063"]
milestone: M6
tags: [ui, dogfood]
classification:
  kind: feature
  reason: Moves the main views from demo data to the API; the demo build stays available.
sizing: { turns: 160, contextFit: 0.6 }
outcome:
  - id: O1
    text: With the demo flag off, the Home, Intent and NewIntent views read and write only through the API, and the UI typecheck and build pass.
    check: tests
  - id: O2
    text: Answering a question, deciding a gate and replying in a conversation from the UI make the API calls the write API expects, under component tests.
    check: tests
  - id: O3
    text: A person handles an intent's questions, gates and business review from the UI alone, without the CLI (dogfood stage C).
    check: human
---

# Work in the UI on my work, intents, questions, gates and conversations

## Request

Switch the views people work in, My work, an intent with its records, questions, gates and conversation, and raising a
new intent, from the demo store to ktiro-server's API, live over server-sent events.

Once this lands, dogfood stage C starts: people use the UI instead of the CLI.

## Context

- The demo mode stays behind its build flag (ADR 0002).

## Out of scope

- Flow, Backlog, Agents and Insights: the next intent.
- Knowledge: M7.

## References

- The prototype's intent view: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Intent.tsx
- The prototype's home view: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Home.tsx
- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
- ADR 0002, a Go backend in patchy's style: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0002-go-backend-in-patchys-style.md
