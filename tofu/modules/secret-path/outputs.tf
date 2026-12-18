output "mount" {
  description = "The KV v2 mount containing the resolved leaf."
  value       = local.mount

  precondition {
    condition     = local.valid
    error_message = join("; ", local.errors)
  }
}

output "name" {
  description = "The mount-relative path to the resolved leaf."
  value       = local.name

  precondition {
    condition     = local.valid
    error_message = join("; ", local.errors)
  }
}

output "field" {
  description = "The schema-defined field name, or null when kind or setting is omitted."
  value       = local.field

  precondition {
    condition     = local.valid
    error_message = join("; ", local.errors)
  }
}

output "logical" {
  description = "The logical mount and path joined by a slash."
  value       = local.logical

  precondition {
    condition     = local.valid
    error_message = join("; ", local.errors)
  }
}
