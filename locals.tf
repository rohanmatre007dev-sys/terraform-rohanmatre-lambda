locals {
  # Fall back role_name to function_name when not explicitly provided
  role_name = var.role_name != null ? var.role_name : var.function_name

  # Fall back layer_name to function_name when building a layer and name is not set
  layer_name = var.layer_name != "" ? var.layer_name : (var.create_layer ? var.function_name : "")

  # Derive whether network policy should be attached when VPC config is present
  attach_network_policy = var.attach_network_policy || (
    var.vpc_subnet_ids != null && length(var.vpc_subnet_ids) > 0
  )

  # Lambda@Edge must be deployed to us-east-1 — surface a friendly reminder in plan output via a local
  is_lambda_at_edge = var.lambda_at_edge
}
