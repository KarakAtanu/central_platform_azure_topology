targetScope = 'resourceGroup'

param servicePlanName string
param webAppName string
param miName string
param keyVaultUrl string
param acrName string
param imageName string
param imageTag string

module webApp './modules/webapp.bicep' = {
  scope: resourceGroup()
  params: {
    appServicePlanName: servicePlanName
    webAppName: webAppName
    miName: miName
    keyVaultUrl: keyVaultUrl
    acrName: acrName
    imageName: imageName
    imageTag: imageTag
  }
}

