// This Fetches details about an existing Azure Resource Group with a specified name.
// Replace the <resource-group-name> with the name of your resource group
data "azurerm_resource_group" "test" {
  name     = "<resource-group-name>"
}

// Generates a random string of length 13 for creating a unique name for the Azure API Management service.
resource "random_string" "azurerm_api_management_name" {
  length  = 13
  lower   = true
  numeric = false
  special = false
  upper   = false
}

// Here Creates an Azure API Management service with the following configurations:
//      Name: Combines a static prefix "apiservice" with the randomly generated string.
//      Location: Inherits the location from the specified resource group.
//      Resource Group: Inherits the name from the specified resource group.
//      Publisher Email: Provided as a variable (var.publisher_email).
//      Publisher Name: Provided as a variable (var.publisher_name).
//      SKU Name: Set the SKU to Consumption tier.

resource "azurerm_api_management" "api" {
  name                = "apiservice${random_string.azurerm_api_management_name.result}"
  location            = "${data.azurerm_resource_group.test.location}"
  resource_group_name = "${data.azurerm_resource_group.test.name}"
  publisher_email     = var.publisher_email
  publisher_name      = var.publisher_name
  sku_name = "Consumption_0" # Set SKU to Consumption tier
}
