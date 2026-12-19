output "mount" {
  description = "The KV v2 mount containing the resolved leaf."
  value       = local.mount
}

output "name" {
  description = "The mount-relative path to the resolved leaf."
  value       = local.name
}

output "field" {
  description = "The schema-defined field name, or null when kind or setting is omitted."
  value       = local.field
}

output "logical" {
  description = "The logical mount and path joined by a slash."
  value       = local.logical
}

output "error" {
  description = "The first validation reason, or null when the request is valid."
  value       = try(local.errors[0], null)
}
