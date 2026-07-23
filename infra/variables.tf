variable "subnets" {
  type = list(string)
}

variable "environment" {
  type = string
}

variable "load_balancer_name" {
  type = string
}

variable "aws_region" {
  type    = string
  default = "sa-east-1"
}

variable "vpc_id" {
  default = ""
}

variable "destroy" {
  type    = bool
  default = false
}