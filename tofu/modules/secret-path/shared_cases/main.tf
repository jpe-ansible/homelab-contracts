locals {
  tofu_cases = {
    for shared_case in var.cases : shared_case.name => shared_case
    if contains(shared_case.resolvers, "tofu")
  }
}

module "resolve" {
  for_each = local.tofu_cases
  source   = "../resolve"

  document = var.document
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
  description = "Whether every applicable shared case resolves or reports its expected error."
  value = alltrue([
    for case_name, shared_case in local.tofu_cases : try(shared_case.expected, null) == null ? (
      module.resolve[case_name].error != null &&
      try(strcontains(module.resolve[case_name].error, shared_case.refusal), false)
      ) : (
      module.resolve[case_name].error == null && (
        shared_case.form == "logical" ? module.resolve[case_name].logical == shared_case.expected :
        shared_case.form == "mount" ? module.resolve[case_name].mount == shared_case.expected :
        shared_case.form == "path" ? module.resolve[case_name].name == shared_case.expected :
        shared_case.form == "data" ? "${module.resolve[case_name].mount}/data/${module.resolve[case_name].name}" == shared_case.expected :
        shared_case.form == "metadata" ? "${module.resolve[case_name].mount}/metadata/${module.resolve[case_name].name}" == shared_case.expected :
        shared_case.form == "field" ? module.resolve[case_name].field == shared_case.expected :
        false
      )
    )
  ])
}
