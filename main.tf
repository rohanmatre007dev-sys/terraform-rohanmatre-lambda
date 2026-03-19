################################################################################
# Lambda Module Wrapper
# Wraps terraform-aws-modules/lambda/aws
################################################################################

module "lambda" {
  source  = "terraform-aws-modules/lambda/aws"
  version = ">= 7.20"

  ################################################################################
  # Conditional Creation
  ################################################################################

  create          = var.create
  create_function = var.create_function
  create_layer    = var.create_layer
  create_package  = var.create_package
  create_role     = var.create_role

  ################################################################################
  # Function Identity
  ################################################################################

  function_name = var.function_name
  description   = var.description
  region        = var.region

  ################################################################################
  # Runtime & Handler
  ################################################################################

  handler       = var.handler
  runtime       = var.runtime
  architectures = var.architectures
  package_type  = var.package_type

  ################################################################################
  # Source & Packaging
  ################################################################################

  source_path            = var.source_path
  local_existing_package = var.local_existing_package
  s3_existing_package    = var.s3_existing_package
  image_uri              = var.image_uri

  # Image config (container)
  image_config_command           = var.image_config_command
  image_config_entry_point       = var.image_config_entry_point
  image_config_working_directory = var.image_config_working_directory

  # Build
  artifacts_dir                = var.artifacts_dir
  build_in_docker              = var.build_in_docker
  docker_file                  = var.docker_file
  docker_build_root            = var.docker_build_root
  docker_image                 = var.docker_image
  docker_with_ssh_agent        = var.docker_with_ssh_agent
  docker_pip_cache             = var.docker_pip_cache
  docker_additional_options    = var.docker_additional_options
  docker_entrypoint            = var.docker_entrypoint
  hash_extra                   = var.hash_extra
  ignore_source_code_hash      = var.ignore_source_code_hash
  recreate_missing_package     = var.recreate_missing_package
  trigger_on_package_timestamp = var.trigger_on_package_timestamp
  quiet_archive_local_exec     = var.quiet_archive_local_exec

  # S3 storage
  store_on_s3                     = var.store_on_s3
  s3_bucket                       = var.s3_bucket
  s3_prefix                       = var.s3_prefix
  s3_acl                          = var.s3_acl
  s3_kms_key_id                   = var.s3_kms_key_id
  s3_server_side_encryption       = var.s3_server_side_encryption
  s3_object_storage_class         = var.s3_object_storage_class
  s3_object_tags                  = var.s3_object_tags
  s3_object_tags_only             = var.s3_object_tags_only
  s3_object_override_default_tags = var.s3_object_override_default_tags

  ################################################################################
  # Function Configuration
  ################################################################################

  timeout                           = var.timeout
  memory_size                       = var.memory_size
  ephemeral_storage_size            = var.ephemeral_storage_size
  reserved_concurrent_executions    = var.reserved_concurrent_executions
  provisioned_concurrent_executions = var.provisioned_concurrent_executions
  publish                           = var.publish
  snap_start                        = var.snap_start
  layers                            = var.layers
  kms_key_arn                       = var.kms_key_arn
  environment_variables             = var.environment_variables
  code_signing_config_arn           = var.code_signing_config_arn
  skip_destroy                      = var.skip_destroy

  # Recursion
  recursive_loop = var.recursive_loop

  # Tenant isolation
  tenant_isolation_mode = var.tenant_isolation_mode

  # Durable config
  durable_config_execution_timeout = var.durable_config_execution_timeout
  durable_config_retention_period  = var.durable_config_retention_period

  # Lambda@Edge
  lambda_at_edge                  = var.lambda_at_edge
  lambda_at_edge_logs_all_regions = var.lambda_at_edge_logs_all_regions

  ################################################################################
  # VPC
  ################################################################################

  vpc_subnet_ids                     = var.vpc_subnet_ids
  vpc_security_group_ids             = var.vpc_security_group_ids
  replace_security_groups_on_destroy = var.replace_security_groups_on_destroy
  replacement_security_group_ids     = var.replacement_security_group_ids
  ipv6_allowed_for_dual_stack        = var.ipv6_allowed_for_dual_stack
  attach_network_policy              = var.attach_network_policy

  ################################################################################
  # EFS
  ################################################################################

  file_system_arn              = var.file_system_arn
  file_system_local_mount_path = var.file_system_local_mount_path

  ################################################################################
  # Tracing (X-Ray)
  ################################################################################

  tracing_mode          = var.tracing_mode
  attach_tracing_policy = var.attach_tracing_policy

