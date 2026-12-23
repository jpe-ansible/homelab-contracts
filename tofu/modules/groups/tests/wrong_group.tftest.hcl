# movies is not one of the 16 group names, so this plan has to fail.
run "a_guest_with_a_wrong_group" {
  command = plan

  variables {
    guests = { example-films = "movies" }
  }

  assert {
    condition     = length(output.tags) == 1
    error_message = "One guest gets one tag."
  }
}
