package test

import (
    "testing"
    "strings"

    "github.com/gruntwork-io/terratest/modules/terraform"
    "github.com/stretchr/testify/assert"
)

func TestTerraformResourceGroups(t *testing.T) {
    t.Parallel()

    terraformOptions := &terraform.Options{
        TerraformDir: "../", // Terraform code ka path
    }

    // Apply and destroy
    defer terraform.Destroy(t, terraformOptions)
    terraform.InitAndApply(t, terraformOptions)

    // Check ki 5 RGs create hue
    output := terraform.RunTerraformCommand(t, terraformOptions, "state", "list")

    expectedRGs := []string{"azurerm_resource_group.rg1[0]", "azurerm_resource_group.rg1[1]",
        "azurerm_resource_group.rg1[2]", "azurerm_resource_group.rg1[3]", "azurerm_resource_group.rg1[4]"}

    for _, rg := range expectedRGs {
        assert.True(t, strings.Contains(output, rg), "Expected RG not found: "+rg)
    }
}
