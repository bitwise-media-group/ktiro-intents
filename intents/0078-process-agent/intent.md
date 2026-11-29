---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0078"
slug: process-agent
title: Let the process agent raise intents from interruption friction
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-agents
dependsOn: ["0061", "0057"]
milestone: M8
tags: [agents, process]
classification:
  kind: feature
  reason: New agent-raised intents about ktiro's own process; it reads statistics, not people's profiles.
sizing: { turns: 120, contextFit: 0.45 }
outcome:
  - id: O1
    text: The process agent reads interruption and gate statistics from PostgreSQL through ktiro's tools, and cannot read people's profiles.
    check: tests
  - id: O2
    text: A recurring interruption pattern raises one intent with origin agent process that cites the pattern and proposes a change to a skill, prompt, ADR or policy.
    check: grader
  - id: O3
    text: A single interruption raises nothing; only a pattern above a threshold policy.md declares does.
    check: tests
---

# Let the process agent raise intents from interruption friction

## Request

ktiro aims to need fewer interruptions over time. Make the process agent live: it reads where people are interrupted,
how long they wait and what is asked again and again, and raises intents that would remove the cause.

## Context

- Interruption wait times and reassignments are already in PostgreSQL from M6.

## References

- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The process agent's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/process/system.md
- The ask-for-help skill: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/skills/ask-for-help/SKILL.md
