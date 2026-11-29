---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0043"
slug: agent-runtime-gate-gke
title: Pass the agent runtime decision record's ten criteria on GKE
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/patchy
dependsOn: ["0038", "0039", "0040", "0042"]
milestone: M4
tags: [agent-runtime, gate, gke]
classification:
  kind: feature
  reason: Proves the runtime against its decision record before ktiro depends on it; it adds evidence and scripts, not product behaviour.
sizing: { turns: 200, contextFit: 0.65 }
outcome:
  - id: O1
    text: "ktiro's criterion kit validates offline in mise run ci: its manifests against the pinned CRDs, and the workspace skill against ktiro's intake."
    check: tests
  - id: O2
    text: Criteria 1, 2, 4, 5, 6 and 7 pass on GKE against ktiro's runtime, each with its CHECK lines and evidence committed in ktiro.
    check: human
  - id: O3
    text: Criteria 3, 8, 9 and 10 pass on GKE, or each failure is recorded as a gap that a person accepted, with the reason.
    check: human
  - id: O4
    text: ktiro's agent runtime decision record gives the GKE result of every criterion with links to its evidence, and patchy's decision record points at ktiro's ADR 0001 for Phase 2.
    check: grader
---

# Pass the agent runtime decision record's ten criteria on GKE

## Request

ADR 0001 keeps the decision record's gate: M4 must pass its ten criteria on GKE before ktiro relies on kagent. Port
patchy's criterion scripts (the actor, gateway and cluster checks, the session driver, the usage report and the identity
probe) into ktiro under ktiro's names and audiences, run them on the GKE dev cluster against ktiro's runtime, and record
the evidence and results in ktiro's own decision record.

Once this lands, ktiro has evidence on GKE that agents hold no credential, that every token is checked, that cost is
measured, that one Session survives a day's suspend, and that files move only through the workspace.

## Context

- If criterion 1, 2, 4, 5, 6 or 7 fails, the decision record says to reject kagent. ADR 0001 leaves what ktiro does then
  to this intent: raise a `new-adr` interruption rather than choosing alone.
- patchy already holds partial GKE evidence from its own PoC run (criteria 1, 8 and 10, and a failed first run) under
  patchy's names; re-run every criterion on ktiro's runtime rather than reusing it.
- Criterion 6 needs a 24-hour wait between turns. Criterion 2's throttling and 5xx case (agentgateway#3818) needs a
  deliberately broken route or a lowered quota mid-turn.
- ADR 0001's follow-ups include pointing patchy's decision record at it; that one-line change in patchy rides here.

## Out of scope

- EKS and Bedrock: M8.
- Fixing a failed criterion by changing the decision: that needs a person and an ADR.

## References

- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- patchy's kagent proof-of-concept runbook: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/README.md
- patchy's committed GKE evidence: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/evidence/gke/c10-checks.txt
- The PoC's actor check: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/scripts/check-actor.sh
- The PoC's gateway check: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/scripts/check-gateway.sh
- ADR 0001, ktiro replaces patchy: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0001-ktiro-replaces-patchy.md
