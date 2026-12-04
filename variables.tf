variable "resource_group_name" {
  description = "The name of the TaskBoard resource group"
  type        = string
}

variable "resource_group_location" {
  description = "Azure region"
  type        = string
}

variable "azurerm_service_plan" {
  description = "The name of the App Service Plan"
  type        = string
}

variable "app_service_name" {
  description = "The name of the Linux Web App"
  type        = string
}

variable "sql_service_name" {
  description = "The base name of the SQL Server"
  type        = string
}

variable "azurerm_mssql_database" {
  description = "The name of the SQL Database"
  type        = string
}

variable "sql_admin_login" {
  description = "SQL administrator username"
  type        = string
}

variable "sql_admin_password" {
  description = "SQL administrator password"
  type        = string
  sensitive   = true
}

variable "firewall_rule_name" {
  description = "SQL firewall rule name"
  type        = string
}

variable "repo_url" {
  description = "GitHub repository URL"
  type        = string
}