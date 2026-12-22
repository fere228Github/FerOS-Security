param([string]$Adb = "adb")
$ErrorActionPreference = "Continue"
function Get-Setting($cmd) { try { & $Adb shell $cmd 2>$null } catch { "" } }
Write-Host "== FerOS Security audit =="
Write-Host "Device:" (& $Adb devices)
$checks = @(
  @{Name="adb_enabled"; Cmd="settings get global adb_enabled"},
  @{Name="captive_portal_mode"; Cmd="settings get global captive_portal_mode"},
  @{Name="captive_portal_detection_enabled"; Cmd="settings get global captive_portal_detection_enabled"},
  @{Name="private_dns_mode"; Cmd="settings get global private_dns_mode"},
  @{Name="private_dns_specifier"; Cmd="settings get global private_dns_specifier"},
  @{Name="wifi_scan_always_enabled"; Cmd="settings get global wifi_scan_always_enabled"},
  @{Name="ble_scan_always_enabled"; Cmd="settings get global ble_scan_always_enabled"},
  @{Name="package_verifier_enable"; Cmd="settings get global package_verifier_enable"}
)
foreach ($c in $checks) { $v = (Get-Setting $c.Cmd | Out-String).Trim(); [pscustomobject]@{ setting=$c.Name; value=$v } }
Write-Host "`n== Network listeners (basic) =="
& $Adb shell "netstat -lntu 2>/dev/null | head -20"
