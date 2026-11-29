---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0077"
slug: security-intent-flow
title: Investigate and remediate findings in the security intent flow
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-agents
dependsOn: ["0075"]
milestone: M8
tags: [security, agents]
classification:
  kind: feature
  reason: Moves patchy's investigation and remediation into the lifecycle; every fix still passes the plan and review gates.
sizing: { turns: 170, contextFit: 0.6 }
outcome:
  - id: O1
    text: A security intent's defining phase runs the security agent's investigation, which records a verdict of confirmed, false positive or needs a person in runs/defining.md.
    check: tests
  - id: O2
    text: A false-positive verdict closes an intent only after a person accepts it at intent-accepted.
    check: human
  - id: O3
    text: A confirmed finding is fixed through the normal plan, engineering and review phases, and the engineering run report names the changeset digest it delivered.
    check: tests
  - id: O4
    text: patchy's investigation and remediation prompts and their fixtures are ported into the security agent and its skills, and pass the agents template's tests.
    check: tests
---

# Investigate and remediate findings in the security intent flow

## Request

Investigation and remediation become the security intent's phases: the security agent investigates in defining, and a
confirmed finding is fixed through planning, engineering and review like any intent.

## Context

- The decision record accepts that read-only investigation becomes a prompt instruction; the boundary is the missing
  credential and restricted egress, and anything written leaves only as a changeset.

## Out of scope

- Migrating patchy's open findings: its own intent.

## References

- patchy's investigation prompt: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/prompts/investigate.md
- patchy's remediation prompt: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/prompts/remediate.md
- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- The security agent's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/security/system.md
