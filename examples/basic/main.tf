provider "aws" {
  region = "us-east-1"
}

################################################################################
# Basic Python Lambda Function
################################################################################

module "lambda" {
  source = "../../"

  function_name = "basic-python-function"
  description   = "Basic Python Lambda function deployed from local source"
  handler       = "index.lambda_handler"
  runtime       = "python3.12"

  # Build from local source
  source_path = "${path.module}/src"

  # Function config
  timeout     = 30
  memory_size = 128

  # Environment variables
  environment_variables = {
    ENV       = "dev"
    LOG_LEVEL = "INFO"
  }

  # CloudWatch Logs
  cloudwatch_logs_retention_in_days = 7

  # Logging config
  logging_log_format            = "JSON"
  logging_application_log_level = "INFO"
  logging_system_log_level      = "INFO"

  # Publish a version on each deploy
  publish = true

  tags = {
    Terraform   = "true"
    Environment = "dev"
    Example     = "basic"
  }
}
