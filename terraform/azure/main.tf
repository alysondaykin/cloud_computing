
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

resource "azurerm_resource_group" "dashboard" {
  name     = "student-dashboard-rg"
  location = "North Central US"
}

resource "azurerm_service_plan" "dashboard" {
  name                = "student-dashboard-plan"
  resource_group_name = azurerm_resource_group.dashboard.name
  location            = azurerm_resource_group.dashboard.location
  os_type             = "Linux"
  sku_name            = "F1"
}



resource "azurerm_linux_web_app" "dashboard" {
  name                = "student-performance-dashboard-kn-1204"
  resource_group_name = azurerm_resource_group.dashboard.name
  location            = azurerm_service_plan.dashboard.location
  service_plan_id     = azurerm_service_plan.dashboard.id

  https_only = true

  app_settings = {
    SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
  }

  site_config {
    always_on        = false
    app_command_line = "gunicorn --bind=0.0.0.0 --timeout 600 app:app"

    application_stack {
      python_version = "3.12"
    }
  }
}


