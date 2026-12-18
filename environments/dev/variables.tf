variable "vpc_cidr" {
  type        = string
  description = "CIDR block for VPC"

}

variable "environment" {
  type        = string
  description = "Env name"
}

variable "project_name" {
  type        = string
  description = "Project value"
}


variable "region" {
  type        = string
  description = "aws region name"
}