# <powershell>
# net user /add tabwu-nimbus-ad <REDACTED-PASSWORD>
# net user "tabwu-nimbus-ad" /PasswordChg:No
# Add-LocalGroupMember -Group "Administrators" -Member "tabwu-nimbus-ad"
# Get-LocalUser -Name "tabwu-nimbus-ad"
# $UserAccount = Get-LocalUser -Name "tabwu-nimbus-ad"
# $UserAccount | Set-LocalUser -PasswordNeverExpires:$True
# </powershell>
# <persist>true</persist>