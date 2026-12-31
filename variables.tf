variable "workload" {
  description = "Short workload or application name used in CAF naming (sql-<workload>-<environment>[-<location_short>][-<instance>])."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.workload))) && !strcontains(var.workload, "--")
    error_message = "workload must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "environment" {
  description = "Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$", lower(var.environment))) && !strcontains(var.environment, "--")
    error_message = "environment must contain only alphanumeric characters and single hyphens, and cannot start or end with a hyphen."
  }
}

variable "location_short" {
  description = "Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter."
  type        = string
  default     = null

  validation {
    condition     = var.location_short == null ? true : can(regex("^[a-z0-9]{2,8}$", lower(var.location_short)))
    error_message = "location_short must be 2 to 8 alphanumeric characters (e.g., eus, eus2, weu)."
  }
}

variable "instance" {
  description = "Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01)."
  type        = string
  default     = null

  validation {
    condition     = var.instance == null ? true : can(regex("^[a-z0-9]{1,6}$", lower(var.instance)))
    error_message = "instance must be 1 to 6 alphanumeric characters (e.g., 001)."
  }
}

variable "name_override" {
  description = "Explicit resource name. Retain the sql- prefix."
  type        = string
  default     = null
  validation {
    condition     = length(var.name_override == null ? local.generated_name : var.name_override) <= 60 && can(regex("^sql-[a-z0-9]+(-[a-z0-9]+)*$", var.name_override == null ? local.generated_name : lower(var.name_override)))
    error_message = "Use an sql- name of at most 60 characters with alphanumeric segments and single hyphens."
  }
}

variable "resource_group_name" {
  description = "Existing resource group that owns the resource."
  type        = string
  nullable    = false
}

variable "location" {
  description = "Azure region for the resource."
  type        = string
  nullable    = false
}

variable "enable_default_tags" {
  description = "When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Map of resource tags to apply to the resources. Overrides default tags on matching keys."
  type        = map(string)
  default     = {}
}

variable "entra_administrator" {
  description = "Entra user or group administering SQL. Prefer a group."
  type        = object({ login_username = string, object_id = string, tenant_id = optional(string) })
  nullable    = false
  validation {
    condition     = try(trimspace(var.entra_administrator.login_username) != "" && can(regex("(?i)^[a-f0-9]{8}(-[a-f0-9]{4}){3}-[a-f0-9]{12}$", var.entra_administrator.object_id)), false)
    error_message = "Specify an administrator name and Entra object GUID."
  }
}

variable "private_endpoint_enabled" {
  description = "Create a private endpoint and its private DNS zone group."
  type        = bool
  default     = false
  nullable    = false
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID for the private endpoint. Required when enabled."
  type        = string
  default     = null
  validation {
    condition     = !var.private_endpoint_enabled || try(trimspace(var.private_endpoint_subnet_id) != "", false)
    error_message = "Provide private_endpoint_subnet_id when enabling the private endpoint."
  }
}

variable "private_dns_zone_ids" {
  description = "Private DNS zone IDs for the endpoint. Supply at least one when enabled."
  type        = list(string)
  default     = []
  nullable    = false
  validation {
    condition = !var.private_endpoint_enabled || (
      length(var.private_dns_zone_ids) > 0 &&
      alltrue([for id in var.private_dns_zone_ids : try(trimspace(id) != "", false)])
    )
    error_message = "Provide nonempty private_dns_zone_ids when enabling the private endpoint."
  }
}

variable "monitoring" {
  description = "Optional administrative activity alerts for this server."
  type = object({
    enabled          = optional(bool, true)
    action_group_ids = optional(list(string), [])
    activity_alerts = optional(map(object({
      operation_name   = string
      enabled          = optional(bool, true)
      status           = optional(string)
      action_group_ids = optional(list(string))
    })), {})
  })
  default  = {}
  nullable = false
}
