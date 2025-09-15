terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.0.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "b7341b17-2d83-4170-ba3e-275f8b52b7d2"
}

resource "azurerm_resource_group" "k8s-rg" {
  name     = "titan-rg-k8s"
  location = "west us"
}

resource "azurerm_kubernetes_cluster" "k8s-cluster" {
  name                = "titan-aks1"
  location            = azurerm_resource_group.k8s-rg.location
  resource_group_name = azurerm_resource_group.k8s-rg.name
  dns_prefix          = "titanaks1"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "standard_a2_v2"
  }

  identity {
    type = "SystemAssigned"
  }
}