#!/usr/bin/env bats
# CLI-contract smoke tests for bin/secret-path under a bare python3 (-I -S: no
# site-packages, no user paths), proving it needs only the standard library and
# this repo's own filter plugin. No live OpenBao: the arrangement comes on stdin.

setup() {
  SECRET_PATH="$BATS_TEST_DIRNAME/../bin/secret-path"
  ARRANGEMENT='{"services":[{"zone":"int","service":"example-app","instances":["main"]}]}'
}

run_bare() {
  run bash -c 'printf "%s" "$1" | python3 -I -S "$2" "${@:3}" --arrangement -' _ "$ARRANGEMENT" "$SECRET_PATH" "$@"
}

@test "resolves a declared logical path" {
  run_bare --service example-app --instance main --access rw
  [ "$status" -eq 0 ]
  [ "$output" = "int/example-app/main/rw" ]
}

@test "builds the field name for a kind" {
  run_bare --service example-app --instance main --access rw --kind API_KEY --form field
  [ "$status" -eq 0 ]
  [ "$output" = "EXAMPLE_APP_MAIN_RW_API_KEY" ]
}

@test "refuses an undeclared service with the filter's reason" {
  run_bare --service nobody --instance main --access rw
  [ "$status" -ne 0 ]
  [[ "$output" == *"in 0 zones; exactly one is required"* ]]
}

@test "refuses an unknown access value with the filter's reason" {
  run_bare --service example-app --instance main --access bogus
  [ "$status" -ne 0 ]
  [[ "$output" == *"access must be one of ro, rw, or self"* ]]
}

@test "resolves a mirrored config leaf with the zone from the arrangement" {
  run_bare --config --service example-app --instance main --access rw --setting SERIAL_NUMBER
  [ "$status" -eq 0 ]
  [ "$output" = "config/int/example-app/main/rw" ]
}

@test "gives the mirrored config mount without a zone" {
  run_bare --config --service nobody --instance main --access rw --form mount
  [ "$status" -eq 0 ]
  [ "$output" = "config" ]
}

@test "builds a mirrored config field name without a zone" {
  run_bare --config --service nobody --instance main --access rw --setting SERIAL_NUMBER --form field
  [ "$status" -eq 0 ]
  [ "$output" = "NOBODY_MAIN_RW_SERIAL_NUMBER" ]
}

@test "refuses a mirrored config zone that differs from the declared one" {
  run_bare --config --zone ext-saas --service example-app --instance main --access rw --setting SERIAL_NUMBER
  [ "$status" -ne 0 ]
  [[ "$output" == *"is not the declared zone 'int'"* ]]
}
