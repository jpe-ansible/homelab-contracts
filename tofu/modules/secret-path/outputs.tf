output "mount" {
  description = "The KV v2 mount containing the resolved leaf."
  value       = module.resolve.mount

  precondition {
    condition     = module.resolve.error == null
    error_message = format("secret path request rejected: %s", coalesce(module.resolve.error, "unknown validation error"))
  }
}

output "name" {
  description = "The mount-relative path to the resolved leaf."
  value       = module.resolve.name

  precondition {
    condition     = module.resolve.error == null
    error_message = format("secret path request rejected: %s", coalesce(module.resolve.error, "unknown validation error"))
  }
}

output "field" {
  description = "The schema-defined field name, or null when kind or setting is omitted."
  value       = module.resolve.field

  precondition {
    condition     = module.resolve.error == null
    error_message = format("secret path request rejected: %s", coalesce(module.resolve.error, "unknown validation error"))
  }
}

output "logical" {
  description = "The logical mount and path joined by a slash."
  value       = module.resolve.logical

  precondition {
    condition     = module.resolve.error == null
    error_message = format("secret path request rejected: %s", coalesce(module.resolve.error, "unknown validation error"))
  }
}
