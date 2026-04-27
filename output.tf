// Defines an output variable named "resource_group_name."
// Retrieves and exposes the name of the Azure Resource Group obtained from the specified data block.
// Defines an output variable named "api_management_service_name."
// Retrieves and exposes the name of the Azure API Management service created in the script.
// These outputs can be valuable for referencing or displaying specific information after the Terraform deployment, such as the names of the resource group and API Management service.


output "resource_group_name" {
  value = "${data.azurerm_resource_group.test.name}"
}

output "api_management_service_name" {
  value = azurerm_api_management.api.name
}
