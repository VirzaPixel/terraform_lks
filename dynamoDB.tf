resource "aws_dynamodb_table" "virza-dynamodb-table" {
  name           = "virza-dynamodb-table"
  billing_mode   = "PROVISIONED"
  read_capacity  = 20
  write_capacity = 20
  hash_key       = "id"
  range_key      = "timestamp"

  attribute {
    name = "id"
    type = "S" # string
  }

  attribute {
    name = "timestamp"
    type = "N" # number
  }

  tags = {
    Name        = "virza-dynamodb-table"
  }
}