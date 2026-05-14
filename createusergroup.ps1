Connect-MgGraph -Scopes "Group.ReadWrite.All" -NoWelcome

New-MgGroup -DisplayName "IT Cloud Admins" -MailNickname "ITCloudAdmins" -SecurityEnabled -MailEnabled:$false