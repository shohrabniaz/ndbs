#5.1: Input Bucket Creation

module "input_bucket" {
  source        = "terraform-aws-modules/s3-bucket/aws"
  version       = "3.6.0"
  bucket        = var.input_s3
  acl           = "private"
  attach_policy = true
  policy        = data.aws_iam_policy_document.bucket.json
  force_destroy = true

  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Name = "s3bkt-${var.service_name}-ifdata"
  }

  versioning = {
    enabled = true
  }

}

#5.1: Output Bucket Creation
module "output_bucket" {
  source        = "terraform-aws-modules/s3-bucket/aws"
  version       = "3.6.0"
  bucket        = var.output_s3
  acl           = "private"
  force_destroy = true


  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }
  tags = {
    Name = "s3bkt-${var.service_name}-data"
  }

  versioning = {
    enabled = true
  }

}

#5.1: Folder Creation for Output Bucket

module "object_dwh" {
  for_each = toset([
    "/DWH/",
    "/Glue/scripts/",
    "/Glue/temporary/"
  ])

  source  = "terraform-aws-modules/s3-bucket/aws//modules/object"
  version = "3.6.0"
  key     = each.value
  bucket  = var.output_s3
  depends_on = [
    module.output_bucket
  ]

}