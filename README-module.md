<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0, < 2.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_linux_virtual_machine.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/linux_virtual_machine) | resource |
| [azurerm_network_interface.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_interface) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_admin"></a> [admin](#input\_admin) | SSH public key only; never a password or private key. | `object({ username = string, ssh_public_key = string })` | n/a | yes |
| <a name="input_context"></a> [context](#input\_context) | Existing resource group placement and caller-owned tags. | `object({ resource_group_name = string, location = string, tags = map(string) })` | n/a | yes |
| <a name="input_custom_data"></a> [custom\_data](#input\_custom\_data) | Non-secret cloud-init; stored in Terraform state and Azure VM metadata. | `string` | `null` | no |
| <a name="input_identity_ids"></a> [identity\_ids](#input\_identity\_ids) | Existing user-assigned identities. The default retains the original system-assigned identity only. | `list(string)` | `[]` | no |
| <a name="input_image"></a> [image](#input\_image) | Pinned Azure image compatible with the selected CPU architecture. | `object({ publisher = string, offer = string, sku = string, version = string })` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Caller-selected resource name; never silently truncated. | `string` | n/a | yes |
| <a name="input_network"></a> [network](#input\_network) | Existing network attachment; public IP omitted by default. | `object({ subnet_id = string, private_ip = string, public_ip_id = optional(string), ip_forwarding = optional(bool, false) })` | n/a | yes |
| <a name="input_os_disk_type"></a> [os\_disk\_type](#input\_os\_disk\_type) | Managed OS disk SKU. | `string` | n/a | yes |
| <a name="input_size"></a> [size](#input\_size) | Caller-selected VM SKU. | `string` | n/a | yes |
| <a name="input_system_assigned_identity_enabled"></a> [system\_assigned\_identity\_enabled](#input\_system\_assigned\_identity\_enabled) | Preserves the original default; set false when no new identity should be created. | `bool` | `true` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | n/a |
| <a name="output_name"></a> [name](#output\_name) | n/a |
| <a name="output_principal_id"></a> [principal\_id](#output\_principal\_id) | n/a |
| <a name="output_private_ip"></a> [private\_ip](#output\_private\_ip) | n/a |
<!-- END_TF_DOCS -->