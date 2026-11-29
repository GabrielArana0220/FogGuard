
output "iot_role_arn" {
  value = aws_iam_role.iot.arn
}

output "fog_role_arn" {
  value = aws_iam_role.fog.arn
}

output "iot_instance_profile_name" {
  value = aws_iam_instance_profile.iot.name
}

output "fog_instance_profile_name" {
  value = aws_iam_instance_profile.fog.name
}
