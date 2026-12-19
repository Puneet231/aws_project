variable "vpc_cidr" {

  type        = string
  description = "VPC CIDR"

}


variable "project_name" {
  type        = string
  description = "Project value"
}

variable "environment" {
  type        = string
  description = "Env name"
}


variable "region" {
  type        = string
  description = "aws region name"
}