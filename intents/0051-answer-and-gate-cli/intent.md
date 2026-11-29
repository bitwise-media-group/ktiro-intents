---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0051"
slug: answer-and-gate-cli
title: Answer interruptions and decide gates with ktiro answer and ktiro gate
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
milestone: M5
tags: [cli, hil]
classification:
  kind: feature
  reason: New CLI commands that write records locally; the person still commits, so nothing is changed on anyone's behalf.
sizing: { turns: 60, contextFit: 0.3 }
outcome:
  - id: O1
    text: ktiro answer writes an answer that names only the interruption's current option labels or free text, and refuses an answered or withdrawn interruption.
    check: tests
  - id: O2
    text: ktiro gate records approved or changes-requested, with the deciding subject and an optional note, on an open gate, and refuses a decided one.
    check: tests
  - id: O3
    text: Every file either command writes passes ktiro lint and holds a subject id, never a name or email.
    check: tests
---

# Answer interruptions and decide gates with ktiro answer and ktiro gate

## Request

In dogfood stage B people answer questions and decide gates before any UI exists. Add `ktiro answer` and `ktiro gate`,
which write the answer or decision into the `hil/` file in a local checkout of the intents repository, validated against
the record's schema, ready for the person to commit.

## Context

- The commands sit beside `ktiro lint` and `ktiro new intent` in `cmd/ktiro`, and use the same `internal/records` types.

## Out of scope

- Answering through ktiro-server's API: M6.

## References

- The interruption record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/interruption.md
- The gate record: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/records/gate.md
- The ktiro new command: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/internal/cli/new.go
- ADR 0002, a Go backend in patchy's style: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0002-go-backend-in-patchys-style.md
