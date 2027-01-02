# Hyper Lock

Hyper Lock is an Android app for Xiaomi, Redmi, and POCO devices. Its launcher
icon uses a pastel violet-and-blue lock design, and the app opens directly to
its searchable, light-themed module list with original colorful icon tiles.

## Current modules

- **Clock format:** opens Android date and time settings, where the user can
  choose 12-hour or 24-hour time. Each module has a dedicated preview screen.
- **Status bar:** shows a styled preview and explains which controls Android exposes; opens display
  settings. Changing System UI icon layout, colors, or clock position requires
  modifying the device system; a regular app cannot do this.
- **Sound panel:** control media, ringtone, and alarm volume from Hyper Lock.
  Android does not allow an ordinary app to replace the system volume panel.
- **Notification history:** opens the Android notification settings page.
- **Fine Lock catalog:** includes LockStar, QuickStar, Routines+, ClockFace,
  MultiStar, NavStar, NotiStar, RegiStar, EdgeLighting+, App Booster,
  Battery Guardian, Theme Park, Nice Catch, SoundAssistant, and many more
  entries shown in the reference. Each catalog entry opens a specialized
  preview before offering an app-store search. LockStar opens its specified
  APKMirror release page in the browser; Hyper Lock does not install APK files
  automatically.

Hyper Lock requires no special setup. Android opens its own date/time settings
for clock format changes and keeps control of System UI.

## App updates

Hyper Lock checks GitHub Releases when opened (at most once a day) and can also
check when the update button is tapped. Publish a release with a version tag
higher than the installed app and attach the APK as `hyper-lock.apk`. The
download appears in Android Downloads; opening it starts Android's installer,
which requires user confirmation.

Android updates the existing installation and keeps app data only when the new
APK has the same package name and signing certificate as the installed APK.
Use the same private release-signing key for every release; debug APKs produced
on separate GitHub Actions runners do not share a signing key. Android does
not allow an ordinary app to silently install its own updates.

## Build

Open the project in Android Studio with Android SDK 35 installed, or run
`gradle assembleDebug` with a compatible Gradle installation.
