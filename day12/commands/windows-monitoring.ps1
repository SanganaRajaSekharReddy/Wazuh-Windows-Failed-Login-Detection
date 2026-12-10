# Read-only monitoring; run in elevated Windows PowerShell.
auditpol /get /subcategory:"Logon"
Get-WinEvent -FilterHashtable @{LogName='Security'; Id=4625; StartTime=(Get-Date).AddMinutes(-30)} -ErrorAction SilentlyContinue |
    Where-Object { $_.Message -match 'SOC_Test_User' } |
    Select-Object TimeCreated, Id, Message
Get-Service WazuhSvc, seclogon
