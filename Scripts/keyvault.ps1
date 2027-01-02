<# 
This script creates an Azure Key Vault if it doesn't already exist.
Do not run the script file as a whole; instead, run it line by line or in sections to avoid unintended resource creation.
This file also contains the scripts to get existing Key Vault instances and their details.
#>

$kvName = "kv-shelfwise"
$location = "centralindia"
$resourceGroupName = "rg-shelfwise"

# Create the Key Vault if it doesn't exist
az keyvault create --name $kvName --resource-group $resourceGroupName --location $location

# Get the details of the Key Vault
az keyvault show --name $kvName --resource-group $resourceGroupName

# Get the URI of the Key Vault
az keyvault show --name $kvName --resource-group $resourceGroupName --query properties.vaultUri --output tsv

# List all Key Vault instances in the subscription
az keyvault list --output table

# List all Key Vault instances in the specified resource group
az keyvault list --resource-group $resourceGroupName --output table 