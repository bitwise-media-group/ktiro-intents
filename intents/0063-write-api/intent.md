---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0063"
slug: write-api
title: Answer, decide and raise intents through the API
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0062", "0046", "0051"]
milestone: M6
tags: [api, hil]
classification:
  kind: feature
  reason: New write paths through the existing outbox and inbox, as the signed-in subject only.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: Answering an interruption or deciding a gate through the API writes the same record ktiro answer or ktiro gate would, through the outbox, as the signed-in subject.
    check: tests
  - id: O2
    text: The server refuses answers with option labels that are no longer current and decisions on gates that are already decided.
    check: tests
  - id: O3
    text: An intent created through the API takes the next id, passes ktiro lint, and enters defining with the definer.
    check: tests
  - id: O4
    text: A message posted in a conversation is encrypted under the poster's DEK and reaches the agent's Session.
    check: tests
---

# Answer, decide and raise intents through the API

## Request

Let people do in ktiro-server what they do with the CLI and git in stage B: answer interruptions, decide gates, talk in
a conversation, and raise and edit intents. Every write goes through the same validation as the CLI and lands through
the outbox.

## Context

- The prototype's NewIntent view drafts an intent in a conversation with the definer; the API supports that flow.

## Out of scope

- The views themselves: the UI intents.

## References

- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- The intent record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/intent.md
- ADR 0008, HIL conversations in a compliance-hold archive: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0008-hil-conversations-in-a-compliance-hold-archive.md
- The prototype's new-intent flow: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/NewIntent.tsx
