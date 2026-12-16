variable "healthcare_medtech_service_fhir_destinations" {
  description = <<EOT
Map of healthcare_medtech_service_fhir_destinations, attributes below
Required:
    - destination_fhir_mapping_json
    - destination_fhir_service_id
    - destination_identity_resolution_type
    - location
    - medtech_service_id
    - name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    destination_fhir_mapping_json        = string
    destination_fhir_service_id          = string
    destination_identity_resolution_type = string
    location                             = string
    medtech_service_id                   = string
    name                                 = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.healthcare_medtech_service_fhir_destinations : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{1,22}[0-9a-zA-Z]$", v.name))
      )
    ])
    error_message = "The service name must start with a letter or number.  The account name can contain letters, numbers, and dashes. The final character must be a letter or a number. The service name length must be from 3 to 24 characters."
  }
  validation {
    condition = alltrue([
      for k, v in var.healthcare_medtech_service_fhir_destinations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.medtech_service_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.healthcare_medtech_service_fhir_destinations : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.healthcare_medtech_service_fhir_destinations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.destination_fhir_service_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.healthcare_medtech_service_fhir_destinations : (
        contains(["Create", "Lookup"], v.destination_identity_resolution_type)
      )
    ])
    error_message = "must be one of: \"Create\", \"Lookup\""
  }
}

