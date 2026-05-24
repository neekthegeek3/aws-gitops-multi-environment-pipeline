resource "aws_dynamodb_table" "backend" {
    name = "${var.environment}-backend"
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "LockID"

    attribute {
        name = "LockID"
        type = "S"
    }
    
    tags = merge(
        var.common_tags,
        {
            Name = "${var.backend_table_name}-${var.project_name}"
        }
    )
}