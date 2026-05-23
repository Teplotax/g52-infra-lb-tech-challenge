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

variable "cidr_blocks" {
  type = list(string)
}

variable "destroy" {
  type    = bool
  default = false
}