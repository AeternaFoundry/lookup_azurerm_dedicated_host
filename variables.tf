variable "dedicated_host_lookup" {
  description = <<EOT
Map of dedicated_host_lookup, attributes below
Required:
    - dedicated_host_group_name
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    dedicated_host_group_name = string
    name                      = string
    resource_group_name       = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dedicated_host_lookup : (
        can(regex("^[^_\\W][\\w-.]{0,78}[\\w]$", v.name))
      )
    ])
    error_message = "must match ^[^_\\W][\\w-.]{0,78}[\\w]$"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_host_lookup : (
        can(regex("^[^_\\W][\\w-.]{0,78}[\\w]$", v.dedicated_host_group_name))
      )
    ])
    error_message = "must match ^[^_\\W][\\w-.]{0,78}[\\w]$"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_host_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_host_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_host_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.dedicated_host_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

