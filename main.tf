
### Locals

### Data Sources
data "bizflycloud_volume_type" "root_disk" {
  name     = var.root_disk_type
  category = var.instance_category
}

data "bizflycloud_image" "os" {
  distribution = "ubuntu"
  version      = "24.04 x64"
}

### Resources
resource "bizflycloud_network_interface" "this" {
  for_each = { for k, v in var.network_interfaces : k => v if var.create }

  name         = try(each.value.name, "${var.name}-${each.key}")
  network_id   = each.value.network_id
  firewall_ids = each.value.firewall_ids
  fixed_ip     = try(each.value.ip_address, null)
}

resource "bizflycloud_server" "this" {
  count = var.create ? 1 : 0

  name    = var.name
  ssh_key = var.ssh_key
  os_type = "image"
  os_id   = data.bizflycloud_image.os.id

  availability_zone     = var.availability_zone
  category              = var.instance_category
  flavor_name           = var.instance_type
  root_disk_volume_type = data.bizflycloud_volume_type.root_disk.type
  root_disk_size        = var.root_disk_size

  network_plan = var.network_plan
  billing_plan = var.billing_plan
  state        = var.state

  default_public_ipv4 {
    enabled      = var.public_ipv4.enabled
    firewall_ids = var.public_ipv4.firewall_ids
  }
  default_public_ipv6 {
    enabled      = var.public_ipv6.enabled
    firewall_ids = var.public_ipv6.firewall_ids
  }

  dynamic "network_interfaces" {
    for_each = var.network_interfaces
    content {
      enabled = true
      id      = bizflycloud_network_interface.this[network_interfaces.key].id
    }
  }
}
