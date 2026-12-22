variable "project_name" {
  type        = string
  description = "Nome do projeto"
  default     = "lab-eks"
}

variable "region" {
  type        = string
  description = "Região onde seram provisionado os recursos"
  default     = "us-east-1"
}


variable "vpc_cidr" {
  type        = string
  description = "CIDR padrão da VPC"
}

variable "vpc_additional_cidr" {
  type        = list(string)
  description = "CIDR adicional da VPC (Para os Pods)"
}

variable "public_subnets" {
  type = list(object({
    name              = string
    cidr              = string
    availability_zone = string
  }))
  description = "Valores as subnets publicas do ambiente"
}

variable "private_subnets" {
  type = list(object({
    name              = string
    cidr              = string
    availability_zone = string
  }))
  description = "Valores as subnets privadas do ambiente"
}
