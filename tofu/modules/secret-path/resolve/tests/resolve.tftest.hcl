run "accepted_request" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    service  = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[0].input.service
    instance = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[0].input.instance
    access   = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[0].input.access
    zone     = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[0].input.zone
  }

  assert {
    condition     = output.error == null && output.logical == jsondecode(file("../../../../tests/secret_path/cases.json")).cases[0].expected
    error_message = "the declared secret request should resolve without an error"
  }
}

run "refused_request" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    service  = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[45].input.service
    instance = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[45].input.instance
    access   = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[45].input.access
    zone     = jsondecode(file("../../../../tests/secret_path/cases.json")).cases[45].input.zone
  }

  assert {
    condition     = output.error != null && strcontains(output.error, "access or scope")
    error_message = "an access value outside the schema must be reported as an error"
  }
}

run "null_service_is_refused" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    service  = null
    instance = "main"
    access   = "ro"
  }

  assert {
    condition     = output.error != null && strcontains(output.error, "service must match")
    error_message = "a null service should be reported as invalid"
  }
}

run "null_instance_is_refused" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    service  = "example-app"
    instance = null
    access   = "ro"
  }

  assert {
    condition     = output.error != null && strcontains(output.error, "instance must match")
    error_message = "a null instance should be reported as invalid"
  }
}
