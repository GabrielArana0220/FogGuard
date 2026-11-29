
data "aws_partition" "current" {}
data "aws_caller_identity" "current" {}

# Trust policy: permite que EC2 asuma el rol
data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# Rol para el simulador IoT
resource "aws_iam_role" "iot" {
  name               = "${var.name_prefix}-iot-role"
  path               = "/fogguard/"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-iot-role"
  })
}

# Rol para el nodo Fog
resource "aws_iam_role" "fog" {
  name               = "${var.name_prefix}-fog-role"
  path               = "/fogguard/"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-fog-role"
  })
}

# Gestión remota de instancias mediante Systems Manager
resource "aws_iam_role_policy_attachment" "iot_ssm" {
  role       = aws_iam_role.iot.name
  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role_policy_attachment" "fog_ssm" {
  role       = aws_iam_role.fog.name
  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Permisos de CloudWatch para el nodo Fog

data "aws_iam_policy_document" "fog_cloudwatch" {
  statement {
    sid    = "PublishMetrics"
    effect = "Allow"

    actions = [
      "cloudwatch:PutMetricData"
    ]

    resources = ["*"]

    condition {
      test     = "StringEquals"
      variable = "cloudwatch:namespace"
      values   = ["FogGuard"]
    }
  }

  statement {
    sid    = "ManageFogLogGroups"
    effect = "Allow"

    actions = [
      "logs:CreateLogGroup",
      "logs:DescribeLogStreams"
    ]

    resources = [
      "arn:${data.aws_partition.current.partition}:logs:*:${data.aws_caller_identity.current.account_id}:log-group:/fogguard/*"
    ]
  }

  statement {
    sid    = "WriteFogLogStreams"
    effect = "Allow"

    actions = [
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]

    resources = [
      "arn:${data.aws_partition.current.partition}:logs:*:${data.aws_caller_identity.current.account_id}:log-group:/fogguard/*:log-stream:*"
    ]
  }
}


resource "aws_iam_role_policy" "fog_cloudwatch" {
  name   = "${var.name_prefix}-cloudwatch-policy"
  role   = aws_iam_role.fog.id
  policy = data.aws_iam_policy_document.fog_cloudwatch.json
}

# Perfiles que se asociarán a las instancias EC2
resource "aws_iam_instance_profile" "iot" {
  name = "${var.name_prefix}-iot-profile"
  path = "/fogguard/"
  role = aws_iam_role.iot.name

  tags = var.tags
}

resource "aws_iam_instance_profile" "fog" {
  name = "${var.name_prefix}-fog-profile"
  path = "/fogguard/"
  role = aws_iam_role.fog.name

  tags = var.tags
}


# Permisos de almacenamiento S3 para el nodo Fog

data "aws_iam_policy_document" "fog_s3" {
  statement {
    sid    = "WriteWeatherTelemetry"
    effect = "Allow"

    actions = [
      "s3:PutObject"
    ]

    resources = [
      "${var.weather_bucket_arn}/weather/*"
    ]
  }
}

resource "aws_iam_role_policy" "fog_s3" {
  name   = "${var.name_prefix}-s3-policy"
  role   = aws_iam_role.fog.id
  policy = data.aws_iam_policy_document.fog_s3.json
}
