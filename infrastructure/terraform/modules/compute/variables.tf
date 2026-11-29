
variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "iot_security_group_id" {
  type = string
}

variable "fog_security_group_id" {
  type = string
}

variable "iot_instance_profile_name" {
  type = string
}

variable "fog_instance_profile_name" {
  type = string
}

variable "iot_instance_type" {
  type    = string
  default = "t3.small"
}

variable "fog_instance_type" {
  type    = string
  default = "t3.medium"
}

variable "tags" {
  type    = map(string)
  default = {}
}
