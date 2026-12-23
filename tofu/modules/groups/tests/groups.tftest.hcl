run "a_guest_gets_the_tag_of_its_group" {
  command = plan

  variables {
    guests = { example-films = "media", example-db = "database" }
  }

  assert {
    condition     = output.tags == { example-films = "group-media", example-db = "group-database" }
    error_message = "The tag must be the group's name with the prefix group-."
  }
}

run "an_unknown_group_is_refused" {
  command = plan

  variables {
    guests = { example-films = "movies" }
  }

  expect_failures = [output.tags]
}

run "a_guest_without_a_group_is_refused" {
  command = plan

  variables {
    guests = { example-films = null }
  }

  expect_failures = [output.tags]
}
