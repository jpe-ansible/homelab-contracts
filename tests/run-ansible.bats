#!/usr/bin/env bats
# Tests for scripts/run-ansible. No live OpenBao, SSH agent, Nix or Ansible: curl, ssh-keygen, ssh-agent, ssh-add,
# nix, sleep and ansible-playbook are stubbed on PATH. The curl stub logs each request (method and URL only) and
# answers the OpenBao endpoints from fixtures. The ansible-playbook stub logs its arguments and the environment it
# receives. Real git runs for the checkout guard and the pinned checkout.

setup() {
  RUN_ANSIBLE="$BATS_TEST_DIRNAME/../scripts/run-ansible"
  unset BAO_ADDR SECRET_STORE_ADDR BAO_TOKEN SSH_CA_MOUNT SSH_CERT_TTL SSH_SIGNER_ROLE SSH_SIGNER_ROLE_ID
  unset SSH_SIGNER_SECRET_ID SSH_KNOWN_HOSTS PROXMOX_SSH_KEY_PATH PROXMOX_SSH_PRIVATE_KEY NIX_SHELL
  unset ALLOW_STALE_CHECKOUT ANSIBLE_SSH_COMMON_ARGS
  unset OPENBAO_APPROLE_SEMAPHORE_ROLE_ID OPENBAO_APPROLE_SEMAPHORE_SECRET_ID
  unset OPENBAO_APPROLE_ANSIBLE_ROLE_ID OPENBAO_APPROLE_ANSIBLE_SECRET_ID
  unset RUN_ANSIBLE_IDENTITIES RUN_ANSIBLE_STATIC_KEY_FALLBACK RUN_ANSIBLE_SSH_AGENT RUN_ANSIBLE_MERGE_KNOWN_HOSTS
  unset RUN_ANSIBLE_REVOKE_ATTEMPTS RUN_ANSIBLE_CHECKOUT_GUARD RUN_ANSIBLE_PIN_FILE RUN_ANSIBLE_PIN_DIR
  unset RUN_ANSIBLE_PIN_URL RUN_ANSIBLE_PIN_OPTIONAL RUN_ANSIBLE_LIMIT_LOCALHOST RUN_ANSIBLE_RECAP_CHECK
  unset RUN_ANSIBLE_PIN_PLAYBOOKS RUN_ANSIBLE_PIN_OPTIONAL_PLAYBOOKS RUN_ANSIBLE_EXPORT_CONVERGE_IDENTITY RUN_ANSIBLE_NO_SSH
  unset CONVERGE_ROLE_ID CONVERGE_SECRET_ID CONVERGE_IDENTITY RUN_ANSIBLE_SIGN_ROLE_ANSIBLE_CONVERGE
  unset OPENBAO_APPROLE_ANSIBLE_CONVERGE_ROLE_ID OPENBAO_APPROLE_ANSIBLE_CONVERGE_SECRET_ID
  unset OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_ROLE_ID OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_SECRET_ID
  unset OPENBAO_SEED_WRITER_TOKEN FIXTURE_WRITER_SECRET_ID FIXTURE_EXPECTED_SEED_WRITER_TOKEN
  unset RUN_ANSIBLE_LOG_DIR FIXTURE_REFUSED_ROLE FIXTURE_SIGN_FAIL FIXTURE_SIGN_FAIL_ROLE FIXTURE_REVOKE_FAILS FIXTURE_RECAP
  unset RUN_ANSIBLE_FALLBACK_ON_ERROR RUN_ANSIBLE_REQUIRE_RECAP RUN_ANSIBLE_RETIRING_IDENTITIES RUN_ANSIBLE_WARN_NO_ISSUER
  unset OPENBAO_APPROLE_APPROLE_ISSUER_ROLE_ID OPENBAO_APPROLE_APPROLE_ISSUER_SECRET_ID OPENBAO_PROVISIONING_TOKEN
  unset FIXTURE_ANSIBLE_EXIT FIXTURE_CONVERGE_CONF

  export HOME="$BATS_TEST_TMPDIR/home"
  mkdir -p "$HOME"
  export TMPDIR="$BATS_TEST_TMPDIR/tmp"
  mkdir -p "$TMPDIR"
  export FIXTURE_LOG="$BATS_TEST_TMPDIR/requests.log"
  export FIXTURE_RUN_LOG="$BATS_TEST_TMPDIR/run.log"
  export FIXTURE_ARGS_LOG="$BATS_TEST_TMPDIR/argv.log"
  export FIXTURE_REVOKE_LEFT="$BATS_TEST_TMPDIR/revoke-left"
  : > "$FIXTURE_LOG"
  : > "$FIXTURE_ARGS_LOG"

  STUB="$BATS_TEST_TMPDIR/stub"
  mkdir -p "$STUB"
  cat > "$STUB/curl" <<'SH'
#!/usr/bin/env bash
# Answers OpenBao endpoints from fixtures. Header values (tokens) are never logged.
set -euo pipefail
method=GET
url=""
data=""
write_out=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    -X) method="$2"; shift 2 ;;
    -H|--max-time|--output) shift 2 ;;
    -w) write_out="$2"; shift 2 ;;
    --data|--data-binary) method=POST; data=$(cat); shift 2 ;;
    -*) shift ;;
    *) url="$1"; shift ;;
  esac
