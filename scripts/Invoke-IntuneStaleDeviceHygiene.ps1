# Audits Intune managed devices inactive > 90 days via Microsoft Graph
param([int]$StaleDays=90)
Connect-MgGraph -Scopes 'DeviceManagementManagedDevices.Read.All'
$cutoff = (Get-Date).AddDays(-$StaleDays)
Get-MgDeviceManagementManagedDevice -All | Where-Object { $_.LastSyncDateTime -lt $cutoff } | Select-Object DeviceName, UserPrincipalName, OperatingSystem, LastSyncDateTime | Format-Table -AutoSize
