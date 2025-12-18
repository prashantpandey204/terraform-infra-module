rg = {
  rg1 = {
    name       = "dev-rg"
    location   = "West US 2"
    managed_by = "devteam"
    tags = {
      env = "dev-team"
    }
  }
  rg2 = {
    name       = "dev-rg2"
    location   = "Central India"
    managed_by = "dev-devteam"
    tags = {
      env = "dev"
    }
  }
}

stg = {
  stg1 = {
    name                     = "radheystg1234"
    resource_group_name      = "dev-rg"
    location                 = "West US 2"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    network_rules = [{
      bypass         = ["AzureServices", "Logging"]
      default_action = "Deny"
      ip_rules       = ["100.0.0.1"]
    }]
  }
}

asc = {
  asc1 = {
    name                  = "radhey12"
    container_access_type = "private"
    stg_name              = "radheystg1234"
    resource_group_name   = "dev-rg"
  }
}

vnet = {
  vnet1 = {
    name                = "dev-vnet"
    resource_group_name = "dev-rg"
    location            = "West US 2"
    address_space       = ["10.0.0.0/16"]
    subnet = {
      subnet1 = {
        name             = "frontend_subnet"
        address_prefixes = ["10.0.1.0/27"]
      }
      subnet2 = {
        name             = "backend_subnet"
        address_prefixes = ["10.0.2.0/27"]
      }
      subnet3 = {
        name             = "AzureBastionSubnet"
        address_prefixes = ["10.0.3.0/27"]
      }
    }
  }

  vnet2 = {
    name                = "dev-vnet2"
    resource_group_name = "dev-rg2"
    location            = "Central India"
    address_space       = ["10.0.0.0/16"]
    subnet = {
      subnet1 = {
        name             = "frontend_subnet"
        address_prefixes = ["10.0.1.0/27"]
      }
      subnet2 = {
        name             = "backend_subnet"
        address_prefixes = ["10.0.2.0/27"]
      }
      subnet3 = {
        name             = "AzureBastionSubnet"
        address_prefixes = ["10.0.3.0/27"]
      }
    }
  }
}

pip = {
  pip1 = {
    name                = "devpip-vm1"
    location            = "West US 2"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
  }


  pip2 = {
    name                = "devpip-vm2"
    location            = "West US 2"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
  }

  pip3 = {
    name                = "devpip-lb"
    location            = "West US 2"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
  }
}

kv = {
  kv1 = {
    name                        = "sandhook"
    location                    = "West US 2"
    resource_group_name         = "dev-rg"
    enabled_for_disk_encryption = true
    soft_delete_retention_days  = 7
    purge_protection_enabled    = false
    sku_name                    = "standard"
  }
}

secret = {
  secret1 = {
    name                = "vm-username"
    value               = "adminuser"
    kv_name             = "sandhook"
    resource_group_name = "dev-rg"
  }

  secret2 = {
    name                = "vm-password"
    value               = "Paddy@20041992"
    kv_name             = "sandhook"
    resource_group_name = "dev-rg"
  }
}

dbserver = {
  dbserver1 = {
    name                         = "dbserver-20251217"
    resource_group_name          = "dev-rg"
    location                     = "West US 2"
    minimum_tls_version          = "1.2"
    version                      = "12.0"
    kv_name                      = "sandhook"
    administrator_login          = "vm-username"
    administrator_login_password = "vm-password"
  }
}

db = {
  db1 = {
    name                = "mydb1"
    resource_group_name = "dev-rg"
    collation           = "SQL_Latin1_General_CP1_CI_AS"
    license_type        = "LicenseIncluded"
    max_size_gb         = 2
    sku_name            = "S0"
    enclave_type        = "VBS"
    server_name         = "dbserver-20251217"
  }
}

aks = {
  aks1 = {
    name                = "devaks"
    location            = "Central India"
    resource_group_name = "dev-rg2"
    dns_prefix          = "devdns"
    default_node_pool = [{
      name       = "devpool"
      node_count = 1
      vm_size    = "standard_b2s_v2"
    }]
  }
}

acr = {
  acr1 = {
    name                = "devacr1903"
    location            = "Central India"
    resource_group_name = "dev-rg2"
    sku                 = "Premium"
    admin_enabled       = false
  }
}


vm = {
  vm1 = {
    nsg_name            = "dev_nsg1"
    resource_group_name = "dev-rg"
    location            = "West US 2"
    nic_name            = "dev_nic1"

    ip_configuration = [{
      name = "devvm1"
    }]

    vm_name                         = "frontendvmday2"
    disable_password_authentication = false
    size                            = "Standard_D2as_v5"

    os_disk = [{
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }]

    source_image_reference = [{
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }]

    subnet_name                  = "frontend_subnet"
    pip_name                     = "devpip-vm1"
    kv_name                      = "sandhook"
    administrator_login          = "vm-username"
    administrator_login_password = "vm-password"
    virtual_network_name         = "dev-vnet"

    custom_data = <<-EOF
#!/bin/bash
apt-get update
apt-get install -y nginx
systemctl enable nginx
systemctl start nginx
EOF
  }

  vm2 = {
    nsg_name            = "dev_nsg2"
    resource_group_name = "dev-rg"
    location            = "West US 2"
    nic_name            = "dev_nic2"

    ip_configuration = [{
      name = "devvm2"
    }]

    vm_name                         = "backendendvmdev"
    disable_password_authentication = false
    size                            = "Standard_D2as_v5"

    os_disk = [{
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }]

    source_image_reference = [{
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }]

    subnet_name                  = "backend_subnet"
    pip_name                     = "devpip-vm2"
    kv_name                      = "sandhook"
    administrator_login          = "vm-username"
    administrator_login_password = "vm-password"
    virtual_network_name         = "dev-vnet"
  }
}

load_balancers = {
  lb1 = {
    name                           = "devloadbalancer"
    resource_group_name            = "dev-rg"
    location                       = "West US 2"
    sku                            = "Standard"
    backend_pool_name              = "devbackendpool"
    probe_name                     = "devprobe"
    probe_port                     = 80
    probe_protocol                 = "Tcp"
    rule_name                      = "devrule"
    rule_protocol                  = "Tcp"
    frontend_port                  = 80
    backend_port                   = 80
    frontend_ip_configuration_name = "devfrontconf"
    pip_name                       = "devpip-lb"

    frontend_ip_configuration = {
      frontend1 = {
        name = "devfrontconf"
      }
    }
  }


}
