resource_group_name = "devopsday7-prod-rg"
app_name            = "devopsday7-prod-app"
location            = "centralus"
sku_name            = "S1"
tags = {
  environment = "prod"
  project     = "DevOpsDay7"
}
app_settings = {
  "APP_ENV"         = "production"
  "APP_HEALTH_URL"  = "http://localhost:5000/health"
}
