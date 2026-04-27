# Azure API Management using Terraform
<img width="1175" height="692" alt="AzureAPI" src="https://github.com/user-attachments/assets/04858c35-81ea-446c-862e-813971a91f45" />

## Overview

This project uses Terraform to deploy an Azure API Management (APIM) service in :contentReference[oaicite:1]{index=1}.

It demonstrates how to use Infrastructure as Code (IaC) to automate API Management deployment while using an existing Azure Resource Group.

## Features

- Deploy Azure API Management Service
- Generate unique API Management service names
- Use Terraform variables for customization
- Output deployed resource details
- Automate SSH key generation

---

## Project Structure

```text
AzureAPI-Management-using-Terraform/
├── main.tf
├── provider.tf
├── variables.tf
├── output.tf
├── ssh.tf
└── README.md
```

---

## Prerequisites

Before starting, make sure you have:

- Azure Subscription
- Terraform installed
- Azure CLI installed
- Existing Azure Resource Group

---

## Authenticate to Azure

Login to Azure:

```bash
az login
```

Verify subscription:

```bash
az account show
```

---

## Files Breakdown

### provider.tf

Configures Terraform and required providers.

Includes:

- AzureRM Provider
- Random Provider

Purpose:

- Connect Terraform to Azure
- Generate random resource names

---

### main.tf

Main deployment file.

Creates:

- Existing Resource Group lookup
- Random string generator
- Azure API Management service

Configuration includes:

- Consumption SKU
- Publisher name
- Publisher email

---

### variables.tf

Defines customizable variables:

| Variable | Description |
|---|---|
| resource_group_location | Azure region |
| publisher_email | API Management owner email |
| publisher_name | API Management owner name |

---

### output.tf

Displays:

- Resource Group Name
- API Management Service Name

Use:

```bash
terraform output
```

---

### ssh.tf

Generates:

- SSH key name
- Public/private SSH key pair

Useful for future VM integrations.

---

## Required Changes

Before deployment, update:

### Resource Group Name

In `main.tf`:

Replace:

```hcl
<resource-group-name>
```

With:

```hcl
myResourceGroup
```

---

### Publisher Email

In `variables.tf`:

Replace:

```hcl
test@somecompany.com
```

With your email.

---

### Publisher Name

Update:

```hcl
publisher
```

With your name or company.

---

## Deployment Steps

### Initialize Terraform

```bash
terraform init
```

### Validate Configuration

```bash
terraform validate
```

### Review Deployment Plan

```bash
terraform plan
```

### Deploy Resources

```bash
terraform apply
```

Type:

```bash
yes
```

to confirm.

---

## Verify Deployment

Check outputs:

```bash
terraform output
```

Expected output:

- Resource Group Name
- API Management Service Name

Verify in Azure:

Portal → API Management Services

---

## Destroy Resources

To remove deployed resources:

```bash
terraform destroy
```

---

## Troubleshooting

### Resource Group Not Found

Verify:

```bash
az group list --output table
```

---

### Authentication Issues

Re-login:

```bash
az login
```

---

### Provider Issues

Upgrade providers:

```bash
terraform init -upgrade
```

---

## Security Best Practices

- Avoid hardcoding values
- Use variables
- Store secrets securely
- Use remote state storage
- Restrict permissions with RBAC

---

## Learning Outcomes

By completing this project, you will learn:

- Terraform fundamentals
- Azure provider configuration
- API Management deployment
- Terraform variables
- Terraform outputs
- Resource automation

---
