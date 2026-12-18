locals {
  accepted_cases = {
    for shared_case in var.cases : shared_case.name => shared_case
    if contains(shared_case.resolvers, "tofu") && try(shared_case.expected, null) != null
  }
}

module "secret_path" {
  for_each = local.accepted_cases
  source   = ".."

  service  = each.value.input.service
  instance = each.value.input.instance
  access   = try(each.value.input.access, null)
  scope    = try(each.value.input.scope, null)
  config   = try(each.value.input.config, false)
  kind     = try(each.value.input.kind, null)
  setting  = try(each.value.input.setting, null)
  zone     = try(each.value.input.zone, null)
}


output "cases_match" {
  description = "Whether the module outputs match each applicable shared case."
  value = alltrue([
    for case_name, shared_case in local.accepted_cases : (
      shared_case.form == "logical"
      ? module.secret_path[case_name].logical == shared_case.expected
      : shared_case.form == "mount"
      ? module.secret_path[case_name].mount == shared_case.expected
      : shared_case.form == "path"
      ? module.secret_path[case_name].name == shared_case.expected
      : shared_case.form == "data"
      ? "${module.secret_path[case_name].mount}/data/${module.secret_path[case_name].name}" == shared_case.expected
      : shared_case.form == "metadata"
      ? "${module.secret_path[case_name].mount}/metadata/${module.secret_path[case_name].name}" == shared_case.expected
      : shared_case.form == "field"
      ? module.secret_path[case_name].field == shared_case.expected
      : false
    )
  ])
}
