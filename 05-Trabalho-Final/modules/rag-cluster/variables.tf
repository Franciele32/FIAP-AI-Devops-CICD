variable "aws_region" {
  description = "Regiao AWS. O Learner Lab so permite us-east-1 ou us-west-2."
  default     = "us-east-1"

  validation {
    condition     = contains(["us-east-1", "us-west-2"], var.aws_region)
    error_message = "O AWS Academy Learner Lab so permite us-east-1 ou us-west-2."
  }
}

# Busca dinamica da AMI Ubuntu 22.04 mais recente publicada pela Canonical.
# Evita AMI hardcoded, que expira e quebra o lab entre regioes/turmas.
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 da frota web. Usado tambem para descobrir as AZs que o ofertam."
  default     = "t3.micro"

  # O Learner Lab so permite os tamanhos nano/micro/small/medium/large. Validar
  # aqui evita um erro tardio de "instance type not authorized" durante o apply.
  validation {
    condition     = can(regex("\\.(nano|micro|small|medium|large)$", var.instance_type))
    error_message = "O Learner Lab so permite tamanhos nano, micro, small, medium ou large."
  }
}

variable "ambiente" {
  type        = string
  description = "Nome do ambiente (ex: dev, prod)"
}

variable "release_id" {
  type        = string
  description = "Identificador da release da aplicacao"
}

variable "bundle_uri" {
  type        = string
  description = "URI do pacote da aplicacao no S3"
}

variable "otlp_endpoint" {
  type        = string
  description = "Endpoint OTLP para envio de telemetria"
}

variable "aws_region" {
  type        = string
  description = "Regiao AWS onde o cluster sera provisionado"
  default     = "us-east-1"
}