done
path="/${url#*://*/}"
printf '%s %s\n' "$method" "$url" >> "$FIXTURE_LOG"
case "$method $path" in
  "POST /v1/auth/approle/login")
    role=$(jq -r '.role_id' <<<"$data")
    if [ "$role" = "${FIXTURE_REFUSED_ROLE:-}" ]; then
      printf '{"errors":["invalid role or secret ID"]}\n'
      [ -z "$write_out" ] || printf '403'
      exit 0
    fi
    printf '{"auth":{"client_token":"token-%s"}}\n' "$role"
    [ -z "$write_out" ] || printf '200'
    ;;
  "POST /v1/"*"/sign/"*)
    printf 'SIGN %s ttl=%s\n' "$path" "$(jq -r '.ttl' <<<"$data")" >> "$FIXTURE_LOG"
    if [ -n "${FIXTURE_SIGN_FAIL:-}" ] || [ "${path##*/}" = "${FIXTURE_SIGN_FAIL_ROLE:-}" ]; then
      exit 22
    fi
    printf '{"data":{"signed_key":"cert-for-%s"}}\n' "${path##*/}"
    ;;
  "POST /v1/auth/token/revoke-self")
    left=${FIXTURE_REVOKE_FAILS:-0}
    if [ -f "$FIXTURE_REVOKE_LEFT" ]; then
      left=$(cat "$FIXTURE_REVOKE_LEFT")
    fi
    if [ "$left" -gt 0 ]; then
      echo $((left - 1)) > "$FIXTURE_REVOKE_LEFT"
      exit 22
    fi
    echo 0 > "$FIXTURE_REVOKE_LEFT"
    printf '{}\n'
    ;;
  "GET /v1/config/data/ssh/converge")
    [ -n "${FIXTURE_CONVERGE_CONF:-}" ] || exit 22
    printf '%s\n' "$FIXTURE_CONVERGE_CONF"
    ;;
  "GET /v1/"*"/public_key")
    printf 'ssh-ed25519 AAAACA\n'
    ;;
  *) exit 22 ;;
esac
SH
  cat > "$STUB/ssh-keygen" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
if [ "${1:-}" = "-lf" ]; then
  printf '256 SHA256:CAFP no comment (ED25519)\n'
  exit 0
fi
out=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    -f) out="$2"; shift 2 ;;
    *) shift ;;
  esac
done
printf 'PRIVATE-KEY-FIXTURE\n' > "$out"
printf 'ssh-ed25519 AAAAFIXTURE run-ansible\n' > "$out.pub"
SH
  cat > "$STUB/ssh-agent" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
if [ "${1:-}" = "-k" ]; then
  printf 'ssh-agent -k\n' >> "$FIXTURE_LOG"
  exit 0
fi
printf 'SSH_AUTH_SOCK=/tmp/run-ansible-agent-fixture; export SSH_AUTH_SOCK;\n'
printf 'ssh-agent -s\n' >> "$FIXTURE_LOG"
SH
  cat > "$STUB/ssh-add" <<'SH'
#!/usr/bin/env bash
cat > /dev/null
printf 'ssh-add\n' >> "$FIXTURE_LOG"
SH
  cat > "$STUB/nix" <<'SH'
#!/usr/bin/env bash
printf 'nix' >> "$FIXTURE_LOG"
printf ' [%s]' "$@" >> "$FIXTURE_LOG"
printf '\n' >> "$FIXTURE_LOG"
SH
  cat > "$STUB/bao-approle" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
if [[ -n ${FIXTURE_WRITER_SECRET_ID:-} && " $* " == *"$FIXTURE_WRITER_SECRET_ID"* ]]; then
  printf 'secret-id-in-argv\n' >> "$FIXTURE_ARGS_LOG"
fi
if [[ ${1:-} != login ]]; then
  exit 64
fi
role=${BAO_APPROLE_ROLE_ID:-}
printf 'POST %s/v1/auth/approle/login\n' "${BAO_ADDR:-}" >> "$FIXTURE_LOG"
printf 'LOGIN role=%s\n' "$role" >> "$FIXTURE_LOG"
if [[ -n ${FIXTURE_REFUSED_ROLE:-} && $role == "$FIXTURE_REFUSED_ROLE" ]]; then
  printf 'AppRole login rejected: invalid role or secret ID\n' >&2
  exit 22
fi
printf 'token-%s\n' "$role"
SH
  cat > "$STUB/ansible-playbook" <<'SH'
#!/usr/bin/env bash
set -euo pipefail
if [[ -n ${FIXTURE_WRITER_SECRET_ID:-} && " $* " == *"$FIXTURE_WRITER_SECRET_ID"* ]]; then
  printf 'secret-id-in-argv\n' >> "$FIXTURE_ARGS_LOG"
