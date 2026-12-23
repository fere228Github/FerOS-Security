#!/usr/bin/env bash
set -u
ADB="${ADB:-adb}"
a(){ echo; echo "== $* =="; $ADB shell "$*" 2>&1 || true; }
$ADB devices || true
a getprop ro.build.type
a getprop ro.build.tags
a getprop ro.secure
a getprop ro.debuggable
a getprop ro.adb.secure
a getprop persist.sys.usb.config
a getprop init.svc.adbd
a getenforce
a getprop ro.boot.verifiedbootstate
a getprop ro.boot.vbmeta.device_state
a getprop ro.crypto.state
a getprop ro.crypto.type
a "settings get global adb_enabled"
a "settings get global private_dns_mode"
a "settings get global private_dns_specifier"
a "settings get global captive_portal_mode"
a "settings get global package_verifier_enable"
a "settings get global upload_apk_enable"
echo
echo "Expected (Security): user build, ro.secure=1, ro.debuggable=0, adb disabled by default, SELinux enforcing, Private DNS hostname dns.quad9.net, captive portal off, verifier/upload off."
