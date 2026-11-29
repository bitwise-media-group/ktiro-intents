---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0047"
slug: seal-conversations
title: Seal resolved conversations and session transcripts into the tenant archive
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0044", "0046", "0039"]
milestone: M4
tags: [archive, hil, compliance]
classification:
  kind: feature
  reason: Moves resolved conversations into immutable storage or deletes them per the tenant's choice; the deletion path makes ordering correctness important.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: For a retained tenant, resolving an interruption writes conversation.jsonl.gz and then manifest.json under <tenant>/<intent>/hil/<NNN>/, and the decision's outbox entry carries a conversation pointer whose digest is the manifest's sha256.
    check: tests
  - id: O2
    text: Live rows are deleted only after that outbox entry is sent, and a crash between the archive write and the deletion converges on retry without writing a different object.
    check: tests
  - id: O3
    text: For a tenant without retention nothing is archived, the record carries no conversation pointer, and the live rows are deleted once the decision's commit lands.
    check: tests
  - id: O4
    text: For a retained tenant, a finished Session's transcript is archived under <tenant>/<intent>/sessions/<id>/ with its manifest written last.
    check: tests
---

# Seal resolved conversations and session transcripts into the tenant archive

## Request

When an interruption resolves, its conversation either becomes a sealed, tamper-evident archive or disappears, by the
tenant's archive setting (ADR 0008). Seal it once into the tenant's archive, add the `{archive, digest}` pointer to the
record in the same commit as the decision, and only then delete the live rows. Agent session transcripts follow the same
setting under `sessions/<id>/`.

Once this lands, a retained tenant can prove what was said around each decision, and a tenant without retention keeps no
conversation anywhere once the decision lands.

## Context

- Conversation lines carry ciphertext, never plaintext, so archived messages stay erasable by shredding.
- ADR 0008 does not say how session transcripts are protected at rest; if the plan cannot follow the conversations'
  per-subject encryption, raise an interruption rather than archiving plaintext.
- The `conversation` pointer is already an optional field of the interruption and gate schemas.

## Out of scope

- Reading archived conversations back in the UI: not planned in this roadmap.

## References

- ADR 0008, HIL conversations in a compliance-hold archive: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0008-hil-conversations-in-a-compliance-hold-archive.md
- patchy's internal/archive: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/archive/doc.go
- patchy's run archive: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/internal/runarchive/runarchive.go
- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
