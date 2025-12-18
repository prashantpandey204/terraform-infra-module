resource "azurerm_resource_group" "rg1" {
 count = 3
    name     = "var.rg[count.index]" 
    location = "East US"
 }

# resource "azurerm_resource_group" "rg1" {
#  count = 2
#     name     = "rg-devops${count.index}" 
#     location = "East US"
#  }

variable "rg_name" {
  default = ["hdfc", "sbi", "axis"]
  type    = list(string)
}