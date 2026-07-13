output "id" {
  description = "The Load Balancer ID."
  value       = azurerm_function_app.function_app.id
}


# ---- Added producer outputs for DAG wiring (mpaas-ai-module migration) ----
output "function_app_id" {
  value = azurerm_function_app.function_app.id
}
output "function_app_name" {
  value = azurerm_function_app.function_app.name
}
output "function_app_default_hostname" {
  value = azurerm_function_app.function_app.default_hostname
}
