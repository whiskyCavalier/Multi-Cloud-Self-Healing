Multi-Cloud Self-Healing Playbook
--------------------------------
This package contains a ready-to-run Ansible-based self-healing playbook (templates),
a Rundeck job XML for importing into Rundeck, a StackStorm pack scaffold, a PagerDuty
Runbook Automation script example, and a simulated dry-run output log.

IMPORTANT: This is a template. Before running in production:
  - Install Ansible and collections: amazon.aws, azure.azcollection, google.cloud, community.kubernetes
  - Provision appropriate cloud credentials (IAM, SP, service account) on the control host.
  - Configure kubeconfig for Kubernetes clusters.
  - Update vars.yml with real endpoints and secrets management references.
