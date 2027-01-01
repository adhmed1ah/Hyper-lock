# Hyper Lock

Hyper Lock is an Android app for Xiaomi, Redmi, and POCO devices. Its dark,
scrollable module list uses original colorful icon tiles and gives direct
access to supported system customization controls.

## Current modules

- **Clock format:** apply 12-hour, 24-hour, or system-default time format with
  Shizuku (ADB or root backend).
- **Status bar:** explains which controls Android exposes and opens display
  settings. Changing System UI icon layout, colors, or clock position requires
  root and an LSPosed module; Shizuku alone cannot do this.
- **Sound panel:** control media, ringtone, and alarm volume from Hyper Lock.
  Android does not allow an ordinary app to replace the system volume panel.
- **Notification history:** opens the Android notification settings page.

## Shizuku setup

Install and start Shizuku using Wireless debugging, open the clock-format
module, and grant Hyper Lock permission when prompted. On non-rooted devices,
Shizuku must be restarted after reboot. If Shizuku is unavailable, the volume
controls and Android settings shortcuts still work.

## Build

Open the project in Android Studio with Android SDK 35 installed, or run
`gradle assembleDebug` with a compatible Gradle installation.
