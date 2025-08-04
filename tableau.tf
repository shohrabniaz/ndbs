resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance

  root_block_device {
    volume_size = 100
    # For encrypted ebs volume, uncomment the following 2 lines and use your prefered kms key
    encrypted = true
  }
  subnet_id                   = aws_subnet.az1a[1].id
  vpc_security_group_ids      = ["${module.sgp_tab.security_group_id}", "${module.sgp_mng.security_group_id}"]
  associate_public_ip_address = true # "If required public_ip then uncomment this line"
  disable_api_termination     = true
  monitoring                  = true
  user_data                   = <<EOF
<powershell>
net user /add tabwu-nimbus-ad ${var.tableau_password}
net user "tabwu-nimbus-ad" /PasswordChg:No
Add-LocalGroupMember -Group "Administrators" -Member "tabwu-nimbus-ad"
Get-LocalUser -Name "tabwu-nimbus-ad"
$UserAccount = Get-LocalUser -Name "tabwu-nimbus-ad"
$UserAccount | Set-LocalUser -PasswordNeverExpires:$True
</powershell>
<persist>true</persist>
  EOF

  tags = {
    "Name" : "vm-${var.service_name}-tab"
  }
}


