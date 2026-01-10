
output "id" {
  description = "The ID of server instance."
  value       = try(bizflycloud_server.this[0].id, null)
}

output "name" {
  description = "The name of server instance."
  value       = try(bizflycloud_server.this[0].name, null)
}

output "instance" {
  description = "Raw attributes of server instance."
  value       = try(bizflycloud_server.this[0], {})
}

output "root_disk" {
  description = "The info of server instance disk."
  value = {
    id   = try(bizflycloud_server.this[0].root_disk_id, null)
    type = try(bizflycloud_server.this[0].root_disk_volume_type, null)
    size = try(bizflycloud_server.this[0].root_disk_size, null)
  }
}

output "public_ipv4" {
  description = "List public IPv4 of server instance."
  value       = [for v in try(bizflycloud_server.this[0].default_public_ipv4, []) : v.ip_address if v.enabled && var.public_ipv4.enabled]
}

output "public_ipv6" {
  description = "List public IPv6 of server instance."
  value       = [for v in try(bizflycloud_server.this[0].default_public_ipv6, []) : v.ip_address if v.enabled && var.public_ipv6.enabled]
}

output "private_ipv4" {
  description = "List private IPv4 of server instance."
  value       = [for v in try(bizflycloud_server.this[0].network_interfaces, []) : v.ip_address if v.enabled && v.type == "LAN"]
}
