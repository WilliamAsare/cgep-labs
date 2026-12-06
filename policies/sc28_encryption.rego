
package compliance.sc28

import rego.v1

# Check resources in planned_values.
deny contains msg if {
    some resource in input.planned_values.root_module.resources
    resource.type == "google_storage_bucket"
    not has_configuration_resource(resource.address)
    not has_cmek_values(resource)
    msg := sprintf(
        "[SC-28] %s: missing customer-managed encryption key. Remediation: add an encryption block referencing a Google KMS key.",
        [resource.address],
    )
}

# Check resources in Terraform configuration.
# This also handles keys whose final values are unknown during planning.
deny contains msg if {
    some resource in input.configuration.root_module.resources
    resource.type == "google_storage_bucket"
    not has_cmek_configuration(resource)
    msg := sprintf(
        "[SC-28] %s: missing customer-managed encryption key. Remediation: add an encryption block referencing a Google KMS key.",
        [resource.address],
    )
}

has_cmek_values(resource) if {
    some encryption in resource.values.encryption
    key := encryption.default_kms_key_name
    key != null
    key != ""
}

has_cmek_configuration(resource) if {
    some encryption in resource.expressions.encryption
    some ref in encryption.default_kms_key_name.references
    startswith(ref, "google_kms_crypto_key.")
}

has_configuration_resource(address) if {
    some resource in input.configuration.root_module.resources
    resource.address == address
    resource.type == "google_storage_bucket"
}