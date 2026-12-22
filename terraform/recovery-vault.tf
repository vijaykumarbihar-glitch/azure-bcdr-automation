terraform {
  required_version = ">= 1.6.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "bcdr" {
  name     = "rg-bcdr-platform-prod"
  location = "centralindia"
}

resource "azurerm_recovery_services_vault" "vault" {
  name                = "rsv-bcdr-platform-prod"
  location            = azurerm_resource_group.bcdr.location
  resource_group_name = azurerm_resource_group.bcdr.name
  sku                 = "Standard"
  storage_mode_type   = "GeoRedundant"
  soft_delete_enabled = true
}

resource "azurerm_backup_policy_vm" "daily_policy" {
  name                = "policy-vm-daily-prod"
  resource_group_name = azurerm_resource_group.bcdr.name
  recovery_vault_name = azurerm_recovery_services_vault.vault.name
  timezone            = "India Standard Time"

  backup {
    frequency = "Daily"
    time      = "02:00"
  }

  retention_daily { count = 30 }
  retention_weekly {
    count    = 12
    weekdays = ["Sunday"]
  }
}