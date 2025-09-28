# General Configuration
resource "aws_s3_bucket" "virza_bucket_s3" {
  bucket = "virza-bucket-s3"

  tags = {
    Name        = "virza-bucket-s3"
  }
}

# Object Ownership
resource "aws_s3_bucket_ownership_controls" "virza_bucket_s3_ownership" {
  bucket = aws_s3_bucket.virza_bucket_s3.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# Block Public Access settings 
resource "aws_s3_bucket_public_access_block" "virza_bucket_s3_public_access" {
  bucket = aws_s3_bucket.virza_bucket_s3.id

  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
  block_public_acls       = false
}

# Bucket Versioning
resource "aws_s3_bucket_versioning" "virza_bucket_s3_versioning" {
  bucket = aws_s3_bucket.virza_bucket_s3.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Bucket Policy
resource "aws_s3_bucket_policy" "public_read_policy" {
  bucket = aws_s3_bucket.virza_bucket_s3.id
  policy = data.aws_iam_policy_document.public_read_policy.json
}

data "aws_iam_policy_document" "public_read_policy" {
  statement {
    effect = "Allow"
    sid = "PublicReadGetObject"

    principals {
      type        = "*"
      identifiers = ["*"] # allow all
    }

    actions = [
      "s3:GetObject",
    ]

    resources = [
      "${aws_s3_bucket.virza_bucket_s3.arn}/*",
    ]
  }
}

# Lifecycle Policy
resource "aws_s3_bucket_lifecycle_configuration" "virza_bucket_lifecycle" {
  bucket = aws_s3_bucket.virza_bucket_s3.id

  rule {
    id = "rule-1"

    filter {}

    transition {
        days          = 30
        storage_class = "GLACIER"
    }

    expiration {
        days = 365
    }

    status = "Enabled"
  }
}