---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0074"
slug: knowledge-agent
title: Keep ktiro-docs current with the knowledge agent
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-agents
  - bitwise-media-group/ktiro-docs
dependsOn: ["0057", "0065"]
milestone: M7
tags: [agents, knowledge, docs]
classification:
  kind: feature
  reason: New agent and documentation site; it writes docs through the normal lifecycle.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: ktiro-docs builds with mise run docs-build in CI and publishes the knowledge base.
    check: tests
  - id: O2
    text: After an intent lands, the knowledge agent opens a change to ktiro-docs that reflects it and cites the intent and its ADRs by permalink.
    check: grader
  - id: O3
    text: The Knowledge view and the adr-lookup skill read from ktiro-docs.
    check: tests
---

# Keep ktiro-docs current with the knowledge agent

## Request

Agents and people need one knowledge base: product ADRs, how things work, and what changed. Create ktiro-docs and make
the knowledge agent keep it current from merged intents and ADRs, and point the Knowledge view and the adr-lookup skill
at it.

## Context

- ktiro-docs does not exist yet; a person creates it. The docs-site skill describes the expected site.

## References

- The knowledge agent's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/knowledge/system.md
- The docs-site skill: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/skills/docs-site/SKILL.md
- The prototype's knowledge view: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/views/Knowledge.tsx
