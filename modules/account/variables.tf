locals {
  external_id = var.external_id == null || var.external_id == "" ? null : var.external_id
}

variable "role_name" {
  description = "Name of the IAM role."
  type        = string
  default     = "sweet-security-readonly"
}

variable "external_id" {
  description = "Optional. The external ID Sweet Security presents when it assumes the role. Enter the same value in Sweet. Empty string is treated as unset."
  type        = string
  default     = null

  validation {
    condition     = var.external_id == null || var.external_id == "" || (can(regex("^[\\w+=,.@:/-]{2,}$", var.external_id)) && try(length(var.external_id) <= 1224, false))
    error_message = "The external ID must be 2 to 1224 letters, digits or _+=,.@:/- (no spaces), or empty."
  }
}

variable "tags" {
  description = "Tags applied to all resources created by this module."
  type        = map(string)
  default     = {}
}
