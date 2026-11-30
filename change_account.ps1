## Change-Account.ps1
# ---------------------------------------------------
#  PowerShell script to rename a local Windows account and change its password.
#  Run this script **as Administrator**.
# ---------------------------------------------------

# Prompt for current username, desired new username, and new password.
$oldName = Read-Host 'Current account name (as it appears now)'
$newName = Read-Host 'Desired new account name'
$newPwd  = Read-Host -AsSecureString 'New password'

# 1️⃣ Rename the local account
Rename-LocalUser -Name $oldName -NewName $newName

# 2️⃣ Set the new password for the renamed account
Set-LocalUser -Name $newName -Password $newPwd

Write-Host "✅ Account renamed to '$newName' and password updated." -ForegroundColor Green

# Optional: Verify changes
Get-LocalUser -Name $newName | Format-List Name, Enabled, PasswordRequired, PasswordExpires