# OSCAL Artifacts

## Component Definition

- File: `components/compliant-s3.json`
- Component: `compliant-s3`
- Terraform module: `terraform/primitives/compliant-s3`
- Description: Reusable AWS S3 configuration implementing encryption at rest,
  public access restrictions, server access logging, versioning, and compliance tags.

## Control Coverage

The component documents these NIST SP 800-53 Revision 5 controls:

- SC-28: Protection of Information at Rest
- AC-3: Access Enforcement
- AU-3: Content of Audit Records
- CM-6: Configuration Settings

## Profile

- File: `profiles/cge-p-minimum.json`
- Profile: `CGE-P minimum control selection`
- Catalog: NIST SP 800-53 Revision 5

## Evidence

The component's evidence links reference the signed Lab 4.4 bundle:

`s3://cgep-lab-grc-evidence-vault-b0851804/runs/47700228102/evidence-47700228102-235e2fe2f68204652a81832c97e9610c49166324.tar.gz`

Local validation evidence is stored in:

`evidence/lab-6-1/trestle-validate.txt`
