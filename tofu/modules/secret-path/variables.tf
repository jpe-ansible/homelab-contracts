variable "service" {
  description = "Declared service segment."
  type        = string
}

variable "instance" {
  description = "Declared service instance segment."
  type        = string
}

variable "access" {
  description = "Ordinary secret access level: ro, rw, or self."
  type        = string
  default     = null
}

variable "scope" {
  description = "Admin secret scope: admin, management, owner, or root."
  type        = string
  default     = null
}

variable "config" {
  description = "Select a config path when true."
  type        = bool
  default     = false
}

variable "kind" {
  description = "Optional schema-defined secret field kind."
  type        = string
  default     = null
}

variable "setting" {
  description = "Optional schema-defined config field setting."
  type        = string
  default     = null
}

variable "zone" {
  description = "Optional declared zone; it must match the arrangement."
  type        = string
  default     = null
}

variable "arrangement_mount" {
  description = "KV v2 mount that stores the secrets arrangement."
  type        = string
  default     = "config"
}

variable "arrangement_name" {
  description = "Mount-relative name of the secrets arrangement."
  type        = string
  default     = "openbao/arrangement"
}
