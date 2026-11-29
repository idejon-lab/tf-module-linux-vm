variable "name" {
  type        = string
  description = "Caller-selected resource name; never silently truncated."
  validation {
    condition     = length(var.name) >= 2 && length(var.name) <= 64 && can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]+$", var.name))
    error_message = "Use 2–64 letters, numbers, or hyphens, starting with a letter or number."
  }
}
variable "context" {
  type        = object({ resource_group_name = string, location = string, tags = map(string) })
  description = "Existing resource group placement and caller-owned tags."
  validation {
    condition     = try(var.context.tags.managed_by == "terraform" && length(var.context.tags.environment) > 0 && length(var.context.tags.repo) > 0, false)
    error_message = "Tags must include environment, managed_by=terraform, and repo."
  }
}
variable "network" {
  type        = object({ subnet_id = string, private_ip = string, public_ip_id = optional(string), ip_forwarding = optional(bool, false) })
  description = "Existing network attachment; public IP omitted by default."

}
variable "admin" {
  type        = object({ username = string, ssh_public_key = string })
  description = "SSH public key only; never a password or private key."

}
variable "image" {
  type        = object({ publisher = string, offer = string, sku = string, version = string })
  description = "Pinned Azure image compatible with the selected CPU architecture."
  validation {
    condition     = var.image.version != "latest" && length(var.image.version) > 0
    error_message = "Pin a concrete image version; latest is not reproducible."
  }
}
variable "size" {
  type        = string
  description = "Caller-selected VM SKU."

}
variable "os_disk_type" {
  type        = string
  description = "Managed OS disk SKU."
  validation {
    condition     = contains(["Standard_LRS", "StandardSSD_LRS", "Premium_LRS"], var.os_disk_type)
    error_message = "Use a supported managed OS disk type."
  }
}
variable "custom_data" {
  type        = string
  description = "Non-secret cloud-init; stored in Terraform state and Azure VM metadata."
  default     = null

}
variable "identity_ids" {
  type        = list(string)
  default     = []
  description = "Existing user-assigned identities. The default retains the original system-assigned identity only."
  validation {
    condition     = alltrue([for id in var.identity_ids : can(regex("(?i)/providers/Microsoft.ManagedIdentity/userAssignedIdentities/[^/]+$", id))])
    error_message = "Supply existing user-assigned managed identity ARM resource IDs."
  }
}
variable "system_assigned_identity_enabled" {
  type        = bool
  default     = true
  description = "Preserves the original default; set false when no new identity should be created."
}
