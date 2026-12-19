data "vault_kv_secret_v2" "arrangement" {
  mount = var.arrangement_mount
  name  = var.arrangement_name
}

module "resolve" {
  source = "./resolve"

  # The arrangement is published configuration, not a secret value.
  document = nonsensitive(data.vault_kv_secret_v2.arrangement.data["document"])
  service  = var.service
  instance = var.instance
  access   = var.access
  scope    = var.scope
  config   = var.config
  kind     = var.kind
  setting  = var.setting
  zone     = var.zone
}
