terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.15.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "3.5.1"
    }
  }

  backend "azurerm" {
    resource_group_name  = "StorageRG"
    storage_account_name = "taskboardstorage"
    container_name       = "taskboardstorage"
    key                  = "terraform.tfstate"

    use_azuread_auth = true
    use_oidc         = false
  }
}

provider "azurerm" {
  features {}
}

resource "random_integer" "ri" {
  min = 10000
  max = 99999
}

# Resource Group
resource "azurerm_resource_group" "arg" {
  name     = var.resource_group_name
  location = var.resource_group_location
}

# App Service Plan
resource "azurerm_service_plan" "asp" {
  name                = var.azurerm_service_plan
  resource_group_name = azurerm_resource_group.arg.name
  location            = azurerm_resource_group.arg.location

  os_type  = "Linux"
  sku_name = "F1"
}

# SQL Server
resource "azurerm_mssql_server" "mssql" {
  name = "${var.sql_service_name}${random_integer.ri.result}"

  resource_group_name = azurerm_resource_group.arg.name
  location            = azurerm_resource_group.arg.location

  version                         = "12.0"
  administrator_login             = var.sql_admin_login
  administrator_login_password    = var.sql_admin_password
  minimum_tls_version             = "1.2"
}

# SQL Database
resource "azurerm_mssql_database" "database" {
  name      = var.azurerm_mssql_database
  server_id = azurerm_mssql_server.mssql.id

  collation            = "SQL_Latin1_General_CP1_CI_AS"
  license_type         = "LicenseIncluded"
  max_size_gb          = 2
  sku_name             = "Basic"
  zone_redundant       = false
  storage_account_type = "Local"
}

# SQL Firewall
resource "azurerm_mssql_firewall_rule" "firewall_rule" {
  name      = var.firewall_rule_name
  server_id = azurerm_mssql_server.mssql.id

  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}

# Linux Web App
resource "azurerm_linux_web_app" "alwa" {
  name = "${var.app_service_name}-${random_integer.ri.result}"

  resource_group_name = azurerm_resource_group.arg.name
  location            = azurerm_service_plan.asp.location
  service_plan_id     = azurerm_service_plan.asp.id

  site_config {
    application_stack {
      dotnet_version = "6.0"
    }

    always_on = false
  }

  connection_string {
    name = "DefaultConnection"
    type = "SQLAzure"

    value = "Server=tcp:${azurerm_mssql_server.mssql.fully_qualified_domain_name},1433;Initial Catalog=${azurerm_mssql_database.database.name};User ID=${var.sql_admin_login};Password=${var.sql_admin_password};Encrypt=True;TrustServerCertificate=False;"
  }

  depends_on = [
    azurerm_mssql_database.database,
    azurerm_mssql_firewall_rule.firewall_rule
  ]
}

# GitHub Source Control
resource "azurerm_app_service_source_control" "github" {
  app_id   = azurerm_linux_web_app.alwa.id
  repo_url = var.repo_url
  branch   = "master"
}