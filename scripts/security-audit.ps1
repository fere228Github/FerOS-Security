param(
  [string]$Adb = "adb"
)
$ErrorActionPreference = "Continue"
function A($cmd) {
  Write-Host "`n== $cmd =="
  try { & $Adb shell $cmd 2>&1 } catch { $_ }
}
Write-Host "FerOS Security audit (ADB)"
& $Adb devices
A "getprop ro.build.type"
A "getprop ro.build.tags"
A "getprop ro.secure"
A "getprop ro.debuggable"
A "getprop ro.adb.secure"
A "getprop persist.sys.usb.config"
A "getprop init.svc.adbd"
A "getenforce"
A "getprop ro.boot.verifiedbootstate"
A "getprop ro.boot.vbmeta.device_state"
A "getprop ro.crypto.state"
A "getprop ro.crypto.type"
A "settings get global adb_enabled"
A "settings get global private_dns_mode"
A "settings get global private_dns_specifier"
A "settings get global captive_portal_mode"
A "settings get global package_verifier_enable"
A "settings get global upload_apk_enable"
A "pm list features | grep -i biometric"
A "dumpsys package com.feros.guard | grep -i 'enabled\|hidden\|User 0'"
Write-Host "`nPASS/FAIL summary (manual review required for some items):"
Write-Host "- build type should be user/userdebug(not eng), ro.secure=1, ro.debuggable=0, adb disabled by default"
