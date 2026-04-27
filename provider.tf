// In this provider.tf file It specifies that the version of Terraform required to run this script should be 0.12 or newer.
// Declares the use of the Azure Terraform provider from HashiCorp, with version 3.0 or newer.
// The Azure provider allows Terraform to interact with Azure services.
// Declares the use of the Random Terraform provider from HashiCorp, with version 3.0 or newer.
// The Random provider is used to generate random values, such as random strings or passwords.
// Specifies the Azure provider block with an empty features block. This is where you can enable specific features if needed.

terraform {
  required_version = ">=1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~>3.0"
    }
  }
}
provider "azurerm" {
  features {}
 skip_provider_registration = "true"
}

