SilentAlertKB (iOS custom keyboard)

This repository contains a container app and a custom iOS Keyboard Extension that shows a Telegram-style in-keyboard banner with the text "кот, тише" when trigger phrases are detected while typing. Triggers are bundled offline in Resources and never leave the device.

Key points
- Autodetect trigger phrases before sending a message
- Haptic feedback only (respects Silent mode)
- No network, no telemetry

Project generation
- The project uses XcodeGen. On a Mac with Xcode installed:
  1) brew install xcodegen
  2) xcodegen generate
  3) Open SilentAlertKB.xcodeproj in Xcode

Build & install (Mac required)
1) Set unique bundle IDs and signing team in Xcode
2) Build the app and extension → Archive → Export .ipa
3) On Windows, use AltServer/AltStore to sideload the .ipa onto iPhone
4) iOS Settings → General → Keyboard → Keyboards → Add New Keyboard… → SilentAlertKB
5) (Optional) Allow Full Access only if you later add sound

Structure
- App/ (container app, settings/preview)
- KeyboardExtension/ (keyboard UI and logic)
- Shared/ (shared code and resources)
- project.yml (XcodeGen spec)

Security & Privacy
- No network access
- No pasteboard reads
- Triggers are stored locally in the app/extension bundle


