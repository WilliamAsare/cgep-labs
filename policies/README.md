# GCP Compliance Policies

This directory contains three Open Policy Agent (OPA) Rego policies that evaluate Terraform plans against selected NIST SP 800-53 controls.

## 1. SC-28: Encryption at Rest

- **Policy file:** `sc28_encryption.rego`
- **Control:** SC-28
- **Framework:** NIST SP 800-53
- **Severity:** High
- **Requirement:** Every Google Cloud Storage bucket must use customer-managed encryption keys (CMEK).
- **Remediation:** Add an `encryption` block with `default_kms_key_name` referencing a Google Cloud KMS crypto key.

## 2. AC-3: Access Enforcement

- **Policy file:** `ac3_no_public.rego`
- **Control:** AC-3
- **Framework:** NIST SP 800-53
- **Severity:** Critical
- **Requirement:** Storage buckets must enforce uniform bucket-level access and public access prevention. Firewalls must not expose management ports 22 or 3389 to the public internet.
- **Remediation:** Set `uniform_bucket_level_access = true`, set `public_access_prevention = "enforced"`, and restrict firewall source ranges.

## 3. CM-6: Configuration Settings

- **Policy file:** `cm6_required_tags.rego`
- **Control:** CM-6
- **Framework:** NIST SP 800-53
- **Severity:** Medium
- **Requirement:** Every supported taggable resource must contain the required labels: `project`, `environment`, `managed_by`, and `compliance_scope`.
- **Remediation:** Add all four required labels to the resource.

## Testing

Run all policy unit tests from the repository root:

```bash
opa test -v policies/