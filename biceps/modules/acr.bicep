targetScope = 'resourceGroup'

param acrName string
param acrReplicaLocation string

resource acr 'Microsoft.ContainerRegistry/registries@2026-11-01' = {
  name: acrName
  location: resourceGroup().location
  sku: {
    name: 'Standard'
  }
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    adminUserEnabled: false
    publicNetworkAccess: 'Enabled'
    zoneRedundancy: 'Enabled'
    dataEndpointEnabled: true
    policies: {
      retentionPolicy: {
        days: 7
        status: 'Enabled'
      }
      azureADAuthenticationAsArmPolicy: {
        status: 'Enabled'
      }
    }
  }
}

resource replica 'Microsoft.ContainerRegistry/registries/replications@2025-11-01' = {
  parent: acr
  name: acrReplicaLocation
  location: acrReplicaLocation
  properties: {
    zoneRedundancy: 'Enabled'
    regionEndpointEnabled: true
  }
}

// ToDo: Create a purge task 

output acrLoginServer string = acr.properties.loginServer
