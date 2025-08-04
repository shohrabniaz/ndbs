resource "aws_backup_vault" "this" {
  name = "backv-nimbus"
}

resource "aws_backup_plan" "this" {
  name = "backp-nimbus"

  rule {
    rule_name         = "backr-nimbus"
    target_vault_name = aws_backup_vault.this.name
    schedule          = "cron(0 15 * * ? *)"
    start_window      = 60
    completion_window = 480
    # delete_after             = 7

    lifecycle {
      delete_after = 7
    }
  }

  advanced_backup_setting {
    backup_options = {
      WindowsVSS = "enabled"
    }
    resource_type = "EC2"
    # name          = "backpr-nimbus"
    # resources     = ["arn:aws:dynamodb:us-east-1:123456789101:table/mydynamodb-table2"]
  }
}

resource "aws_iam_role" "backup" {
  name               = "default-role"
  assume_role_policy = <<POLICY
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": ["sts:AssumeRole"],
      "Effect": "allow",
      "Principal": {
        "Service": ["backup.amazonaws.com"]
      }
    }
  ]
}
POLICY
}

resource "aws_iam_role_policy_attachment" "backup-role-attachment" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
  role       = aws_iam_role.backup.name
}

resource "aws_backup_selection" "tableau" {
  iam_role_arn = aws_iam_role.backup.arn
  name         = "backpr-nimbus"
  plan_id      = aws_backup_plan.this.id

  resources = [
    aws_instance.this.arn
  ]
}