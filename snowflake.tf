resource "snowflake_user" "admin" {

  name                 = var.snowflake_admin_user
  password             = var.snowflake_password_user_admin
  must_change_password = false

  default_role = "SYSADMIN"
}

resource "snowflake_role_grants" "admin" {
  role_name = "ACCOUNTADMIN"

  users = [
    snowflake_user.admin.name,
  ]
}

resource "snowflake_user_ownership_grant" "admin" {
  on_user_name = snowflake_user.admin.name
  to_role_name = "USERADMIN"

  revert_ownership_to_role_name = "ACCOUNTADMIN"
}

resource "snowflake_role" "this" {
  name    = "snwr_nimbus"
  comment = "Account Admin Role"
}

resource "snowflake_role_ownership_grant" "this" {
  on_role_name = snowflake_role.this.name
  to_role_name = "USERADMIN"

  revert_ownership_to_role_name = "ACCOUNTADMIN"
}

resource "snowflake_user" "aws" {
  name                 = var.snowflake_aws_user
  password             = var.snowflake_password_user
  must_change_password = false

  default_role = snowflake_role.this.name

  depends_on = [
    snowflake_role.this
  ]
}

resource "snowflake_role_grants" "aws" {
  role_name = snowflake_role.this.name

  users = [
    snowflake_user.aws.name,
  ]
}

resource "snowflake_user_ownership_grant" "aws" {
  on_user_name = snowflake_user.aws.name
  to_role_name = "USERADMIN"

  revert_ownership_to_role_name = "ACCOUNTADMIN"
}


resource "snowflake_warehouse" "this" {
  name           = var.snowflake_warehouse_name
  warehouse_size = var.snowflake_warehouse_size
  auto_suspend   = var.snowflake_warehouse_auto_suspend
  auto_resume    = true
  # scaling_policy = "STANDARD" # for enterprise edition multi cluster
  enable_query_acceleration           = false #query acceleration is not supported at standard trial edition
  query_acceleration_max_scale_factor = 0     #to turn off query acceleration value must be zero
}

resource "snowflake_warehouse_grant" "this" {
  for_each = toset([
    "MONITOR",
    "OPERATE",
    "USAGE",
    "MODIFY",
  ])

  enable_multiple_grants = true
  warehouse_name         = snowflake_warehouse.this.name
  privilege              = each.value

  roles = ["SYSADMIN", ]

  with_grant_option = false
}

resource "snowflake_network_policy" "this" {
  name = var.snowflake_network_policy_name

  allowed_ip_list = ["${aws_eip.this.public_ip}/32"]

}

resource "snowflake_network_policy_attachment" "this" {
  network_policy_name = snowflake_network_policy.this.name
  set_for_account     = false
  users               = [snowflake_user.aws.name, ]
}
