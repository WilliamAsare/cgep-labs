# Lab 5.2: AWS Security Services Baseline

## Overview

This baseline configures AWS-native security services to provide
continuous monitoring and machine-readable compliance evidence.

Region: us-east-1

## Services and NIST 800-53 Control Mapping

| AWS Service | NIST Control | Implementation |
|---|---|---|
| AWS CloudTrail | AU-2 | Records account management events |
| AWS CloudTrail | AU-12 | Generates audit records across AWS Regions |
| AWS CloudTrail | AU-10 | Log file validation supports audit integrity |
| AWS Security Hub | RA-5 | Centralizes security assessment findings |
| AWS Security Hub | SI-4 | Supports continuous security monitoring |
| AWS Config | CM-2 | Records resource configuration history |
| AWS Config | CM-6 | Supports configuration settings monitoring |
| AWS Config | CM-8 | Maintains resource configuration inventory |

## Terraform Resources

- Multi-region CloudTrail management trail
- Encrypted S3 bucket for CloudTrail logs
- S3 public access block
- CloudTrail log file validation
- Security Hub account
- NIST SP 800-53 Revision 5 subscription
- AWS Foundational Security Best Practices subscription

## AWS Config

AWS Config is enabled separately in us-east-1.

- Recorder: default
- Recording frequency: Daily
- Recording scope: PAID
- Resource coverage: All supported resource types

AWS Config is optional in the lab. Its ongoing recording charges
should be reviewed during cleanup.

## Verification Results

- CloudTrail logging: ENABLED
- Security Hub: ENABLED
- NIST SP 800-53 Revision 5: READY
- AWS Foundational Security Best Practices: PENDING
- CIS AWS Foundations Benchmark: PENDING (additional subscription)

The Security Hub standards statuses reflect the observed AWS account
state on December 7, 2026. FSBP and CIS control evaluations were
still processing at the time of verification.

## Evidence

Security Hub findings are captured in:

`evidence/lab-5-2/security-hub-findings.json`

This JSON file contains findings retrieved from AWS Security Hub
in us-east-1.

## Cost and Cleanup

Security Hub standards and AWS Config recording can incur ongoing
charges. CloudTrail management events are free under the lab
configuration.

After evidence capture and Git submission, review the deployed
resources and clean up services that are no longer required.
