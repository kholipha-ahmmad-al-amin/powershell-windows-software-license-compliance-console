$root=Split-Path $MyInvocation.MyCommand.Path
. "$root/LicenseCompliance.ps1"
$products=@(@{Name="Office Suite";Installed=12;Entitled=20;RenewalDate=(Get-Date).AddDays(120)},@{Name="Design Tools";Installed=6;Entitled=5;RenewalDate=(Get-Date).AddDays(120)},@{Name="Database Client";Installed=4;Entitled=4;RenewalDate=(Get-Date).AddDays(30)})
Get-LicenseReport $products | ConvertTo-Json -Depth 4
