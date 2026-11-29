variable "subscription_id" {
  type        = string
  description = "Disposable test subscription ID."

}
variable "location" {
  type        = string
  description = "Azure test region."

}
variable "name" {
  type        = string
  description = "Unique example prefix."

}
variable "identity_ids" {
  type        = list(string)
  default     = []
  description = "Optional existing UAMIs to attach without creating an identity."
}
