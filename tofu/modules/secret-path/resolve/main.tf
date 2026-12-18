locals {
  schema      = jsondecode(file("${path.module}/../../../../schemas/secrets-arrangement-v1.json"))
  arrangement = try(jsondecode(var.document), {})
  services    = try(tolist(local.arrangement.services), [])

  matching_zones = [
    for declaration in local.services : declaration.zone
    if try(
      var.service == null || var.instance == null || declaration.instances == null
      ? false
      : declaration.service == var.service && contains(declaration.instances, var.instance),
      false
    )
  ]
  declared_zones = distinct(local.matching_zones)
  resolved_zone  = try(one(local.declared_zones), null)
  zone_candidate = var.zone != null ? var.zone : local.resolved_zone
  safe_zone      = local.zone_candidate != null ? local.zone_candidate : ""
  safe_service   = var.service != null ? var.service : ""
  safe_instance  = var.instance != null ? var.instance : ""
  safe_level     = var.scope != null ? var.scope : (var.access != null ? var.access : "")

  access_values = ["ro", "rw", "self"]
  scope_values  = ["admin", "management", "owner", "root"]
  kind_values = [
    for item in local.schema["$defs"].secretKind.oneOf : item.const
  ]
  setting_values = [
    for item in local.schema["$defs"].configSetting.oneOf : item.const
  ]
  reserved_zones  = local.schema["$defs"]["sectionZone"]["not"]["enum"]
  segment_pattern = local.schema["$defs"].segment.pattern

  selector_count = (var.access != null ? 1 : 0) + (var.scope != null ? 1 : 0) + (var.config ? 1 : 0)
  selector_valid = (
    (var.access == null ? true : contains(local.access_values, var.access)) &&
    (var.scope == null ? true : contains(local.scope_values, var.scope))
  )
  field_selector_valid = (
    !(var.kind != null && var.setting != null) &&
    (var.config ? var.kind == null : var.setting == null) &&
    (var.kind == null ? true : contains(local.kind_values, var.kind)) &&
    (var.setting == null ? true : contains(local.setting_values, var.setting))
  )
  service_valid  = var.service == null ? false : can(regex(local.segment_pattern, var.service))
  instance_valid = var.instance == null ? false : can(regex(local.segment_pattern, var.instance))
  zone_valid = var.config ? var.zone == null : (
    local.resolved_zone != null &&
    length(local.declared_zones) == 1 &&
    (var.zone == null || var.zone == local.resolved_zone) &&
    can(regex(local.segment_pattern, local.safe_zone)) &&
    !contains(local.reserved_zones, local.safe_zone)
  )
  selectors_declared = length(local.declared_zones) == 1 && local.resolved_zone != null

  errors = compact([
    local.selector_count == 1 ? "" : "exactly one of access, scope, or config must be selected",
    local.selector_valid ? "" : "access or scope is outside the allowed values",
    local.service_valid ? "" : "service must match the schema segment pattern",
    local.instance_valid ? "" : "instance must match the schema segment pattern",
    local.selectors_declared ? "" : "the arrangement must declare the service and instance in exactly one zone",
    local.zone_valid ? "" : "zone must be a declared, non-reserved schema segment and match the service instance",
    local.field_selector_valid ? "" : "kind or setting is incompatible or outside the schema's closed list",
  ])

  mount = var.config ? "config" : (
    var.scope != null ? "admin" : (local.zone_candidate != null ? local.zone_candidate : "")
  )
  name = var.config ? "${local.safe_service}/${local.safe_instance}" : (
    var.scope != null
    ? "${local.safe_zone}/${local.safe_service}/${local.safe_instance}/${local.safe_level}"
    : "${local.safe_service}/${local.safe_instance}/${local.safe_level}"
  )
  logical    = "${local.mount}/${local.name}"
  field_word = var.config ? var.setting : var.kind
  field_segments = var.config ? [local.safe_service, local.safe_instance] : (
    [local.safe_service, local.safe_instance, local.safe_level]
  )
  field = local.field_word == null ? null : "${join("_", [for segment in local.field_segments : replace(upper(segment), "-", "_")])}_${local.field_word}"
}
