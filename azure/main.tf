variable "environment_variables" {
  type    = map(string)
  default = {}
}

resource "azurerm_container_group" "app" {
  name                = "fixture-app"
  location            = "canadacentral"
  resource_group_name = "fixture-rg"
  os_type             = "Linux"

  container {
    name   = "app"
    image  = "nginx:1.27"
    cpu    = "0.5"
    memory = "1.0"

    dynamic "environment_variables" {
      for_each = var.environment_variables
      content {
        name  = environment_variables.key
        value = environment_variables.value
      }
    }
  }

  container {
    name   = "sidecar"
    image  = "busybox:1.36"
    cpu    = "0.25"
    memory = "0.5"

    environment_variables = {
      SIDECAR_PORT = "8820"
    }
  }
}
