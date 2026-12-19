mock_provider "vault" {}

override_data {
  target = data.vault_kv_secret_v2.arrangement
  values = {
    data = {
      document = "{\"services\":[{\"zone\":\"int\",\"service\":\"example-app\",\"instances\":[\"main\"]}]}"
    }
  }
}

run "outer_module_uses_the_arrangement_document" {
  command = plan

  variables {
    service  = "example-app"
    instance = "main"
    access   = "ro"
  }

  assert {
    condition     = output.mount == "int" && output.name == "example-app/main/ro" && output.logical == "int/example-app/main/ro"
    error_message = "the outer module should resolve paths from its arrangement data source"
  }
}

run "outer_module_refuses_invalid_request" {
  command = plan
  expect_failures = [
    output.mount,
    output.name,
    output.field,
    output.logical,
  ]

  variables {
    service  = "example-app"
    instance = "main"
    access   = "invalid"
  }
}