  ################################################################################
  # Dead Letter
  ################################################################################

  dead_letter_target_arn    = var.dead_letter_target_arn
  attach_dead_letter_policy = var.attach_dead_letter_policy

  ################################################################################
  # Async / Event Invoke Config
  ################################################################################

  create_async_event_config                   = var.create_async_event_config
  create_current_version_async_event_config   = var.create_current_version_async_event_config
  create_unqualified_alias_async_event_config = var.create_unqualified_alias_async_event_config
  attach_async_event_policy                   = var.attach_async_event_policy
  maximum_event_age_in_seconds                = var.maximum_event_age_in_seconds
  maximum_retry_attempts                      = var.maximum_retry_attempts
  destination_on_failure                      = var.destination_on_failure
  destination_on_success                      = var.destination_on_success

  ################################################################################
  # Event Source Mapping
  ################################################################################

  event_source_mapping = var.event_source_mapping

  ################################################################################
  # Triggers / Permissions
  ################################################################################

  allowed_triggers                          = var.allowed_triggers
  create_current_version_allowed_triggers   = var.create_current_version_allowed_triggers
  create_unqualified_alias_allowed_triggers = var.create_unqualified_alias_allowed_triggers

  ################################################################################
  # Lambda Function URL
  ################################################################################

  create_lambda_function_url                   = var.create_lambda_function_url
  create_unqualified_alias_lambda_function_url = var.create_unqualified_alias_lambda_function_url
  authorization_type                           = var.authorization_type
  cors                                         = var.cors
  invoke_mode                                  = var.invoke_mode

  ################################################################################
  # CloudWatch Logs
  ################################################################################

  use_existing_cloudwatch_log_group           = var.use_existing_cloudwatch_log_group
  cloudwatch_logs_retention_in_days           = var.cloudwatch_logs_retention_in_days
  cloudwatch_logs_kms_key_id                  = var.cloudwatch_logs_kms_key_id
  cloudwatch_logs_skip_destroy                = var.cloudwatch_logs_skip_destroy
  cloudwatch_logs_log_group_class             = var.cloudwatch_logs_log_group_class
  cloudwatch_logs_tags                        = var.cloudwatch_logs_tags
  cloudwatch_logs_deletion_protection_enabled = var.cloudwatch_logs_deletion_protection_enabled
  attach_cloudwatch_logs_policy               = var.attach_cloudwatch_logs_policy
  attach_create_log_group_permission          = var.attach_create_log_group_permission
  logging_log_format                          = var.logging_log_format
  logging_application_log_level               = var.logging_application_log_level
  logging_system_log_level                    = var.logging_system_log_level
  logging_log_group                           = var.logging_log_group

  ################################################################################
  # IAM Role
  ################################################################################

  lambda_role                   = var.lambda_role
  role_name                     = local.role_name
  role_description              = var.role_description
  role_path                     = var.role_path
  role_permissions_boundary     = var.role_permissions_boundary
  role_force_detach_policies    = var.role_force_detach_policies
  role_maximum_session_duration = var.role_maximum_session_duration
  role_tags                     = var.role_tags
  trusted_entities              = var.trusted_entities
  assume_role_policy_statements = var.assume_role_policy_statements

  ################################################################################
  # IAM Policies
  ################################################################################

  policy                   = var.policy
  attach_policy            = var.attach_policy
  policies                 = var.policies
  attach_policies          = var.attach_policies
  number_of_policies       = var.number_of_policies
  policy_json              = var.policy_json
  attach_policy_json       = var.attach_policy_json
  policy_jsons             = var.policy_jsons
  attach_policy_jsons      = var.attach_policy_jsons
  number_of_policy_jsons   = var.number_of_policy_jsons
  policy_statements        = var.policy_statements
  attach_policy_statements = var.attach_policy_statements
  policy_name              = var.policy_name

  ################################################################################
  # Lambda Layer
  ################################################################################

  layer_name               = local.layer_name
  layer_skip_destroy       = var.layer_skip_destroy
  license_info             = var.license_info
  compatible_runtimes      = var.compatible_runtimes
  compatible_architectures = var.compatible_architectures

  ################################################################################
  # SAM Metadata
  ################################################################################

  create_sam_metadata = var.create_sam_metadata

  ################################################################################
  # Misc
  ################################################################################

  putin_khuylo        = var.putin_khuylo
  include_default_tag = var.include_default_tag
  tags                = var.tags
  function_tags       = var.function_tags
  timeouts            = var.timeouts
}
