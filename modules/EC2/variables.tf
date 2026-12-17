variable "name" { type = string }
variable "vpc_id" { type = string }
variable "subnet_id" { type = string }
variable "instance_type" { type = string }
variable "admin_cidr" {
  description = "Your public IP in CIDR notation, for example 198.51.100.25/32"
  type        = string
}
variable "environment" { type = string }
variable "project_name" { type = string }
variable "aws_region" { type = string }
variable "root_volume_size" {
  type    = number
  default = 10
}
variable "tags" {
  type    = map(string)
  default = {}
}
