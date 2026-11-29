---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0035"
slug: ktiro-agentgateway
title: Run ktiro's agentgateway as the only holder of provider credentials
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro-app-manifests
dependsOn: ["0034"]
milestone: M4
tags: [agent-runtime, gateway]
classification:
  kind: feature
  reason: Builds the credential boundary for a runtime that does not run yet, so nothing is exposed today; the change is security-sensitive and needs security review.
sizing: { turns: 160, contextFit: 0.55 }
outcome:
  - id: O1
    text: The agent-gateway manifests are dry-run created on an envtest kube-apiserver loaded with the pinned Gateway API, agentgateway and kagent CRDs, and the negative cases patchy's manifest tests prove (actorJwt on a signed backend, a credential on a wildcard origin, a frontend policy on a route) are rejected.
    check: tests
  - id: O2
    text: "Provider credentials exist only in the ktiro-gateway namespace: the Anthropic key is a Secret there, and terraform test in ktiro-app-manifests' modules/google proves the Vertex identity is bound to the ktiro-llm ServiceAccount and nothing else."
    check: tests
  - id: O3
    text: The cost catalog prices every model the agents template's ModelConfigs can name on Anthropic and Vertex, and a test fails when one is unpriced.
    check: tests
  - id: O4
    text: agentgateway keeps verifying actorJwts against Substrate's JWKS after Substrate's CA rotates, with no manual step.
    check: tests
---

# Run ktiro's agentgateway as the only holder of provider credentials

## Request

Agents must never hold a credential. Add an agent-gateway component to ktiro-app-manifests' `manifests/`, in a
`ktiro-gateway` namespace, with the three origins the agents template already points at: `ktiro-llm` for model traffic,
`ktiro-tools` for ktiro's MCP server and `ktiro-workspace` for source artifacts and changesets.

`ktiro-llm` holds every provider credential: an Anthropic API key, and Vertex through Workload Identity on GKE. It
verifies the per-session actorJwt against Substrate's JWKS, refuses Anthropic's server-side tools, prices each request
from a cost catalog, and writes one OTLP access-log record per request with the actor, the model, the token counts and
`llm.cost`, sent to the usage sink. `ktiro-tools` and `ktiro-workspace` verify their own audiences and forward to
ktiro's services with the actor's identity in headers and the token removed.

Once this lands, a kagent ModelConfig that names only the gateway's URL and an audience can reach a model, and nothing
in a tenant namespace can.

## Context

- Port from patchy's PoC: two Gateways there (`patchy-llm`, `patchy-intake`) become three here, because the agents
  template gives tools and workspace their own origins and audiences. Each audience is `<gateway>.<tenant>` (for example
  `ktiro-llm.bitwise-media-group`); the per-tenant entries are added by the Tenant reconciler, so this component needs
  only the shape and one test tenant.
- Plain HTTP between the actor side and the gateways is deliberate: kagent's claude and codex compilers reject
  ModelConfig TLS settings. The gateway-to-provider legs are TLS.
- Finding 4 of the decision record: agentgateway trusts CAs from ConfigMaps while Substrate publishes its CA as a
  ClusterTrustBundle. The PoC copies it once in `setup.sh`; production needs a sync that survives rotation.
- The Vertex service account and its Workload Identity binding belong in ktiro-app-manifests' `modules/google`,
  beside the KMS keys.
- ADR 0010 moves ktiro's deployment to ktiro-app-manifests, so the component, its tests and its terraform live there
  beside the agentgateway release they configure.

## Out of scope

- Bedrock, IRSA and Pod Identity: M8, with EKS.
- The usage sink itself, and ktiro's tools and workspace services behind the gateways: their own intents.
- OpenAI, Azure OpenAI and Foundry backends, unless the gate intent decides criterion 3 needs them.

## References

- patchy's agent runtime decision record: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/docs/concepts/agent-runtime.md
- patchy's kagent proof-of-concept runbook: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/README.md
- The PoC's agentgateway policies: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/manifests/base/agentgateway/policies.yaml
- The PoC's cost catalog: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/manifests/base/agentgateway/catalog.yaml
- The PoC's manifest tests: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/manifesttest/manifest_test.go
- The bitwise-media-group inputs of the agents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/examples/bitwise-media-group.yaml
- The agents template's Harness and ModelConfigs: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/manifests/runtime.yaml.tmpl
- ADR 0005, multi-tenancy from day one: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0005-multi-tenancy-from-day-one.md
- ADR 0010, ktiro ships as an application image: https://github.com/bitwise-media-group/ktiro/blob/main/docs/adr/0010-ktiro-ships-as-an-application-image.md
