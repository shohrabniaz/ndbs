##5.4: IAM user creation
resource "aws_iam_user" "this" {
  name = var.username
  path = "/system/"

}

#IAM access key
resource "aws_iam_access_key" "this" {
  user = aws_iam_user.this.name
}

#5.3: IAM policy creation
resource "aws_iam_policy" "user" {
  name        = "iamp-${var.service_name}-s3"
  description = "AWS User policy for iamu-${var.service_name}"
  policy      = data.aws_iam_policy_document.iam.json

}

#IAM user policy attachment
resource "aws_iam_user_policy_attachment" "this" {
  user       = aws_iam_user.this.name
  policy_arn = aws_iam_policy.user.arn
}


##8.1: IAM role for Redshift Creation##

resource "aws_iam_role" "redshift" {
  name = "iamr-${var.service_name}-rst"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "redshift.amazonaws.com"
        }
      },
    ]
  })
}


resource "aws_iam_role_policy_attachment" "redshift" {
  for_each = toset([
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
    "arn:aws:iam::aws:policy/AWSGlueConsoleFullAccess"
  ])

  role       = aws_iam_role.redshift.id
  policy_arn = each.value
}

##6.1: IAM policy creation for Glue.##
resource "aws_iam_policy" "glue" {
  name        = "iamp-${var.service_name}-glue"
  description = "AWS User policy for iamp-${var.service_name}-glue"
  policy      = data.aws_iam_policy_document.glue.json

}


#6.2: IAM role creation for Glue

resource "aws_iam_role" "glue" {
  name = "iamr-${var.service_name}-glue"

  assume_role_policy = data.aws_iam_policy_document.glue_assume_role.json
  # assume_role_policy = jsonencode({
  #   Version = "2012-10-17"
  #   Statement = [
  #     {
  #       Action = "sts:AssumeRole"
  #       Effect = "Allow"
  #       Sid    = ""
  #       Principal = {
  #         Service = "glue.amazonaws.com"
  #       }
  #     },
  #   ]
  # })
}


#IAM policy with Glue role attachment
resource "aws_iam_role_policy_attachment" "glue_service_role" {
  role       = aws_iam_role.glue.id
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

resource "aws_iam_role_policy_attachment" "glue_service_policy" {
  role       = aws_iam_role.glue.id
  policy_arn = aws_iam_policy.glue.arn
}

# resource "aws_iam_role_policy_attachment" "glue_s3" {  
#   role       = aws_iam_role.glue.id
#   policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"

# }

# resource "aws_iam_role_policy_attachment" "glue_policy" {

#   role       = aws_iam_role.glue.id
#   policy_arn = aws_iam_policy.glue.arn

# }


#8.4: IAM policy creation for snowflake.##
resource "aws_iam_policy" "snowflake" {
  name        = "iamp-${var.service_name}-snowflake"
  description = "AWS User policy for iamp-${var.service_name}-snowflake"
  policy      = data.aws_iam_policy_document.snowflake.json
}

#6.2: IAM role creation for snowflake

resource "aws_iam_role" "snowflake" {
  name = "iamr-${var.service_name}-snowflake"

  assume_role_policy = data.aws_iam_policy_document.snowflake_assume_role.json
}

resource "aws_iam_role_policy_attachment" "snowflake" {

  role       = aws_iam_role.snowflake.id
  policy_arn = aws_iam_policy.snowflake.arn

}