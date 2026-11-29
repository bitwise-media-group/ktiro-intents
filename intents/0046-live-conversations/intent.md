---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0046"
slug: live-conversations
title: Hold live HIL conversations in PostgreSQL, encrypted per subject
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
dependsOn: ["0041"]
milestone: M4
tags: [hil, conversation, crypto]
classification:
  kind: feature
  reason: New store of personal data, designed so erasure works per person; no conversations exist yet.
sizing: { turns: 130, contextFit: 0.5 }
outcome:
  - id: O1
    text: A person's message is stored only as ciphertext under their DEK with associated data tenant_id|subject_id|messages|body|<message id>, and the ciphertext moved to another row fails to decrypt.
    check: tests
  - id: O2
    text: An agent reply is encrypted under the DEK of the person whose message it answers, and a reply that names no person in the conversation is refused.
    check: tests
  - id: O3
    text: After a person is shredded, their messages and the replies to them no longer decrypt, while the other people's messages in the same conversation still do.
    check: tests
  - id: O4
    text: Agents read and reply through ktiro's tools only in conversations of their own session's intent.
    check: tests
---

# Hold live HIL conversations in PostgreSQL, encrypted per subject

## Request

A person can ask back instead of answering. That back and forth can be long and personal, so it never enters git (ADR
0008). Add `conversations` and `messages` tables, with each message body encrypted under a subject's DEK, and give
agents tools to read and reply in the conversation of an open interruption.

Once this lands, an agent and a person can talk an interruption through, and erasing the person erases what they said,
including an agent's restatement of it.

## Context

- An agent's reply is encrypted under the DEK of the person it answers, because replies often restate what the person
  said. The reply's author must pick that person.
- Gates have conversations too; they reuse these tables when gates arrive in M5.

## Out of scope

- Sealing a resolved conversation into the archive: the seal intent.
- People posting and the UI streaming the conversation: M6.

## References

- ADR 0008, HIL conversations in a compliance-hold archive: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0008-hil-conversations-in-a-compliance-hold-archive.md
- ADR 0006, application-level envelope encryption: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0006-application-level-envelope-encryption.md
- internal/crypto: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/crypto/doc.go
- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
