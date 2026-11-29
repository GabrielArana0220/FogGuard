
output "iot_instance_id" {
  description = "ID de la instancia IoT Simulator"
  value       = module.compute.iot_instance_id
}

output "iot_public_ip" {
  description = "IP pública del IoT Simulator"
  value       = module.compute.iot_public_ip
}

output "iot_private_ip" {
  description = "IP privada del IoT Simulator"
  value       = module.compute.iot_private_ip
}

output "fog_instance_id" {
  description = "ID de la instancia Fog Node"
  value       = module.compute.fog_instance_id
}

output "fog_public_ip" {
  description = "IP pública del Fog Node"
  value       = module.compute.fog_public_ip
}

output "fog_private_ip" {
  description = "IP privada del Fog Node"
  value       = module.compute.fog_private_ip
}
