# Configure the Azure provider
provider "azurerm" {
  features {}
  # subscription_id and tenant_id intentionally omitted for security (set locally)
}
resource "azurerm_resource_group" "rg" {
  name     = "devops-rg"
  location = "East US"
}
resource "azurerm_container_registry" "acr" {
  name                = "ecommerceacrjohn2025"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "Basic"
  admin_enabled       = true
}
resource "azurerm_kubernetes_cluster" "aks" {
  name                = "ecommerce-aks"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "ecommerceaks"
  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_B2s"
  }
  identity { type = "SystemAssigned" }
}
