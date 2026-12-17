variable "aws_region" { type = string }
variable "environment" { type = string }
variable "project_name" {
  type    = string
  default = "terraform-nginx"
}
variable "availability_zone" { type = string }
variable "vpc_cidr" { type = string }
variable "public_subnet_cidr" { type = string }
variable "instance_type" {
  type    = string
  default = "t3.micro"
}
variable "admin_cidr" {
  description = "13.223.91.201/32, not 0.0.0.0/0"
  type        = string
}
variable "root_volume_size" {
  type    = number
  default = 10
}
