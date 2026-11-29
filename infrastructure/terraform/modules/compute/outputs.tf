
output "iot_instance_id" {
  value = aws_instance.iot.id
}

output "iot_public_ip" {
  value = aws_instance.iot.public_ip
}

output "iot_private_ip" {
  value = aws_instance.iot.private_ip
}

output "fog_instance_id" {
  value = aws_instance.fog.id
}

output "fog_public_ip" {
  value = aws_instance.fog.public_ip
}

output "fog_private_ip" {
  value = aws_instance.fog.private_ip
}
