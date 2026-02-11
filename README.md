# Terragrunt Azure Demo

Minimal demo showing Terragrunt with Azure resources.

## Structure

```
.
├── terragrunt.hcl              # Root config with backend & provider
├── modules/
│   ├── resource-group/         # Reusable resource group module
│   └── storage-account/        # Reusable storage account module
└── dev/
    ├── resource-group/         # Dev resource group instance
    └── storage-account/        # Dev storage account instance (depends on RG)
```

## Prerequisites

- Azure CLI authenticated (`az login`)
- Terraform installed
- Terragrunt installed
- Azure subscription with permissions to create resources

## Setup Backend Storage

Create the backend storage account first:

```bash
az group create --name tfstate-rg --location eastus
az storage account create --name tfstate$USER --resource-group tfstate-rg --location eastus --sku Standard_LRS
az storage container create --name tfstate --account-name tfstate$USER
```

## Deploy

Deploy all dev resources:

```bash
cd dev
terragrunt run-all apply
```

Or deploy individually:

```bash
cd dev/resource-group
terragrunt apply

cd ../storage-account
terragrunt apply
```

## Cleanup

```bash
cd dev
terragrunt run-all destroy
```
