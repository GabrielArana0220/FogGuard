
# Buscar la AMI oficial de Ubuntu 24.04 LTS
data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

# Nodo IoT Simulator
resource "aws_instance" "iot" {
  ami                    = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type          = var.iot_instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.iot_security_group_id]

  iam_instance_profile = var.iot_instance_profile_name

  associate_public_ip_address = true

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-iot"
    Role = "iot-simulator"
  })
}

# Nodo Fog
resource "aws_instance" "fog" {
  ami                    = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type          = var.fog_instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.fog_security_group_id]

  iam_instance_profile = var.fog_instance_profile_name

  associate_public_ip_address = true

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-fog"
    Role = "fog-node"
  })
}
