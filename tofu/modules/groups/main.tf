terraform {
  required_version = ">= 1.7.0"
}

locals {
  names = jsondecode(file("${path.module}/../../../schemas/groups-v1.json")).oneOf[*].const
}
