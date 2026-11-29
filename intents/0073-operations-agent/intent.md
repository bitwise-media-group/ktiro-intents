---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0073"
slug: operations-agent
title: Let the operations agent raise intents from production signals
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-agents
dependsOn: ["0057", "0071"]
milestone: M7
tags: [agents, operations]
classification:
  kind: feature
  reason: New agent-raised intents; a person still accepts each one at intent-accepted.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: A production alert ktiro subscribes to raises at most one intent per distinct cause, with origin agent operations.
    check: tests
  - id: O2
    text: Each raised intent's classification and reason follow the criticality skill, and its request cites the signal by a pinned link or query, never by personal data.
    check: grader
  - id: O3
    text: An operations-raised intent waits at intent-accepted, and the person who accepts it becomes its author.
    check: tests
---

# Let the operations agent raise intents from production signals

## Request

Make the operations agent live: it watches the tenant's production signals and ramps, and raises an intent when
something needs work, so problems become intents without a person transcribing them.

## Context

- The intent schema already has `origin.agent` for agent-raised intents.

## Out of scope

- Paging or incident response: not ktiro's job.

## References

- The intent record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/intent.md
- The operations agent's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/operations/system.md
- The criticality skill: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/skills/criticality/SKILL.md
