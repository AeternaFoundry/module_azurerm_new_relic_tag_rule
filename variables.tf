variable "new_relic_tag_rules" {
  description = <<EOT
Map of new_relic_tag_rules, attributes below
Required:
    - monitor_id
Optional:
    - activity_log_enabled
    - azure_active_directory_log_enabled
    - metric_enabled
    - subscription_log_enabled
    - log_tag_filter (block):
        - action (required)
        - name (required)
        - value (required)
    - metric_tag_filter (block):
        - action (required)
        - name (required)
        - value (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    monitor_id                         = string
    activity_log_enabled               = optional(bool)
    azure_active_directory_log_enabled = optional(bool)
    metric_enabled                     = optional(bool)
    subscription_log_enabled           = optional(bool)
    log_tag_filter = optional(list(object({
      action = string
      name   = string
      value  = string
    })))
    metric_tag_filter = optional(list(object({
      action = string
      name   = string
      value  = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.new_relic_tag_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.monitor_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.new_relic_tag_rules : (
        v.log_tag_filter == null || alltrue([for item in v.log_tag_filter : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.new_relic_tag_rules : (
        v.log_tag_filter == null || alltrue([for item in v.log_tag_filter : (contains(["Exclude", "Include"], item.action))])
      )
    ])
    error_message = "must be one of: \"Exclude\", \"Include\""
  }
  validation {
    condition = alltrue([
      for k, v in var.new_relic_tag_rules : (
        v.metric_tag_filter == null || alltrue([for item in v.metric_tag_filter : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.new_relic_tag_rules : (
        v.metric_tag_filter == null || alltrue([for item in v.metric_tag_filter : (contains(["Exclude", "Include"], item.action))])
      )
    ])
    error_message = "must be one of: \"Exclude\", \"Include\""
  }
}

