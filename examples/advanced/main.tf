provider "aws" {
  region = "us-east-1"
}

################################################################################
# Advanced Lambda Function
# Demonstrates: VPC, SQS event source, async config, X-Ray, dead letter,
#               custom IAM policy, S3 artifact storage, function URL,
#               allowed triggers, and environment variables
################################################################################

module "lambda_advanced" {
  source = "../../"

  function_name = "advanced-function"
  description   = "Advanced Lambda function showcasing all major features"
  handler       = "index.lambda_handler"
  runtime       = "python3.12"
  architectures = ["arm64"]

  source_path = "${path.module}/src"

  # Store artifact in S3
  store_on_s3               = true
  s3_bucket                 = "my-lambda-artifacts-bucket"
  s3_prefix                 = "advanced-function/"
  s3_server_side_encryption = "aws:kms"
  s3_kms_key_id             = "arn:aws:kms:us-east-1:012345678901:key/mrk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  s3_object_storage_class   = "INTELLIGENT_TIERING"

  # Function config
  timeout                        = 60
  memory_size                    = 512
  ephemeral_storage_size         = 1024
  reserved_concurrent_executions = 10
  publish                        = true
  snap_start                     = false

  # KMS key for env var encryption
  kms_key_arn = "arn:aws:kms:us-east-1:012345678901:key/mrk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"

  environment_variables = {
    ENV            = "prod"
    LOG_LEVEL      = "INFO"
    DYNAMODB_TABLE = "my-table"
    S3_BUCKET      = "my-data-bucket"
  }

  # VPC — attach_network_policy is auto-enabled by locals.tf
  vpc_subnet_ids         = ["subnet-aaa", "subnet-bbb", "subnet-ccc"]
  vpc_security_group_ids = ["sg-12345678"]

  # EFS
  file_system_arn              = "arn:aws:elasticfilesystem:us-east-1:012345678901:access-point/fsap-xxxxxxxx"
  file_system_local_mount_path = "/mnt/efs"

  # X-Ray Tracing
  tracing_mode          = "Active"
  attach_tracing_policy = true

  # Dead Letter Queue
  dead_letter_target_arn    = "arn:aws:sqs:us-east-1:012345678901:my-dlq"
  attach_dead_letter_policy = true

  # Async event configuration
  create_async_event_config    = true
  maximum_event_age_in_seconds = 300
  maximum_retry_attempts       = 1
  destination_on_failure       = "arn:aws:sqs:us-east-1:012345678901:failures-queue"
  destination_on_success       = "arn:aws:sns:us-east-1:012345678901:success-topic"

  # Event source mapping (SQS)
  event_source_mapping = {
    sqs = {
      event_source_arn        = "arn:aws:sqs:us-east-1:012345678901:my-queue"
      batch_size              = 10
      maximum_batching_window = 30
    }
  }

  # Allowed triggers
  allowed_triggers = {
    EventBridgeRule = {
      principal  = "events.amazonaws.com"
      source_arn = "arn:aws:events:us-east-1:012345678901:rule/my-schedule"
    }
    APIGateway = {
      service    = "apigateway"
      source_arn = "arn:aws:execute-api:us-east-1:012345678901:abc123def4/*/*/*"
    }
  }

  # Lambda Function URL (public endpoint — consider using AWS_IAM for production)
  create_lambda_function_url = true
  authorization_type         = "AWS_IAM"
  cors = {
    allow_credentials = true
    allow_origins     = ["https://example.com"]
    allow_methods     = ["GET", "POST"]
    allow_headers     = ["content-type", "authorization"]
    max_age           = 86400
  }

  # Custom IAM policy via inline JSON
  attach_policy_json = true
  policy_json = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["dynamodb:GetItem", "dynamodb:PutItem", "dynamodb:UpdateItem", "dynamodb:DeleteItem", "dynamodb:Query"]
        Resource = "arn:aws:dynamodb:us-east-1:012345678901:table/my-table"
      },
      {
        Effect   = "Allow"
        Action   = ["s3:GetObject", "s3:PutObject"]
        Resource = "arn:aws:s3:::my-data-bucket/*"
      }
    ]
  })

  # CloudWatch Logs
  cloudwatch_logs_retention_in_days = 30
  cloudwatch_logs_log_group_class   = "STANDARD"
  logging_log_format                = "JSON"
  logging_application_log_level     = "INFO"
  logging_system_log_level          = "WARN"

  # Recursion protection
  recursive_loop = "Terminate"

  tags = {
    Terraform   = "true"
    Environment = "prod"
    Example     = "advanced"
  }

  function_tags = {
    CostCenter = "engineering"
  }
}

################################################################################
# Lambda Layer (shared dependencies)
################################################################################

module "lambda_layer" {
  source = "../../"

  create_function = false
  create_layer    = true

  layer_name               = "shared-python-deps"
  description              = "Shared Python dependencies for prod functions"
  compatible_runtimes      = ["python3.12"]
  compatible_architectures = ["arm64"]
  license_info             = "MIT"

  source_path = "${path.module}/layer-src"

  store_on_s3 = true
  s3_bucket   = "my-lambda-artifacts-bucket"

  layer_skip_destroy = true

  tags = {
    Terraform   = "true"
    Environment = "prod"
    Example     = "advanced-layer"
  }
}

################################################################################
# Container Image Lambda
################################################################################

module "lambda_container" {
  source = "../../"

  function_name  = "container-function"
  description    = "Lambda function running from a container image in ECR"
  create_package = false
  package_type   = "Image"
  image_uri      = "012345678901.dkr.ecr.us-east-1.amazonaws.com/my-lambda-image:latest"

  image_config_command           = ["app.handler"]
  image_config_entry_point       = ["/lambda-entrypoint.sh"]
  image_config_working_directory = "/var/task"

  timeout     = 300
  memory_size = 1024

  attach_cloudwatch_logs_policy     = true
  cloudwatch_logs_retention_in_days = 14

  tags = {
    Terraform   = "true"
    Environment = "prod"
    Example     = "advanced-container"
  }
}
