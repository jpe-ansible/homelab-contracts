variable "guests" {
  description = "Group of each guest, keyed by guest name."
  type        = map(string)
  nullable    = false
}
