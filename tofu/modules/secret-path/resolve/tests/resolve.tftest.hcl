run "accepted_request" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    service  = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.service if case.name == "ordinary.logical"])
    instance = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.instance if case.name == "ordinary.logical"])
    access   = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.access if case.name == "ordinary.logical"])
    zone     = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.zone if case.name == "ordinary.logical"])
  }

  assert {
    condition     = output.error == null && output.logical == one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.expected if case.name == "ordinary.logical"])
    error_message = "the declared secret request should resolve without an error"
  }
}

run "refused_request" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    service  = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.service if case.name == "refuse.bad-access"])
    instance = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.instance if case.name == "refuse.bad-access"])
    access   = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.access if case.name == "refuse.bad-access"])
    zone     = one([for case in jsondecode(file("../../../../tests/secret_path/cases.json")).cases : case.input.zone if case.name == "refuse.bad-access"])
  }

  assert {
    condition     = output.error != null && strcontains(output.error, "access must be one of")
    error_message = "an access value outside the schema must be reported as an error"
  }
}

run "missing_zone_in_declaration_is_refused" {
  command = plan

  variables {
    document = jsonencode({
      services = [{
        service   = "example-app"
        instances = ["main"]
      }]
    })
    service  = "example-app"
    instance = "main"
    access   = "ro"
  }

  assert {
    condition     = output.error != null && strcontains(output.error, "missing its zone")
    error_message = "a declaration without a zone should return a resolver error"
  }
}

run "null_service_is_refused" {
  command = plan

  variables {
    document = jsonencode(jsondecode(file("../../../../tests/secret_path/cases.json")).arrangement)
    service  = null
    instance = "main"
    access   = "ro"
    zone     = "int"
  }

  assert {
    condition     = output.error != null && strcontains(output.error, "service must be a string matching")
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
    zone     = "int"
  }

  assert {
    condition     = output.error != null && strcontains(output.error, "instance must be a string matching")
    error_message = "a null instance should be reported as invalid"
  }
}
