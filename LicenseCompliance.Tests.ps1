BeforeAll { . "$PSScriptRoot/LicenseCompliance.ps1"; $now=[datetime]"2026-08-17" }
Describe "License compliance" {
 It "marks entitlement compliant" { $p=@{Name="a";Installed=2;Entitled=4;RenewalDate=$now.AddDays(100)}; Get-LicenseStatus -Product $p -AsOf $now 60 | Should -Be "Compliant" }
 It "detects overuse" { $p=@{Name="b";Installed=5;Entitled=4;RenewalDate=$now.AddDays(100)}; Get-LicenseStatus -Product $p -AsOf $now 60 | Should -Be "Overuse" }
 It "detects renewal window" { $p=@{Name="c";Installed=4;Entitled=4;RenewalDate=$now.AddDays(20)}; Get-LicenseStatus -Product $p -AsOf $now 60 | Should -Be "RenewalDue" }
 It "summarizes products" { $x=Get-LicenseReport @(@{Name="a";Installed=2;Entitled=4;RenewalDate=$now.AddDays(100)},@{Name="b";Installed=5;Entitled=4;RenewalDate=$now.AddDays(100)}) $now 60; $x.Total|Should -Be 2; $x.Overuse|Should -Be 1 }
}
