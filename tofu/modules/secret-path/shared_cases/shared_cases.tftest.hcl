run "all_tofu_shared_cases" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    cases    = jsondecode(file("../../../../tests/secret_path/cases.json")).cases
  }

  assert {
    condition     = output.cases_match
    error_message = "OpenTofu resolver outputs or refusal results differ from shared cases"
  }
}
