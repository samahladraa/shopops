resource "aws_dynamodb_table" "carts" {
  name         = "${var.project_name}-carts"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  point_in_time_recovery {
    enabled = false
  }

  tags = {
    Project   = var.project_name
    Purpose   = "Shopping cart data"
    ManagedBy = "Terraform"
  }
}

resource "aws_dynamodb_table" "incidents" {
  name         = "${var.project_name}-incidents"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "incident_id"

  attribute {
    name = "incident_id"
    type = "S"
  }

  point_in_time_recovery {
    enabled = false
  }

  tags = {
    Project   = var.project_name
    Purpose   = "Monitoring incident records"
    ManagedBy = "Terraform"
  }
}
