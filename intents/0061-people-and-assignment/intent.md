---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0061"
slug: people-and-assignment
title: Keep people's profiles encrypted and route questions to the right person
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0060", "0049"]
milestone: M6
tags: [people, hil]
classification:
  kind: feature
  reason: New personal data and assignment rules; the profile is encrypted per subject and nothing is answered on anyone's behalf.
sizing: { turns: 140, contextFit: 0.5 }
outcome:
  - id: O1
    text: A person's profile (skills, interests, availability and email) is stored only as ciphertext under their DEK, and reading it after a shred fails.
    check: tests
  - id: O2
    text: Each open interruption or gate is assigned to a suitable person for one of the reasons the interruption record lists (author, skill, interest, stretch, owner), and every assignment is recorded in PostgreSQL, never in git.
    check: tests
  - id: O3
    text: An unanswered interruption moves to the next suitable person after policy.md's reassignment period and keeps cycling, and no answer is ever recorded on anyone's behalf.
    check: tests
---

# Keep people's profiles encrypted and route questions to the right person

## Request

Questions should reach the person best placed to answer them. Let people describe themselves (skills, interests,
availability), store that profile encrypted under their DEK, and assign each open interruption and gate to a suitable
person, reassigning it on the tenant's cadence until someone answers.

Once this lands, an agent's question goes to someone who can answer it, and waiting is measured and bounded.

## Context

- Assignment, reassignment, notifications and wait time are runtime state and live in PostgreSQL (the interruption
  record's What is not here).

## Out of scope

- Email or chat notifications outside ktiro: not planned in this roadmap.

## References

- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- ADR 0004, PostgreSQL for runtime state: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0004-postgresql-runtime-state-minimal-crds.md
- ADR 0006, application-level envelope encryption: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0006-application-level-envelope-encryption.md
- The placeholder policy.md of the intents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/intents/files/policy.md
