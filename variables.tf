variable "storage_mover_job_definitions" {
  description = <<EOT
Map of storage_mover_job_definitions, attributes below
Required:
    - copy_mode
    - name
    - source_name
    - storage_mover_project_id
    - target_name
Optional:
    - agent_name
    - description
    - source_sub_path
    - target_sub_path
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    copy_mode                = string
    name                     = string
    source_name              = string
    storage_mover_project_id = string
    target_name              = string
    agent_name               = optional(string)
    description              = optional(string)
    source_sub_path          = optional(string)
    target_sub_path          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        can(regex("^[0-9a-zA-Z][-_0-9a-zA-Z]{0,63}$", v.name))
      )
    ])
    error_message = "The name must be between 1 and 64 characters in length, begin with a letter or number, and may contain letters, numbers, dashes and underscore."
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_mover_project_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        length(v.source_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        length(v.target_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        contains(["Additive", "Mirror"], v.copy_mode)
      )
    ])
    error_message = "must be one of: \"Additive\", \"Mirror\""
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        v.source_sub_path == null || (length(v.source_sub_path) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        v.target_sub_path == null || (length(v.target_sub_path) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        v.agent_name == null || (length(v.agent_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_mover_job_definitions : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

