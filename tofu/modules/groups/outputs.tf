output "names" {
  description = "Every valid group name."
  value       = local.names
}

output "tags" {
  description = "Proxmox tag of each guest's group, keyed by guest name."
  value       = { for guest, group in var.guests : guest => "group-${group}" if group != null }

  precondition {
    condition     = alltrue([for group in values(var.guests) : try(contains(local.names, group), false)])
    error_message = "Every guest needs one group of schemas/groups-v1.json. Wrong or missing: ${join(", ", [for guest, group in var.guests : guest if !try(contains(local.names, group), false)])}."
  }
}
