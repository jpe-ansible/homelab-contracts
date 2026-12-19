locals {
  schema      = jsondecode(file("${path.module}/../../../../schemas/secrets-arrangement-v1.json"))
  arrangement = try(jsondecode(var.document), {})
  services    = try(tolist(local.arrangement.services), [])

  matching_zones = [
    for declaration in local.services : try(declaration.zone, null)
    if try(
      var.service == null || var.instance == null || declaration.instances == null
      ? false
      : declaration.service == var.service && contains(declaration.instances, var.instance),
      false
    )
  ]
  declared_zones           = distinct([for zone in local.matching_zones : zone if zone != null])
  resolved_zone            = try(one(local.declared_zones), null)
  missing_zone_declaration = length([for zone in local.matching_zones : zone if zone == null]) > 0
  zone_candidate           = var.zone != null ? var.zone : local.resolved_zone
  safe_zone                = local.zone_candidate != null ? local.zone_candidate : ""
  safe_service             = var.service != null ? var.service : ""
  safe_instance            = var.instance != null ? var.instance : ""
  safe_level               = var.scope != null ? var.scope : (var.access != null ? var.access : "")
  config_mirrored          = var.config && var.access != null
  config_requires_zone     = !var.config || local.config_mirrored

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

  selector_count = (var.scope != null ? 1 : 0) + (var.config ? 1 : (var.access != null ? 1 : 0))
  selector_error = local.selector_count == 1 ? "" : (
    var.access != null && var.scope != null
    ? "access and scope are both present; exactly one may be provided"
    : local.selector_count == 0
    ? "access or scope is required; exactly one must be provided"
    : "exactly one of access, scope, or config must be selected"
  )
  selector_value_error = (
    var.access != null && !contains(local.access_values, var.access) ? "access must be one of ro, rw, or self" :
    var.scope != null && !contains(local.scope_values, var.scope) ? "scope must be one of admin, management, owner, or root" :
    ""
  )

  service_valid  = var.service == null ? false : can(regex(local.segment_pattern, var.service))
  instance_valid = var.instance == null ? false : can(regex(local.segment_pattern, var.instance))

  arrangement_error = (
    local.missing_zone_declaration ? "zone: the matching arrangement declaration is missing its zone" :
    length(local.declared_zones) == 1 && local.resolved_zone != null ? "" :
    "zone: the arrangement declares ${local.safe_service} instance ${local.safe_instance} in ${length(local.declared_zones)} zones; exactly one is required"
  )
  config_extra_key = var.config ? (
    var.scope != null ? "scope" :
    var.kind != null ? "kind" :
    null
  ) : null
  config_error = local.config_extra_key == null ? "" : (
    local.config_extra_key == "scope"
    ? "scope is not allowed when config is true; config paths accept only config, zone, service, instance, access, and setting"
    : "'${local.config_extra_key}' is not allowed when config is true; config paths accept only config, zone, service, instance, access, and setting"
  )
  config_shape_error = var.config && var.zone != null && var.access == null ? (
    "zone requires access when config is true; config paths accept only config, service, instance, and setting without access"
  ) : ""
  zone_error = !local.config_requires_zone ? "" : (
    !can(regex(local.segment_pattern, local.safe_zone))
    ? "zone must be a string matching the segment pattern ^[a-z0-9][a-z0-9-]*$"
    : contains(local.reserved_zones, local.safe_zone)
    ? "zone must not be a reserved mount name"
    : ""
  )
  zone_mismatch_error = (
    local.config_requires_zone && var.zone != null && local.resolved_zone != null && var.zone != local.resolved_zone ? "zone '${var.zone}' is not the declared zone '${local.resolved_zone}' for '${var.service}' instance '${var.instance}'" :
    ""
  )
  field_error = (
    var.setting != null && !var.config ? "'setting' is allowed only when config is true" :
    var.kind != null && !contains(local.kind_values, var.kind) ? "kind must be one of ${join(", ", local.kind_values)}." :
    var.setting != null && !contains(local.setting_values, var.setting) ? "setting must be one of ${join(", ", local.setting_values)}." :
    ""
  )

  errors = compact([
    local.config_requires_zone && var.zone == null ? local.arrangement_error : "",
    local.config_error,
    local.config_shape_error,
    local.selector_error,
    local.zone_error,
    local.selector_value_error,
    local.service_valid ? "" : "service must be a string matching the segment pattern ^[a-z0-9][a-z0-9-]*$",
    local.instance_valid ? "" : "instance must be a string matching the segment pattern ^[a-z0-9][a-z0-9-]*$",
    local.field_error,
    local.zone_mismatch_error,
    local.config_requires_zone && var.zone != null ? local.arrangement_error : "",
  ])

  mount = var.config ? "config" : (
    var.scope != null ? "admin" : (local.zone_candidate != null ? local.zone_candidate : "")
  )
  name = var.config ? (
    local.config_mirrored
    ? "${local.safe_zone}/${local.safe_service}/${local.safe_instance}/${local.safe_level}"
    : "${local.safe_service}/${local.safe_instance}"
    ) : (
    var.scope != null
    ? "${local.safe_zone}/${local.safe_service}/${local.safe_instance}/${local.safe_level}"
    : "${local.safe_service}/${local.safe_instance}/${local.safe_level}"
  )
  logical    = "${local.mount}/${local.name}"
  field_word = var.config ? var.setting : var.kind
  field_segments = var.config ? (
    local.config_mirrored
    ? [local.safe_service, local.safe_instance, local.safe_level]
    : [local.safe_service, local.safe_instance]
    ) : (
    [local.safe_service, local.safe_instance, local.safe_level]
  )
  field = local.field_word == null ? null : "${join("_", [for segment in local.field_segments : replace(upper(segment), "-", "_")])}_${local.field_word}"
}
