---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0058"
slug: dogfood-stage-b
title: Build ktiro with ktiro by running its own intents through its agents
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro-intents
  - bitwise-media-group/ktiro
dependsOn: ["0057", "0055", "0049", "0051", "0042", "0043"]
milestone: M5
tags: [dogfood]
classification:
  kind: feature
  reason: Switches ktiro's own work onto ktiro; it changes how work is done, not what ktiro does.
sizing: { turns: 100, contextFit: 0.45 }
outcome:
  - id: O1
    text: An intent for bitwise-media-group/ktiro is defined, planned, engineered and technically reviewed by ktiro's agents and merged by ktiro, with every record in ktiro-intents committed by ktiro's outbox.
    check: human
  - id: O2
    text: Every question and gate on that intent was answered by a commit to hil/ or with ktiro answer and ktiro gate, and no person pushed code to ktiro for it.
    check: human
  - id: O3
    text: ktiro lint is green on ktiro-intents after the run, including the plan, the hil/ records and every runs/ report.
    check: tests
  - id: O4
    text: The intent's runs/ reports record measured usage per phase from the usage sink beside the intent's sizing estimate.
    check: grader
---

# Build ktiro with ktiro by running its own intents through its agents

## Request

This is dogfood stage B. Point the bitwise-media-group Tenant at ktiro-intents and ktiro-agents, give its `policy.md`
real WIP limits and gate rules, and run a real ktiro intent end to end on ktiro: defining, planning, engineering and
technical review by ktiro's agents, questions and gates answered through `hil/` or the CLI, and the merge by ktiro.

Once this lands, ktiro builds ktiro, and each later milestone moves more of its own work onto itself.

## Context

- A person picks the first intent; a small one in a single repository keeps the first run cheap to debug.
- The value metric may still be undefined; the policy needs only the rules stage B exercises.

## Out of scope

- Using the UI instead of the CLI: stage C, after M6.

## References

- The placeholder policy.md of the intents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/intents/files/policy.md
- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
