# Travel Alarm App

Flutter onboarding app based on the provided Figma design.

## Features
- 3-step onboarding flow (Skip + Next + page indicator)
- Location permission & current location fetch
- Home screen shows selected location and alarms list UI
- Add alarm (date + time picker)
- Local notifications scheduled for alarms
- (Optional) Alarm persistence using local storage

## Project Structure

lib/
common_widgets/
constants/
features/
helpers/
networks/
main.dart

## Packages Used
- geolocator
- geocoding
- flutter_local_notifications
- timezone
- intl
- shared_preferences (optional)

## Setup
1. Install Flutter (stable)
2. Get packages:
   ```bash
   flutter pub get
## Getting Started

This project is a starting point for a Flutter application.

- Loom: https://www.loom.com/share/bd4022193871421fb950b0c38d7c6c25

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
