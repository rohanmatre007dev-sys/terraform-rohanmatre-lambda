# terraform-rohanmatre-lambda

Terraform wrapper module for [terraform-aws-modules/lambda/aws](https://registry.terraform.io/modules/terraform-aws-modules/lambda/aws/latest).

This module exposes the full variable surface of the upstream Lambda module with sensible defaults, a `locals.tf` layer for derived configuration (e.g. auto-deriving `role_name` from `function_name`, auto-enabling network policy when VPC config is present), and guard-rails for common pitfalls like Lambda@Edge region requirements.

---

## Usage

### Basic Python Function (local source)

```hcl
module "lambda" {
  source = "../../"

  function_name = "my-function"
  description   = "My awesome Lambda function"
  handler       = "index.lambda_handler"
  runtime       = "python3.12"

  source_path = "../src/my-function"

  cloudwatch_logs_retention_in_days = 14

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}
```

### Function with S3-stored Package

```hcl
module "lambda" {
  source = "../../"

  function_name = "my-s3-function"
  handler       = "index.lambda_handler"
  runtime       = "python3.12"

  source_path = "../src/my-function"

  store_on_s3 = true
  s3_bucket   = "my-lambda-artifacts-bucket"

  tags = {
    Terraform   = "true"
    Environment = "prod"
  }
}
```

### Function in VPC

```hcl
module "lambda" {
  source = "../../"

  function_name = "my-vpc-function"
  handler       = "index.lambda_handler"
  runtime       = "python3.12"

  source_path = "../src/my-function"

  vpc_subnet_ids         = ["subnet-aaa", "subnet-bbb"]
  vpc_security_group_ids = ["sg-12345678"]
  # attach_network_policy is auto-enabled by locals.tf when vpc_subnet_ids is set

  tags = {
    Terraform   = "true"
    Environment = "prod"
  }
}
```

### Container Image Function

```hcl
module "lambda" {
  source = "../../"

  function_name  = "my-container-function"
  description    = "Lambda function from ECR container image"
  create_package = false
  package_type   = "Image"
  image_uri      = "123456789012.dkr.ecr.eu-west-1.amazonaws.com/my-image:1.0"

  tags = {
    Terraform   = "true"
    Environment = "prod"
  }
}
```

### Lambda Layer

```hcl
module "lambda_layer" {
  source = "../../"

  create_function = false
  create_layer    = true

  layer_name          = "my-python-layer"
  description         = "Shared Python dependencies"
  compatible_runtimes = ["python3.12"]
  source_path         = "../src/my-layer"

  tags = {
    Terraform   = "true"
    Environment = "shared"
  }
}
```

---

## Conditional Creation

| Variable | Default | Purpose |
|---|---|---|
| `create` | `true` | Toggle all resources |
| `create_function` | `true` | Toggle Lambda Function and related resources |
| `create_layer` | `false` | Toggle Lambda Layer |
| `create_package` | `true` | Toggle build/package process |
| `create_role` | `true` | Toggle IAM role creation |
| `create_lambda_function_url` | `false` | Toggle Lambda Function URL |
| `create_async_event_config` | `false` | Toggle async event config |
| `create_sam_metadata` | `false` | Toggle SAM metadata for local testing |

---

## IAM Policy Attachment Options

Six supported methods to attach additional policies to the Lambda IAM role:

| Method | Variable(s) | Toggle |
|---|---|---|
| Single ARN | `policy` | `attach_policy = true` |
| Multiple ARNs | `policies` + `number_of_policies` | `attach_policies = true` |
| Inline JSON | `policy_json` | `attach_policy_json = true` |
| Multiple JSON | `policy_jsons` + `number_of_policy_jsons` | `attach_policy_jsons = true` |
| Dynamic statements | `policy_statements` | `attach_policy_statements = true` |
| Trust relationship | `assume_role_policy_statements` | (always applied) |

---

## Important Notes

- **Lambda@Edge** must be deployed to `us-east-1` and requires `publish = true`.
- **VPC functions** automatically have `attach_network_policy = true` applied via `locals.tf` when `vpc_subnet_ids` is set.
- **`role_name`** defaults to `function_name` when not explicitly set (via `locals.tf`).
- **`layer_name`** defaults to `function_name` when `create_layer = true` and `layer_name` is empty (via `locals.tf`).
- Python 3.6+ is required on the local machine when building packages locally.

---

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.7 |
| aws | >= 6.28 |
| docker | >= 3.5.0 |
| external | >= 1.0 |
| local | >= 1.0 |
| null | >= 2.0 |

## Inputs

See [variables.tf](./variables.tf) for the full list. All variables are optional except those needed for a meaningful function deployment (`function_name`, `handler`, `runtime`, `source_path`).

## Outputs

See [outputs.tf](./outputs.tf) for all 38 outputs, covering:

- Function ARN, invoke ARN, qualified ARN, URL
- Version, last modified, code hashes, source size
- IAM role ARN, name, unique ID
- CloudWatch log group ARN and name
- Event source mapping state, ARN, UUID
- Layer ARN, version, code details
- Local filename / S3 object for deployed package

## License

Apache-2.0 Licensed.
