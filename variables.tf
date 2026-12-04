variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string

}

variable "resource_group_location" {
  description = "The location of the resource group"
  type        = string

}

variable "azurerm_service_plan" {
  description = "The name of the app service plan"
  type        = string
}

variable "azurerm_resource_group" {
  description = "The name of the resource group"
  type        = string
}

variable "azurerm_mssql_server" {
  description = "The name of the mssql server"
  type        = string
}

variable "app_service_name" {
  description = "The name of the app service"
  type        = string
}

variable "sql_service_name" {
  description = "The name of the sql service"
  type        = string
}

variable "azurerm_mssql_database" {
  description = "The name of the sql database"
  type        = string
}

variable "sql_admin_login" {
  description = "The name of the sql admin"
  type        = string
}

variable "sql_admin_password" {
  description = "The password of the sql admin"
  type        = string
}

variable "firewall_rule_name" {
  description = "The name of the firewall rule"
  type        = string
}

variable "repo_URL" {
  description = "The REPO URL"
  type        = string
}

variable "azurerm_linux_web_app" {
  description = "The name of the web app"
  type        = string
}