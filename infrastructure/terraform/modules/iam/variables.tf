
variable "name_prefix" {
  description = "Prefix for FogGuard IAM resources"
  type        = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}

variable "weather_bucket_arn" {
  description = "ARN del bucket S3 para almacenar telemetría meteorológica"
  type        = string
}