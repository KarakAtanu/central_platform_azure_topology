<# 
This script creates an Azure resource group if it doesn't already exist.
Do not run the script file as a whole; instead, run it line by line or in sections to avoid unintended resource creation.
This file also contained the scripts to get existing resource groups and their details.
#>

$resourceGroupName = "rg-shelfwise"
$location = "centralindia"

# Create the resource group if it doesn't exist
az group create --name $resourceGroupName --location $location

# Get the details of the resource group
az group show --name $resourceGroupName

# List all resource groups in the subscription
az group list --output table


