variable "appconfig_hosted_configuration_versions" {
  description = <<EOT
Map of appconfig_hosted_configuration_versions, attributes below
Required:
    - application_id
    - configuration_profile_id
    - content
    - content_type
Optional:
    - description
    - region
    - version_label
EOT

  type = map(object({
    application_id           = string
    configuration_profile_id = string
    content                  = string
    content_type             = string
    description              = optional(string)
    region                   = optional(string)
    version_label            = optional(string)
  }))
  validation {
    condition = alltrue([
      for k, v in var.appconfig_hosted_configuration_versions : (
        can(regex("[0-9a-z]{4,7}", v.configuration_profile_id))
      )
    ])
    error_message = "must match [0-9a-z]{4,7}"
  }
  validation {
    condition = alltrue([
      for k, v in var.appconfig_hosted_configuration_versions : (
        v.version_label == null || ((length(v.version_label) >= 1 && length(v.version_label) <= 64) && (can(regex("[^0-9]", v.version_label))))
      )
    ])
    error_message = "all of: must be between 1 and 64 characters; must contain at least one non-numeric character"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

