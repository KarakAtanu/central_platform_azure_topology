using '../modules/webapp.bicep'

param webAppName = 'webapp-shelfwise-01'
param appServicePlanName = 'sp-shelfwise-01'
param miName = 'mi-shelfwise-01'
param keyVaultUrl = 'https://kv-shelfwise-01.vault.azure.net/'
param acrName = 'acrshelfwise01'
param imageName = 'dev/product-catalog-api'
param imageTag = '2.0.0'
