mock_provider "vault" {
  mock_data "vault_kv_secret_v2" {
    defaults = {
      data = {
        document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
      }
    }
  }
}

run "accepted_shared_cases" {
  command = plan

  variables {
    cases = [
      for shared_case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : shared_case
      if contains(shared_case.resolvers, "tofu") && try(shared_case.expected, null) != null
    ]
  }

  override_data {
    target = module.secret_path["ordinary.logical"].data.vault_kv_secret_v2.arrangement
    values = {
      data = {
        document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
      }
    }
  }

  assert {
    condition     = output.cases_match
    error_message = "OpenTofu resolver outputs differ from the shared success cases"
  }
}
