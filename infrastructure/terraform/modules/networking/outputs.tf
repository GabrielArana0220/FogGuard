
output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "iot_security_group_id" {
  value = aws_security_group.iot.id
}

output "fog_security_group_id" {
  value = aws_security_group.fog.id
}
