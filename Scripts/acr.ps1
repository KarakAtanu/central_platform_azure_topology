<# 
This script creates an Azure Container Registry (ACR) if it doesn't already exist.
Do not run the script file as a whole; instead, run it line by line or in sections to avoid unintended resource creation.
This file also contains the scripts to get existing ACR instances and their details.
#>

$acrName = "acrshelfwise"
$location = "centralindia"
$resourceGroupName = "rg-shelfwise"

# Create the ACR if it doesn't exist
az acr create --name $acrName --resource-group $resourceGroupName --location $location --sku Standard

# Get the details of the ACR
az acr show --name $acrName --resource-group $resourceGroupName

# List all ACR instances in the subscription
az acr list --output table

# List all ACR instances in the specified resource group
az acr list --resource-group $resourceGroupName --output table

# Set identity as SystemAssigned for the ACR
az acr update --name $acrName --resource-group $resourceGroupName --assign-identity