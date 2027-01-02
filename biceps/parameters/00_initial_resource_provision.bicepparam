using '../00_initial_resource_provision.bicep'

param resourceGroupName = 'rg-shelfwise-01'
param location = 'centralindia'
param managedIdentityName = 'mi-shelfwise-01'
param acrName = 'acrshelfwise01'
param acrReplicaLocation = 'centralindia'
param kvName = 'kv-shelfwise-01'
