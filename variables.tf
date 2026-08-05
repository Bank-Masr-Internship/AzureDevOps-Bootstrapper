variable "organization_url" {
  type = string
}

variable "pat" {
  type      = string
  sensitive = true
}

variable "project_name" {
  type = string
}

variable "repo_name" {
  type = string
}
