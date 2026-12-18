mock_provider "vault" {}

override_data {
  target = data.vault_kv_secret_v2.arrangement
  values = {
    data = {
      document = jsonencode(jsondecode(file("../../../tests/secret_path/cases.json")).arrangement)
    }
  }
}

run "ordinary_path" {
  command = plan

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[0].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[0].input.instance
    access   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[0].input.access
    zone     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[0].input.zone
  }

  assert {
    condition     = output.mount == jsondecode(file("../../../tests/secret_path/cases.json")).cases[1].expected
    error_message = "ordinary mount differs from the shared case"
  }

  assert {
    condition     = output.name == jsondecode(file("../../../tests/secret_path/cases.json")).cases[2].expected
    error_message = "ordinary name differs from the shared case"
  }

  assert {
    condition     = output.logical == jsondecode(file("../../../tests/secret_path/cases.json")).cases[0].expected
    error_message = "ordinary logical path differs from the shared case"
  }

  assert {
    condition     = output.field == null
    error_message = "field is null when kind is omitted"
  }
}

run "admin_path" {
  command = plan

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[5].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[5].input.instance
    scope    = jsondecode(file("../../../tests/secret_path/cases.json")).cases[5].input.scope
    zone     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[5].input.zone
  }

  assert {
    condition     = output.mount == jsondecode(file("../../../tests/secret_path/cases.json")).cases[6].expected
    error_message = "admin mount differs from the shared case"
  }

  assert {
    condition     = output.name == jsondecode(file("../../../tests/secret_path/cases.json")).cases[7].expected
    error_message = "admin name differs from the shared case"
  }

  assert {
    condition     = output.logical == jsondecode(file("../../../tests/secret_path/cases.json")).cases[5].expected
    error_message = "admin logical path differs from the shared case"
  }

  assert {
    condition     = output.field == null
    error_message = "field is null when kind is omitted"
  }
}

run "admin_field" {
  command = plan

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[16].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[16].input.instance
    scope    = jsondecode(file("../../../tests/secret_path/cases.json")).cases[16].input.scope
    kind     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[16].input.kind
    zone     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[16].input.zone
  }

  assert {
    condition     = output.field == jsondecode(file("../../../tests/secret_path/cases.json")).cases[16].expected
    error_message = "admin field differs from the shared case"
  }
}

run "config_path_and_field" {
  command = plan

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[17].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[17].input.instance
    config   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[17].input.config
    setting  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[17].input.setting
  }

  assert {
    condition     = output.mount == jsondecode(file("../../../tests/secret_path/cases.json")).cases[11].expected
    error_message = "config mount differs from the shared case"
  }

  assert {
    condition     = output.name == jsondecode(file("../../../tests/secret_path/cases.json")).cases[12].expected
    error_message = "config name differs from the shared case"
  }

  assert {
    condition     = output.logical == jsondecode(file("../../../tests/secret_path/cases.json")).cases[10].expected
    error_message = "config logical path differs from the shared case"
  }

  assert {
    condition     = output.field == jsondecode(file("../../../tests/secret_path/cases.json")).cases[17].expected
    error_message = "config field differs from the shared case"
  }
}

run "rejects_ambiguous_zone" {
  command = plan
  expect_failures = [
    output.mount,
    output.name,
    output.field,
    output.logical,
  ]

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[59].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[59].input.instance
    access   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[59].input.access
  }
}

run "rejects_undeclared_zone" {
  command = plan
  expect_failures = [
    output.mount,
    output.name,
    output.field,
    output.logical,
  ]

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[61].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[61].input.instance
    access   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[61].input.access
    zone     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[61].input.zone
  }
}

run "rejects_unknown_kind" {
  command = plan
  expect_failures = [
    output.mount,
    output.name,
    output.field,
    output.logical,
  ]

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[62].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[62].input.instance
    access   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[62].input.access
    zone     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[62].input.zone
    kind     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[62].input.kind
  }
}

run "rejects_undeclared_service" {
  command = plan
  expect_failures = [
    output.mount,
    output.name,
    output.field,
    output.logical,
  ]

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[60].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[60].input.instance
    access   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[60].input.access
  }
}

run "rejects_malformed_segment" {
  command = plan
  expect_failures = [
    output.mount,
    output.name,
    output.field,
    output.logical,
  ]

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[48].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[48].input.instance
    access   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[48].input.access
    zone     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[48].input.zone
  }
}

run "rejects_multiple_selectors" {
  command = plan
  expect_failures = [
    output.mount,
    output.name,
    output.field,
    output.logical,
  ]

  variables {
    service  = jsondecode(file("../../../tests/secret_path/cases.json")).cases[43].input.service
    instance = jsondecode(file("../../../tests/secret_path/cases.json")).cases[43].input.instance
    access   = jsondecode(file("../../../tests/secret_path/cases.json")).cases[43].input.access
    scope    = jsondecode(file("../../../tests/secret_path/cases.json")).cases[43].input.scope
    zone     = jsondecode(file("../../../tests/secret_path/cases.json")).cases[43].input.zone
  }
}
