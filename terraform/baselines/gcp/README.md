# Lab 5.4: GCP Security Services Baseline

## Overview

This baseline demonstrates GCP security controls using Terraform,
Workload Identity Federation (WIF), and Cloud Audit Logs.

Project: `cgep-grc-lab-2026`
Region: `us-central1`
GitHub repository: `WilliamAsare/cgep-labs`

## 1. Organization Policy

The Terraform configuration defines three preventive controls:

- `storage.uniformBucketLevelAccess`
- `iam.disableServiceAccountKeyCreation`
- `compute.requireOsLogin`

These controls are designed in code but not applied because this
project has no Google Cloud Organization above it.

The Terraform variable `enable_org_policy` is set to `false`.

## 2. Workload Identity Federation

A Workload Identity Pool and GitHub OIDC provider were created.

The provider trusts only:

`WilliamAsare/cgep-labs`

The GitHub Actions service account is:

`cgep-grc-gate-sa@cgep-grc-lab-2026.iam.gserviceaccount.com`

It has the project-level `roles/viewer` permission and the
`roles/iam.workloadIdentityUser` binding.

GitHub Actions uses short-lived credentials through OIDC.
No service-account JSON key is required.

## 3. Data Access Audit Logs

Data Access logs are off by default in GCP. They must be explicitly
enabled for the services whose activity needs to be audited.

This baseline enables the following log types for Cloud Storage:

- DATA_READ
- DATA_WRITE
- ADMIN_READ

Cloud KMS and IAM Data Access logs have not been enabled in this
baseline, to limit logging costs. They can be added when required.

Evidence: `evidence/lab-5-4/iam-policy.json`

## 4. Verification

The following resources were verified:

- Workload Identity Pool: ACTIVE
- GitHub OIDC provider: ACTIVE
- Service account exists
- Project Viewer permission confirmed
- Workload Identity User binding confirmed
- Cloud Storage audit configuration captured

Terraform apply completed successfully:
6 resources added, 0 changed, 0 destroyed.

## 5. Organization and Security Command Center limitations

Organization Policy enforcement and Security Command Center
organization-level findings were not configured because this project
does not belong to a Google Cloud Organization.

The preventive controls remain documented in Terraform as designed
controls, not applied controls.

## 6. GitHub Actions WIF workflow verification

The GitHub Actions workflow `gcp-wif-demo` was executed successfully.

- Workflow run: #2
- Branch: main
- Commit: cdd62ca
- Result: SUCCESS

The workflow successfully authenticated to Google Cloud using
Workload Identity Federation, configured the Google Cloud SDK,
and verified the active authentication and project configuration.

No service-account JSON key was used.

Evidence: `evidence/lab-5-4/wif-workflow-run.txt`
