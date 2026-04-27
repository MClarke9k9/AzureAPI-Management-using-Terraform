# This script defines several input variables for configuring an Azure API Management service:

# Resource Group Location:
#       Variable: resource_group_location
#       Type: String
#       Default: "eastus"
#       Description: Specifies the location for all resources.

# Publisher Email:
#       Variable: publisher_email
#       Type: String
#       Default: "test@somecompany.com"
#       Description: Email address of the owner of the API Management service.
#       Validation: Must contain at least one character.

# Publisher Name:
#       Variable: publisher_name
#       Type: String
#       Default: "publisher"
#       Description: Name of the owner of the API Management service.
#       Validation: Must contain at least one character.

# These variables provide customization options for deploying and configuring an API Management service in Azure.

variable "resource_group_location" {
  type        = string
  default     = "eastus"
  description = "Location for all resources."
}

variable "publisher_email" {
  default     = "test@somecompany.com"
  description = "The email address of the owner of the service"
  type        = string
  validation {
    condition     = length(var.publisher_email) > 0
    error_message = "The publisher_email must contain at least one character."
  }
}

variable "publisher_name" {
  default     = "publisher"
  description = "The name of the owner of the service"
  type        = string
  validation {
    condition     = length(var.publisher_name) > 0
    error_message = "The publisher_name must contain at least one character."
  }
}

