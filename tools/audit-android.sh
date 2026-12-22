#!/usr/bin/env bash
set -euo pipefail
ADB=${ADB:-adb}

echo "== FerOS Security audit =="
$ADB devices || true

check() { local name="$1" cmd="$2"; echo "[$name]"; $ADB shell "$cmd" 2>/dev/null || true; }
check captive_portal_mode "settings get global captive_portal_mode"
check captive_portal_detection_enabled "settings get global captive_portal_detection_enabled"
check private_dns_mode "settings get global private_dns_mode"
check private_dns_specifier "settings get global private_dns_specifier"
check wifi_scan_always_enabled "settings get global wifi_scan_always_enabled"
check ble_scan_always_enabled "settings get global ble_scan_always_enabled"
check package_verifier_enable "settings get global package_verifier_enable"

echo "== Network listeners (basic) =="
$ADB shell "netstat -lntu 2>/dev/null | head -20" || true
