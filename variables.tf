# FUNCTION APP

variable "function_name" {
  description = "the name of the Function App."
  type        = string
}
variable "functions_worker_runtime" {
  description = "App Settings worker runtime. Possible values are dotnet, dotnet-isolated, java, node, powershell, python"
  type        = string
}
variable "os_type" {
  type        = string
  description = "OS type. Use \"linux\" for Linux derivatives, or an empty string for Windows (default). When \"linux\", the App Service Plan is created with reserved = true."
  default     = "linux"
}
variable "java_version" {
  type        = string
  description = "Java version hosted by the function app. Possible values are 1.8, 11."
  default     = "11"
}

# COMMON

variable "resource_group_name" {
  type        = string
  description = "Resource group the Function App, storage account and plan are created in."
}
variable "location" {
  type        = string
  description = "Azure region."
}

# STORAGE ACCOUNT

variable "storage_account_name" {
  type        = string
  description = "Name of the storage account backing the Function App."
}
variable "account_tier" {
  type        = string
  description = "Storage account tier."
  default     = "Standard"
}
variable "account_replication_type" {
  type        = string
  description = "Storage account replication type."
  default     = "LRS"
}

# APP SERVICE PLAN

variable "app_service_plan_name" {
  type        = string
  description = "Name of the App Service Plan hosting the Function App."
}
variable "app_service_plan_tier" {
  type        = string
  description = "App Service Plan pricing tier."
  default     = "Dynamic"
}
variable "app_service_plan_size" {
  type        = string
  description = "App Service Plan instance size."
  default     = "Y1"
}
