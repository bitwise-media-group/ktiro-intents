---
apiVersion: ktiro.bitwisemedia.uk/v1alpha1
kind: Intent
id: "0038"
slug: deploy-tenant-agents
title: Deploy each tenant's ktiro-agents into its namespace with a signed skills bundle
product: ktiro
author: sub_01M8JBCDBDJV0YVYHETWN78B2R
repositories:
  - bitwise-media-group/ktiro
  - bitwise-media-group/ktiro-agents
dependsOn: ["0037"]
milestone: M4
tags: [agents, agent-runtime, supply-chain]
classification:
  kind: feature
  reason: Ships the agent definitions to the cluster for the first time; no behaviour changes for anything already running.
sizing: { turns: 150, contextFit: 0.55 }
outcome:
  - id: O1
    text: A repository rendered from the agents template builds skills/ into one OCI image in CI, signs it, and opens a change that replaces the digest in manifests/skills-bundle.yaml; a template golden covers the workflow.
    check: tests
  - id: O2
    text: The rendered ktiro-agents for bitwise-media-group, with a real skills digest and the gateway, tools and workspace endpoints this milestone settles, pass a server-side dry run on envtest with the pinned kagent CRDs.
    check: tests
  - id: O3
    text: Under envtest, a Tenant's agents repository is reconciled into that tenant's namespace and no other.
    check: tests
  - id: O4
    text: On the GKE dev cluster the nine agents in ktiro-tenant-bitwise-media-group report Ready, and no agent pod or ServiceAccount carries a Secret, key or cloud identity.
    check: human
---

# Deploy each tenant's ktiro-agents into its namespace with a signed skills bundle

## Request

The agents template already renders kagent Agents, AgentTemplates, the Harness and ModelConfigs for the nine agents, but
nothing builds their skills or puts them on a cluster. Make the skills build real, so `skills/` ships as one signed,
digest-pinned OCI image that kagent accepts, and have each Tenant's `spec.repositories.agents` reconciled into that
tenant's namespace.

Update the agents template's bitwise-media-group inputs to the service names and audiences ktiro's gateway uses, and
bring `bitwise-media-group/ktiro-agents` up to date with `ktiro template update`.

Once this lands, a change to a prompt or skill in ktiro-agents reaches the tenant's running agents through GitOps,
signed, with no one copying files.

## Context

- kagent accepts only digest-pinned OCI skill sources. `manifests/skills-bundle.yaml` is the one place the digest lives;
  the root kustomization copies it into every AgentTemplate.
- The example inputs note that the gateway, tools and workspace endpoints are shapes M4 settles; the skills digest is an
  all-zero placeholder until the first build.
- The workspace skill (fetching a pinned repository and uploading a changeset) comes from patchy's `patchy-workspace`;
  it lands with the workspace intent.
- ktiro-agents has no commits yet; its first push needs a person.

## Out of scope

- Changing what the agents do or say: the prompts change when the lifecycle drives them (M5).
- Multiple harnesses (codex): not needed for the claude-only agents template.

## References

- The bitwise-media-group inputs of the agents template: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/examples/bitwise-media-group.yaml
- The skills bundle manifest: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/manifests/skills-bundle.yaml.tmpl
- The agents template's Harness and ModelConfigs: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/templates/agents/files/manifests/runtime.yaml.tmpl
- ADR 0003, git is the source of truth for records: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0003-git-is-the-source-of-truth-for-records.md
- ADR 0007, templates as signed OCI artifacts: https://github.com/bitwise-media-group/ktiro/blob/b2a47109bf2b88ecef269b2410358c6255742c67/docs/adr/0007-templates-as-signed-oci-artifacts.md
- patchy's skill image build: https://github.com/bitwise-media-group/patchy/blob/0256e1426e5fa149100079982f7445aef7920f5a/hack/kagent-poc/scripts/build-skill.sh