fi
{
  printf 'ansible-playbook'
  printf ' [%s]' "$@"
  printf '\n'
  printf 'key=%s\n' "${PROXMOX_SSH_KEY_PATH:-}"
  printf 'common=%s\n' "${ANSIBLE_SSH_COMMON_ARGS:-}"
  printf 'bao_token=%s\n' "${BAO_TOKEN:+set}"
  printf 'host_key_checking=%s\n' "${ANSIBLE_HOST_KEY_CHECKING:-}"
  printf 'known_hosts_file=%s\n' "${SSH_KNOWN_HOSTS_FILE:-}"
  grep '^@' "${SSH_KNOWN_HOSTS_FILE:-/dev/null}" || true
  printf 'converge=%s:%s:%s\n' "${CONVERGE_IDENTITY:-}" "${CONVERGE_ROLE_ID:-}" "${CONVERGE_SECRET_ID:+set}"
  if [[ -z ${OPENBAO_SEED_WRITER_TOKEN:-} ]]; then
    printf 'seed_writer=unset\n'
  elif [[ ${OPENBAO_SEED_WRITER_TOKEN} == "${FIXTURE_EXPECTED_SEED_WRITER_TOKEN:-}" ]]; then
    printf 'seed_writer=expected\n'
  else
    printf 'seed_writer=unexpected\n'
  fi
} >> "$FIXTURE_RUN_LOG"
printf 'PLAYBOOK-OUTPUT\n'
printf '%b' "${FIXTURE_RECAP:-}"
exit "${FIXTURE_ANSIBLE_EXIT:-0}"
SH
  cat > "$STUB/sleep" <<'SH'
