output "vpc_id" { value = module.vpc.vpc_id }
output "ec2_instance_id" { value = module.ec2.instance_id }
output "nginx_public_ip" { value = module.ec2.public_ip }
output "nginx_public_dns" { value = module.ec2.public_dns }
output "website_url" {
  value = "http://${module.ec2.public_ip}"
}
