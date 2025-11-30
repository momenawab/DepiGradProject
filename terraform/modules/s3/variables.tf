variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "enable_versioning" {
  type = bool
}

variable "tags" {
  type    = map(string)
  default = {}
}
