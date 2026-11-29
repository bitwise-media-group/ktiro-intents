---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0057"
slug: phase-runs
title: Run defining, planning, engineering and technical review on ktiro's agents
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-agents
dependsOn: ["0053", "0056", "0054", "0038"]
milestone: M5
tags: [lifecycle, agents]
classification:
  kind: feature
  reason: Connects the lifecycle to the agents for the first time; every change still passes a gate or policy rule.
sizing: { turns: 180, contextFit: 0.65 }
outcome:
  - id: O1
    text: Pulling an intent into a phase sends the orchestrator exactly one phase message in the intent's Session, and the phase completes only when its runs/<phase>.md is committed.
    check: tests
  - id: O2
    text: runs/technical.md carries the review, security and outcome verdicts by outcome id, and a failing verdict returns the intent to engineering.
    check: tests
  - id: O3
    text: The rendered agents name only tools that ktiro's tools server provides, which a test of the agents template enforces.
    check: tests
  - id: O4
    text: On the dev cluster, a small intent against a scratch repository goes from defining through technical review on ktiro's agents, with every record committed by ktiro.
    check: human
---

# Run defining, planning, engineering and technical review on ktiro's agents

## Request

Make the orchestrator, definer, planner, engineering, review and security agents live. When the lifecycle pulls an
intent into a phase, ktiro-controller sends the orchestrator that phase's turn in the intent's Session; the orchestrator
works through its sub-agents and the tools, and the phase ends when its run report is committed. Adjust the agents
template's prompts and skills to what the tools actually provide, and update ktiro-agents from it.

Once this lands, an intent can be defined, planned, engineered and technically reviewed by ktiro's agents, with people
only at the gates and interruptions.

## Context

- The prompts and skills were written in M1 ahead of the tools; expect them to change once agents call real tools.

## Out of scope

- Business review, delivery and operate: M7.
- The operations, knowledge and process agents: M7 and M8.

## References

- The orchestrator's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/orchestrator/system.md
- The engineering agent's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/engineering/system.md
- The review agent's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/review/system.md
- The prototype's lifecycle transitions: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/ui/src/store.ts
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
