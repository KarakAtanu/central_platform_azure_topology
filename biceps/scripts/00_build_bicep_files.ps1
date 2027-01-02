az bicep build --file ../00_initial_resource_provision.bicep
az bicep build --file ../01_webapp_provision.bicep

az bicep build-params --file ../parameters/00_initial_resource_provision.bicepparam
az bicep build-params --file ../parameters/01_webapp_provision.bicepparam

