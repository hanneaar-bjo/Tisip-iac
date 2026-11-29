variable "name_prefix" {
  type        = string
  description = "Prefiks som brukes i ressursnavn, f.eks. hab86-iac-dev."

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.name_prefix))
    error_message = "name_prefix kan bare inneholde små bokstaver, tall og bindestrek (3–20 tegn)."
  }
}


variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}

variable "subnet_address_project" {
  type    = list(string)
  default = ["10.0.1.0/24"]
}

#variable "ssh_source_prefix" {
#  type        = string
#  description = "Hvor SSH (port 22) er tillatt fra. Aldri \"*\"."
#  default     = "VirtualNetwork" # Azure-tag: bare trafikk fra eget VNet
#}