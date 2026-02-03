# Travel Alarm App

Flutter onboarding app based on the provided Figma design.
- Loom: https://www.loom.com/share/bd4022193871421fb950b0c38d7c6c25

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
3. Run:
   ```bash
   flutter run

### commit + push
```powershell
git add README.md
git commit -m "Docs: finalize README"
git push


  
