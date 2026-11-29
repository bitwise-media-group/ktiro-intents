---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0056"
slug: records-tools
title: Give agents records, lease and changeset tools on ktiro's tools server
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0041", "0050"]
milestone: M5
tags: [mcp, records]
classification:
  kind: feature
  reason: Extends the tools server with writes to records, all through lint and the outbox; no new credential reaches agents.
sizing: { turns: 130, contextFit: 0.5 }
outcome:
  - id: O1
    text: A record an agent submits is linted with internal/records and either queued in the outbox whole or refused with the lint findings, never weakened or written in part.
    check: tests
  - id: O2
    text: "An agent can submit records only for its own session's intent, and only the files its role writes: the definer intent.md (never importance), the planner plan.md, and each phase agent its runs/ report."
    check: tests
  - id: O3
    text: An agent can renew its intent's WIP lease and attach an uploaded changeset's digest to a slice of the plan.
    check: tests
---

# Give agents records, lease and changeset tools on ktiro's tools server

## Request

The definer, planner and engineering prompts already say they submit their work through ktiro's records tools. Add those
tools to the `ktiro` MCP server: read an intent's records, submit `intent.md`, `plan.md` or a `runs/` report, renew a
WIP lease, and attach a changeset to a slice.

Once this lands, every record an agent produces reaches git only after lint passes, and only for the intent it was
given.

## Context

- The definer's prompt says: if lint refuses the record, fix the record; never weaken it to pass.

## Out of scope

- Tools for the operations, knowledge and process agents: M7 and M8.

## References

- The definer's prompt: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/agents/definer/system.md
- The intent-writing skill: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/skills/intent-writing/SKILL.md
- The agents template's tools and workspace egress: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/manifests/tools.yaml.tmpl
- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