#!/usr/bin/env bash
exit 0
SH
  chmod +x "$STUB"/*
  export PATH="$STUB:$BATS_TEST_DIRNAME/../bin:$PATH"

  REPO="$BATS_TEST_TMPDIR/repo"
  git init -q -b main "$REPO"
  printf 'tracked\n' > "$REPO/tracked.txt"
  git -C "$REPO" add tracked.txt
  git -C "$REPO" -c user.name=test -c user.email=test@example.test commit -q -m init
  cd "$REPO"
}

static_key() {
  printf 'static-key\n' > "$BATS_TEST_TMPDIR/static_key"
  export PROXMOX_SSH_KEY_PATH="$BATS_TEST_TMPDIR/static_key"
}

signer_env() {
  export BAO_ADDR=https://bao.fixture SSH_SIGNER_ROLE_ID=signer-role SSH_SIGNER_SECRET_ID=signer-secret
  export SSH_CA_MOUNT=ssh-client-ca SSH_SIGNER_ROLE=automation-signer
}

semaphore_env() {
  export BAO_ADDR=https://bao.fixture
  export OPENBAO_APPROLE_SEMAPHORE_ROLE_ID=semaphore-role OPENBAO_APPROLE_SEMAPHORE_SECRET_ID=semaphore-secret
}

ansible_env() {
  export BAO_ADDR=https://bao.fixture
  export OPENBAO_APPROLE_ANSIBLE_ROLE_ID=ansible-role OPENBAO_APPROLE_ANSIBLE_SECRET_ID=ansible-secret
}

with_origin() {
  git init -q --bare "$BATS_TEST_TMPDIR/origin.git"
  git -C "$REPO" remote add origin "$BATS_TEST_TMPDIR/origin.git"
  git -C "$REPO" push -q origin main
}

@test "no arguments prints usage and exits 64" {
  run "$RUN_ANSIBLE"
  [ "$status" -eq 64 ]
  [[ $output == *"Usage:"* ]]
}

@test "no identity and no static key refuses before running ansible" {
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"no SSH auth available"* ]]
  [ ! -s "$FIXTURE_RUN_LOG" ]
}

@test "a static key file runs the playbook with that key and does not contact OpenBao" {
  static_key
  run "$RUN_ANSIBLE" site.yml --limit vms
  [ "$status" -eq 0 ]
  grep -Fqx "key=$BATS_TEST_TMPDIR/static_key" "$FIXTURE_RUN_LOG"
  [ ! -s "$FIXTURE_LOG" ]
}

@test "the signer identity mints a certificate, runs with it, and removes it on exit" {
  signer_env
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"authenticated as: signer"* ]]
  grep -Fq 'POST https://bao.fixture/v1/auth/approle/login' "$FIXTURE_LOG"
  grep -Fqx 'SIGN /v1/ssh-client-ca/sign/automation-signer ttl=1h' "$FIXTURE_LOG"
  grep -Fq 'POST https://bao.fixture/v1/auth/token/revoke-self' "$FIXTURE_LOG"
  key=$(sed -n 's/^key=//p' "$FIXTURE_RUN_LOG")
  [ -n "$key" ]
  [ ! -e "$key" ]
}

@test "the signer identity without SSH_CA_MOUNT is refused" {
  signer_env
  unset SSH_CA_MOUNT
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"SSH_CA_MOUNT"* ]]
}

@test "the semaphore identity signs with automation-semaphore" {
  semaphore_env
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx 'SIGN /v1/ssh-client-ca/sign/automation-semaphore ttl=1h' "$FIXTURE_LOG"
}

@test "a refused login stops the run unless the identity is marked to fall through" {
  semaphore_env
  ansible_env
  export FIXTURE_REFUSED_ROLE=semaphore-role
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"AppRole login refused for identity: semaphore"* ]]
  [ ! -s "$FIXTURE_RUN_LOG" ]
  ! grep -Fq 'automation-ansible' "$FIXTURE_LOG"
}

@test "a refused login falls through to the next identity when its name is marked with a question mark" {
  semaphore_env
  ansible_env
  export FIXTURE_REFUSED_ROLE=semaphore-role RUN_ANSIBLE_IDENTITIES='signer,semaphore?,ansible'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"WARNING: AppRole login refused for identity: semaphore"* ]]
  [[ $output == *"authenticated as: ansible"* ]]
  grep -Fqx 'SIGN /v1/ssh-client-ca/sign/automation-ansible ttl=1h' "$FIXTURE_LOG"
}

@test "a certificate signing failure stops the run before ansible-playbook" {
  semaphore_env
  export FIXTURE_SIGN_FAIL=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"could not be minted"* ]]
  [ ! -s "$FIXTURE_RUN_LOG" ]
}

@test "RUN_ANSIBLE_STATIC_KEY_FALLBACK runs with the static key after a failed mint" {
  semaphore_env
  static_key
  export FIXTURE_SIGN_FAIL=1 RUN_ANSIBLE_STATIC_KEY_FALLBACK=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"using PROXMOX_SSH_KEY_PATH"* ]]
  grep -Fqx "key=$BATS_TEST_TMPDIR/static_key" "$FIXTURE_RUN_LOG"
}

@test "SECRET_STORE_ADDR takes precedence over BAO_ADDR" {
  semaphore_env
  export BAO_ADDR=https://old.fixture SECRET_STORE_ADDR=https://bao.fixture
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  ! grep -Fq 'old.fixture' "$FIXTURE_LOG"
  grep -Fq 'https://bao.fixture/v1/auth/approle/login' "$FIXTURE_LOG"
}

@test "a caller BAO_TOKEN is kept and only the runner token is revoked" {
  signer_env
  export BAO_TOKEN=caller-token
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [ "$(grep -c 'revoke-self' "$FIXTURE_LOG")" -eq 1 ]
  grep -Fqx 'bao_token=set' "$FIXTURE_RUN_LOG"
}

@test "SSH_KNOWN_HOSTS pins host keys with strict checking and never reads the user's known_hosts" {
  static_key
  export SSH_KNOWN_HOSTS='pin.example ssh-ed25519 AAAAPIN'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fq 'StrictHostKeyChecking=yes' "$FIXTURE_RUN_LOG"
  grep -Fq 'GlobalKnownHostsFile=/dev/null' "$FIXTURE_RUN_LOG"
  [ ! -e "$HOME/.ssh/known_hosts" ]
}

@test "SSH_KNOWN_HOSTS forces Ansible host key checking on" {
  static_key
  export SSH_KNOWN_HOSTS='pin.example ssh-ed25519 AAAAPIN' ANSIBLE_HOST_KEY_CHECKING=False
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fxq 'host_key_checking=True' "$FIXTURE_RUN_LOG"
}

@test "an invalid RUN_ANSIBLE_REVOKE_ATTEMPTS fails before the playbook runs" {
  static_key
  export RUN_ANSIBLE_REVOKE_ATTEMPTS=abc
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"must be a positive integer"* ]]
  [ ! -s "$FIXTURE_RUN_LOG" ]
}

@test "RUN_ANSIBLE_MERGE_KNOWN_HOSTS replaces a stale pinned line and keeps other lines once" {
  static_key
  mkdir -p "$HOME/.ssh"
  printf 'pin.example ssh-ed25519 STALE\nother.example ssh-ed25519 KEEP\nother.example ssh-ed25519 KEEP\n' \
    > "$HOME/.ssh/known_hosts"
  export SSH_KNOWN_HOSTS='pin.example ssh-ed25519 FRESH' RUN_ANSIBLE_MERGE_KNOWN_HOSTS=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [ "$(grep -c 'pin.example' "$HOME/.ssh/known_hosts")" -eq 1 ]
  grep -Fqx 'pin.example ssh-ed25519 FRESH' "$HOME/.ssh/known_hosts"
  [ "$(grep -c 'other.example' "$HOME/.ssh/known_hosts")" -eq 1 ]
}

@test "PROXMOX_SSH_PRIVATE_KEY is ignored unless RUN_ANSIBLE_SSH_AGENT is set" {
  export PROXMOX_SSH_PRIVATE_KEY=fixture-private-key
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"no SSH auth available"* ]]
  [ ! -s "$FIXTURE_LOG" ]
}

@test "RUN_ANSIBLE_SSH_AGENT loads the key into a private agent and stops the agent on exit" {
  export PROXMOX_SSH_PRIVATE_KEY=fixture-private-key RUN_ANSIBLE_SSH_AGENT=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx 'ssh-add' "$FIXTURE_LOG"
  grep -Fqx 'ssh-agent -k' "$FIXTURE_LOG"
  grep -Fqx 'key=' "$FIXTURE_RUN_LOG"
}

@test "RUN_ANSIBLE_REVOKE_ATTEMPTS retries a failed revoke until one succeeds" {
  signer_env
  export FIXTURE_REVOKE_FAILS=2 RUN_ANSIBLE_REVOKE_ATTEMPTS=3
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [ "$(grep -c 'revoke-self' "$FIXTURE_LOG")" -eq 3 ]
}

@test "a failed revoke with the default single attempt only warns and keeps the exit status" {
  signer_env
  export FIXTURE_REVOKE_FAILS=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"could not revoke the runner-owned OpenBao token"* ]]
  [ "$(grep -c 'revoke-self' "$FIXTURE_LOG")" -eq 1 ]
}

@test "the checkout guard is off by default, so a dirty checkout still runs" {
  static_key
  printf 'edit\n' >> tracked.txt
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
}

@test "the checkout guard refuses tracked edits unless ALLOW_STALE_CHECKOUT is set" {
  static_key
  with_origin
  printf 'edit\n' >> tracked.txt
  export RUN_ANSIBLE_CHECKOUT_GUARD=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"uncommitted changes to tracked files"* ]]
  [ ! -s "$FIXTURE_RUN_LOG" ]
  export ALLOW_STALE_CHECKOUT=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
}

# Leave the checkout one commit behind origin; the missing commit changes file $1.
one_commit_behind() {
  static_key
  with_origin
  printf 'second\n' >> "$1"
  git -C "$REPO" add "$1"
  git -C "$REPO" -c user.name=test -c user.email=test@example.test commit -q -m second
  git -C "$REPO" push -q origin main
  git -C "$REPO" reset -q --hard HEAD~1
  export RUN_ANSIBLE_CHECKOUT_GUARD=1
}

@test "the checkout guard moves a clean checkout that is only behind forward and runs" {
  one_commit_behind tracked.txt
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [ "$(git -C "$REPO" rev-parse HEAD)" = "$(git -C "$REPO" rev-parse origin/main)" ]
  [ -s "$FIXTURE_RUN_LOG" ]
}

@test "the checkout guard refuses a checkout behind a changed requirements file" {
  one_commit_behind requirements.yml
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"1 behind, 0 ahead"* ]]
  [ ! -s "$FIXTURE_RUN_LOG" ]
}

@test "the checkout guard refuses a checkout that is behind with tracked edits or has its own commit" {
  one_commit_behind tracked.txt
  printf 'edit\n' >> tracked.txt
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"1 behind, 0 ahead"* ]]
  git -C "$REPO" -c user.name=test -c user.email=test@example.test commit -q -a -m own
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"1 behind, 1 ahead"* ]]
  [ ! -s "$FIXTURE_RUN_LOG" ]
}

@test "RUN_ANSIBLE_PIN_FILE checks out the pinned commit into the pin directory" {
  static_key
  pinsource="$BATS_TEST_TMPDIR/pin-source"
  git init -q -b main "$pinsource"
  printf 'pinned\n' > "$pinsource/content.txt"
  git -C "$pinsource" add content.txt
  git -C "$pinsource" -c user.name=test -c user.email=test@example.test commit -q -m pinned
  sha=$(git -C "$pinsource" rev-parse HEAD)
  printf '%s\n' "$sha" > "$REPO/pinned-file"
  export RUN_ANSIBLE_PIN_FILE=pinned-file RUN_ANSIBLE_PIN_DIR=pinned-checkout RUN_ANSIBLE_PIN_URL="$pinsource"
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [ "$(git -C "$REPO/pinned-checkout" rev-parse HEAD)" = "$sha" ]
  [ -f "$REPO/pinned-checkout/content.txt" ]
}

@test "RUN_ANSIBLE_PIN_PLAYBOOKS makes a failed matching checkout fatal" {
  static_key
  printf 'not-a-commit\n' > "$REPO/bad-pin"
  export RUN_ANSIBLE_PIN_FILE=bad-pin RUN_ANSIBLE_PIN_DIR=required-checkout RUN_ANSIBLE_PIN_URL="$BATS_TEST_TMPDIR/none"
  export RUN_ANSIBLE_PIN_PLAYBOOKS=site.yml
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"40-character lowercase hexadecimal"* ]]
  [[ $output == *"pinned checkout failed"* ]]
}

@test "RUN_ANSIBLE_PIN_OPTIONAL_PLAYBOOKS warns and continues on a matching checkout failure" {
  static_key
  printf 'not-a-commit\n' > "$REPO/bad-pin"
  mkdir -p "$REPO/optional-checkout"
  printf 'stale\n' > "$REPO/optional-checkout/content.txt"
  export RUN_ANSIBLE_PIN_FILE=bad-pin RUN_ANSIBLE_PIN_DIR=optional-checkout RUN_ANSIBLE_PIN_URL="$BATS_TEST_TMPDIR/none"
  export RUN_ANSIBLE_PIN_OPTIONAL_PLAYBOOKS=site.yml
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"40-character lowercase hexadecimal"* ]]
  [[ $output == *"removed the pin directory and continuing without it (RUN_ANSIBLE_PIN_OPTIONAL_PLAYBOOKS includes this playbook)"* ]]
  [ ! -e "$REPO/optional-checkout" ]
}

@test "an unlisted playbook skips pin checkout when a per-playbook list is set" {
  static_key
  printf 'not-a-commit\n' > "$REPO/bad-pin"
  export RUN_ANSIBLE_PIN_FILE=bad-pin RUN_ANSIBLE_PIN_DIR=unlisted-checkout RUN_ANSIBLE_PIN_URL="$BATS_TEST_TMPDIR/none"
  export RUN_ANSIBLE_PIN_PLAYBOOKS=other.yml
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output != *"pinned checkout failed"* ]]
  [ ! -e "$REPO/unlisted-checkout" ]
}

@test "empty per-playbook pin lists keep the global pinned checkout" {
  static_key
  printf 'not-a-commit\n' > "$REPO/bad-pin"
  export RUN_ANSIBLE_PIN_FILE=bad-pin RUN_ANSIBLE_PIN_DIR=empty-list-checkout RUN_ANSIBLE_PIN_URL="$BATS_TEST_TMPDIR/none"
  export RUN_ANSIBLE_PIN_PLAYBOOKS= RUN_ANSIBLE_PIN_OPTIONAL_PLAYBOOKS=
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"pinned checkout failed"* ]]
}

@test "a malformed pin file fails the run, and RUN_ANSIBLE_PIN_OPTIONAL only warns" {
  static_key
  printf 'not-a-commit\n' > "$REPO/bad-pin"
  export RUN_ANSIBLE_PIN_FILE=bad-pin RUN_ANSIBLE_PIN_DIR=bad-checkout RUN_ANSIBLE_PIN_URL="$BATS_TEST_TMPDIR/none"
  mkdir -p "$REPO/bad-checkout"
  printf 'stale\n' > "$REPO/bad-checkout/content.txt"
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"40-character lowercase hexadecimal"* ]]
  [ -e "$REPO/bad-checkout/content.txt" ]
  export RUN_ANSIBLE_PIN_OPTIONAL=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"removed the pin directory and continuing without it (RUN_ANSIBLE_PIN_OPTIONAL is set)"* ]]
  [ ! -e "$REPO/bad-checkout" ]
}

@test "optional pin cleanup refuses empty, absolute, parent-traversing, and symlinked paths" {
  static_key
  printf 'not-a-commit\n' > "$REPO/bad-pin"
  outside="$BATS_TEST_TMPDIR/outside-checkout"
  mkdir -p "$outside"
  printf 'stale\n' > "$outside/content.txt"
  ln -s "$outside" "$REPO/pin-link"
  export RUN_ANSIBLE_PIN_FILE=bad-pin RUN_ANSIBLE_PIN_URL="$BATS_TEST_TMPDIR/none" RUN_ANSIBLE_PIN_OPTIONAL=1
  for unsafe_dir in "" "$outside" ../outside-checkout pin-link/nested; do
    export RUN_ANSIBLE_PIN_DIR="$unsafe_dir"
    run "$RUN_ANSIBLE" site.yml
    [ "$status" -eq 1 ]
    [[ $output == *"refusing to remove"* ]]
    [ -e "$outside/content.txt" ]
    [ ! -s "$FIXTURE_RUN_LOG" ]
  done
}

@test "RUN_ANSIBLE_LIMIT_LOCALHOST appends localhost to the final --limit" {
  static_key
  export RUN_ANSIBLE_LIMIT_LOCALHOST=1
  run "$RUN_ANSIBLE" site.yml --limit vms
  [ "$status" -eq 0 ]
  grep -Fqx 'ansible-playbook [site.yml] [--limit] [vms] [--limit] [vms,localhost]' "$FIXTURE_RUN_LOG"
}

@test "without RUN_ANSIBLE_LIMIT_LOCALHOST the arguments pass through unchanged" {
  static_key
  run "$RUN_ANSIBLE" site.yml --limit vms
  [ "$status" -eq 0 ]
  grep -Fqx 'ansible-playbook [site.yml] [--limit] [vms]' "$FIXTURE_RUN_LOG"
}

@test "the recap check fails when a non-localhost limit matched no host" {
  static_key
  export RUN_ANSIBLE_RECAP_CHECK=1
  export FIXTURE_RECAP='PLAY RECAP *********\nlocalhost : ok=2 changed=0 unreachable=0 failed=0\n'
  run "$RUN_ANSIBLE" site.yml --limit vms
  [ "$status" -eq 1 ]
  [[ $output == *"asked for hosts beyond localhost"* ]]
}

@test "the recap check passes when the limited host appears in the recap" {
  static_key
  export RUN_ANSIBLE_RECAP_CHECK=1
  export FIXTURE_RECAP='PLAY RECAP *********\nvms : ok=3 changed=0 unreachable=0 failed=0\n'
  run "$RUN_ANSIBLE" site.yml --limit vms
  [ "$status" -eq 0 ]
}

@test "the recap check fails when a host reports failed or unreachable" {
  static_key
  export RUN_ANSIBLE_RECAP_CHECK=1
  export FIXTURE_RECAP='PLAY RECAP *********\nvms : ok=1 changed=0 unreachable=0 failed=1\n'
  run "$RUN_ANSIBLE" site.yml --limit vms
  [ "$status" -eq 1 ]
  [[ $output == *"failed or unreachable hosts"* ]]
}

@test "the recap check fails a limited run that printed no play recap" {
  static_key
  export RUN_ANSIBLE_RECAP_CHECK=1
  run "$RUN_ANSIBLE" site.yml --limit vms
  [ "$status" -eq 1 ]
  [[ $output == *"before Ansible printed a play recap"* ]]
}

@test "RUN_ANSIBLE_LOG_DIR keeps the run output in a log file" {
  static_key
  export RUN_ANSIBLE_LOG_DIR="$BATS_TEST_TMPDIR/logs"
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  log=$(ls "$RUN_ANSIBLE_LOG_DIR"/*-site.log)
  grep -Fq 'PLAYBOOK-OUTPUT' "$log"
  [[ $output == *"Run log: $RUN_ANSIBLE_LOG_DIR"* ]]
}

@test "NIX_SHELL runs ansible-playbook through nix develop" {
  static_key
  export NIX_SHELL="$BATS_TEST_TMPDIR/flake"
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx "nix [develop] [$NIX_SHELL] [--command] [ansible-playbook] [site.yml]" "$FIXTURE_LOG"
}

@test "the playbook exit status is returned" {
  static_key
  export FIXTURE_ANSIBLE_EXIT=4
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 4 ]
}

@test "RUN_ANSIBLE_IDENTITIES rejects a name that is not a lowercase identifier" {
  static_key
  export RUN_ANSIBLE_IDENTITIES='signer,Bad_Name'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"must be a lowercase name"* ]]
}

@test "RUN_ANSIBLE_FALLBACK_ON_ERROR lets a marked identity fall through on a signing failure" {
  semaphore_env
  ansible_env
  export FIXTURE_SIGN_FAIL_ROLE=automation-semaphore RUN_ANSIBLE_IDENTITIES='signer,semaphore?,ansible'
  export RUN_ANSIBLE_FALLBACK_ON_ERROR=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"certificate mint failed for identity: semaphore"* ]]
  grep -Fqx 'SIGN /v1/ssh-client-ca/sign/automation-ansible ttl=1h' "$FIXTURE_LOG"
}

@test "without RUN_ANSIBLE_FALLBACK_ON_ERROR a signing failure stops even a marked identity" {
  semaphore_env
  ansible_env
  export FIXTURE_SIGN_FAIL_ROLE=automation-semaphore RUN_ANSIBLE_IDENTITIES='signer,semaphore?,ansible'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [ ! -s "$FIXTURE_RUN_LOG" ]
}

@test "RUN_ANSIBLE_RETIRING_IDENTITIES warns when a retiring identity mints the certificate" {
  ansible_env
  export RUN_ANSIBLE_RETIRING_IDENTITIES=ansible
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"converging as the ansible AppRole, which is being retired"* ]]
}

@test "the converge identity is not exported by default" {
  ansible_env
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -qx 'converge=::' "$FIXTURE_RUN_LOG"
}

@test "RUN_ANSIBLE_EXPORT_CONVERGE_IDENTITY exports the pair that minted the certificate" {
  semaphore_env
  ansible_env
  export FIXTURE_REFUSED_ROLE=semaphore-role RUN_ANSIBLE_IDENTITIES='semaphore?,ansible'
  export RUN_ANSIBLE_EXPORT_CONVERGE_IDENTITY=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -qx 'converge=ansible:ansible-role:set' "$FIXTURE_RUN_LOG"
}

@test "ansible-converge-writer credentials export the minted token to the playbook" {
  signer_env
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_ROLE_ID=writer-role
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_SECRET_ID=writer-secret-id
  export FIXTURE_EXPECTED_SEED_WRITER_TOKEN=token-writer-role
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx 'LOGIN role=writer-role' "$FIXTURE_LOG"
  grep -Fqx 'seed_writer=expected' "$FIXTURE_RUN_LOG"
}

@test "missing seed-writer credentials leave the token unset and the run succeeds" {
  static_key
  export OPENBAO_SEED_WRITER_TOKEN=stale-token
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx 'seed_writer=unset' "$FIXTURE_RUN_LOG"
  run grep -Fq 'LOGIN role=' "$FIXTURE_LOG"
  [ "$status" -ne 0 ]
}

@test "a failed seed-writer login warns and continues without a token" {
  static_key
  export BAO_ADDR=https://bao.fixture
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_ROLE_ID=writer-role
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_SECRET_ID=writer-secret-id
  export FIXTURE_REFUSED_ROLE=writer-role
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"WARNING: AppRole login failed for ansible-converge-writer"* ]]
  grep -Fqx 'seed_writer=unset' "$FIXTURE_RUN_LOG"
}

@test "the seed-writer secret ID never appears in a stub's argv" {
  static_key
  export BAO_ADDR=https://bao.fixture
  export FIXTURE_WRITER_SECRET_ID=writer-secret-id
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_ROLE_ID=writer-role
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_WRITER_SECRET_ID="$FIXTURE_WRITER_SECRET_ID"
  export FIXTURE_EXPECTED_SEED_WRITER_TOKEN=token-writer-role
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [ ! -s "$FIXTURE_ARGS_LOG" ]
  [[ $output != *"$FIXTURE_WRITER_SECRET_ID"* ]]
  grep -Fqx 'seed_writer=expected' "$FIXTURE_RUN_LOG"
}

@test "RUN_ANSIBLE_SIGN_ROLE_<NAME> overrides the CA role for that identity only" {
  export BAO_ADDR=https://bao.fixture
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_ROLE_ID=converge-role OPENBAO_APPROLE_ANSIBLE_CONVERGE_SECRET_ID=converge-secret
  export RUN_ANSIBLE_IDENTITIES=ansible-converge RUN_ANSIBLE_SIGN_ROLE_ANSIBLE_CONVERGE=automation-ansible
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx 'SIGN /v1/ssh-client-ca/sign/automation-ansible ttl=1h' "$FIXTURE_LOG"
  ! grep -Fq 'sign/automation-ansible-converge' "$FIXTURE_LOG"
}

@test "an identity without a sign-role override signs as automation-<name>" {
  export BAO_ADDR=https://bao.fixture
  export OPENBAO_APPROLE_ANSIBLE_CONVERGE_ROLE_ID=converge-role OPENBAO_APPROLE_ANSIBLE_CONVERGE_SECRET_ID=converge-secret
  export RUN_ANSIBLE_IDENTITIES=ansible-converge
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx 'SIGN /v1/ssh-client-ca/sign/automation-ansible-converge ttl=1h' "$FIXTURE_LOG"
}

@test "RUN_ANSIBLE_NO_SSH runs the playbook without any SSH auth" {
  export RUN_ANSIBLE_NO_SSH=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"No SSH auth: RUN_ANSIBLE_NO_SSH is set"* ]]
  grep -q '^ansible-playbook \[site.yml\]' "$FIXTURE_RUN_LOG"
  grep -qx 'key=' "$FIXTURE_RUN_LOG"
}

@test "RUN_ANSIBLE_NO_SSH skips the certificate mint even when an identity is configured" {
  ansible_env
  export RUN_ANSIBLE_NO_SSH=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  ! grep -Eq 'approle/login|/sign/' "$FIXTURE_LOG"
}

@test "without RUN_ANSIBLE_NO_SSH a run with no SSH auth still fails" {
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -ne 0 ]
  [[ $output == *"no SSH auth available"* ]]
}

@test "RUN_ANSIBLE_WARN_NO_ISSUER warns when the issuer pair is missing" {
  semaphore_env
  export RUN_ANSIBLE_WARN_NO_ISSUER=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"no AppRole issuer credentials in this environment"* ]]
}

@test "RUN_ANSIBLE_REQUIRE_RECAP fails an unlimited run that printed no play recap" {
  static_key
  export RUN_ANSIBLE_RECAP_CHECK=1 RUN_ANSIBLE_REQUIRE_RECAP=1
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 1 ]
  [[ $output == *"ended before Ansible printed a play recap"* ]]
}

@test "SSH_KNOWN_HOSTS exports the per-run pin file path" {
  static_key
  export SSH_KNOWN_HOSTS='pin.example ssh-ed25519 AAAAPIN'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Eq '^known_hosts_file=.+/known_hosts$' "$FIXTURE_RUN_LOG"
}

converge_conf() {
  export FIXTURE_CONVERGE_CONF="{\"data\":{\"data\":{\"cert_authority_hosts\":\"*.pin.example\",\"ca_fingerprint\":\"$1\"}}}"
}

@test "a matching host CA fingerprint adds one host-CA line to the per-run pin" {
  signer_env
  converge_conf SHA256:CAFP
  export SSH_KNOWN_HOSTS='pin.example ssh-ed25519 AAAAPIN'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  grep -Fqx '@cert-authority *.pin.example ssh-ed25519 AAAACA' "$FIXTURE_RUN_LOG"
}

@test "a mismatched host CA fingerprint warns and adds no host-CA line" {
  signer_env
  converge_conf SHA256:OTHER
  export SSH_KNOWN_HOSTS='pin.example ssh-ed25519 AAAAPIN'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  [[ $output == *"does not match the configured fingerprint"* ]]
  ! grep -q '^@' "$FIXTURE_RUN_LOG"
}

@test "an unreadable converge config adds no host-CA line" {
  signer_env
  export SSH_KNOWN_HOSTS='pin.example ssh-ed25519 AAAAPIN'
  run "$RUN_ANSIBLE" site.yml
  [ "$status" -eq 0 ]
  ! grep -q '^@' "$FIXTURE_RUN_LOG"
}
