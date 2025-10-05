#!/bin/bash

RESOURCE_GROUP_NAME=rg-tfstate-001
STORAGE_ACCOUNT_NAME=devtfstate$RANDOM
CONTAINER_NAME=devtfstate01

# Create resource group
az group create --name $RESOURCE_GROUP_NAME --location eastus

# Create storage account
az storage account create --resource-group $RESOURCE_GROUP_NAME --name $STORAGE_ACCOUNT_NAME --sku Standard_LRS --encryption-services blob --enable-versioning true

# Create blob container
az storage container create --name $CONTAINER_NAME --account-name $STORAGE_ACCOUNT_NAME