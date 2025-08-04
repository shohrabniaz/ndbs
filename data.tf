
#aws iam policy for input bucket

data "aws_iam_policy_document" "bucket" {
  statement {
    sid    = "VisualEditor0"
    effect = "Allow"

    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::535764097283:user/system/iamu-nimbus"
      ]
    }

    actions = [
      "s3:GetObjectRetention",
      "s3:GetObjectVersionTagging",
      "s3:ListBucket",
      "s3:GetBucketLocation",
      "s3:GetObjectLegalHold",
      "s3:GetObjectVersionTorrent",
      "s3:PutObject",
      "s3:GetObjectAcl",
      "s3:GetObject",
      "s3:GetObjectTorrent",
      "s3:GetObjectVersionAcl",
      "s3:GetObjectTagging",
      "s3:GetObjectVersionForReplication",
      "s3:DeleteObject",
      "s3:GetObjectVersion"
    ]

    resources = [
      module.input_bucket.s3_bucket_arn,
      "${module.input_bucket.s3_bucket_arn}/*",
    ]


  }
}

#aws iam policy for user

data "aws_iam_policy_document" "iam" {
  statement {
    sid    = "VisualEditor0"
    effect = "Allow"

    actions = [
      "s3:GetObjectRetention",
      "s3:GetObjectVersionTagging",
      "s3:ListBucket",
      "s3:GetBucketLocation",
      "s3:GetObjectLegalHold",
      "s3:GetObjectVersionTorrent",
      "s3:PutObject",
      "s3:GetObjectAcl",
      "s3:GetObject",
      "s3:GetObjectTorrent",
      "s3:GetObjectVersionAcl",
      "s3:GetObjectTagging",
      "s3:GetObjectVersionForReplication",
      "s3:DeleteObject",
      "s3:GetObjectVersion"
    ]

    resources = [
      module.input_bucket.s3_bucket_arn,
      "${module.input_bucket.s3_bucket_arn}/*",
    ]


  }
}

#aws iam policy for glue
data "aws_iam_policy_document" "glue" {
  statement {
    sid    = "VisualEditor0"
    effect = "Allow"

    actions = [
      "s3:*"
    ]

    resources = [
      "${module.input_bucket.s3_bucket_arn}/*",
      "${module.output_bucket.s3_bucket_arn}/*",
    ]


  }
}

# IAM policy for snowflake

data "aws_iam_policy_document" "snowflake" {
  statement {
    sid    = ""
    effect = "Allow"

    actions = [
      "s3:PutObject",
      "s3:GetObject",
      "s3:GetObjectVersion",
      "s3:DeleteObject",
      "s3:DeleteObjectVersion",

    ]

    resources = [
      "${module.output_bucket.s3_bucket_arn}/*",
      "${module.input_bucket.s3_bucket_arn}/*",
    ]


  }

  statement {
    sid    = ""
    effect = "Allow"

    actions = [
      "s3:ListBucket",
      "s3:GetBucketLocation",

    ]

    resources = [
      module.output_bucket.s3_bucket_arn,
      module.input_bucket.s3_bucket_arn,
    ]


  }
}

#glue assume role creation

data "aws_iam_policy_document" "glue_assume_role" {

  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    sid     = ""

    principals {
      type        = "Service"
      identifiers = ["glue.amazonaws.com"]
    }

  }
}

data "aws_caller_identity" "this" {}

# snowflake assume role creation

data "aws_iam_policy_document" "snowflake_assume_role" {

  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    sid     = ""

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::${data.aws_caller_identity.this.account_id}:root"]
    }

    condition {
      test     = "StringEquals"
      variable = "sts:ExternalId"
      values   = ["0000"]
    }

  }
}

#tableau ebs volume from snapshot

# data "aws_ebs_snapshot" "this" {
#   most_recent = true
#   # owners      = ["self"]

#   filter {
#     name   = "volume-size"
#     values = ["100"]
#   }

#   # filter {
#   #   name   = "tag:Name"
#   #   values = ["Example"]
#   # }
# }