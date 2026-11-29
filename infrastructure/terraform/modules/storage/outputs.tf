output "weather_bucket_name" {
  description = "Nombre del bucket de telemetría"
  value       = aws_s3_bucket.weather.id
}

output "weather_bucket_arn" {
  description = "ARN del bucket de telemetría"
  value       = aws_s3_bucket.weather.arn
}
