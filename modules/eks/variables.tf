# variable "version" {
#   type    = string
#   default = "1.30"
# }

variable "public_subnet_ids" {
  type        = list(string)
  description = "Список публичных сабнетов из модуля VPC"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Список приватных сабнетов из модуля VPC"
}
