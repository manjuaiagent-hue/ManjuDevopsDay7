resource_group_name = "devopsday7-dev-rg"
app_name            = "devopsday7-dev-app"
location            = "centralus"
sku_name            = "S1"
tags = {
  environment = "dev"
  project     = "DevOpsDay7"
}
app_settings = {
  "APP_ENV"         = "development"
  "APP_HEALTH_URL"  = "http://localhost:5000/health"
}
