# VirtualPandit

A mobile app for booking Hindu priests (Pandits) for religious ceremonies and rituals, with a built-in Mantra Library featuring audio playback.

Built with Flutter for Android. All data is served from local JSON files — no backend or API required.

---

## Screenshots

| Pandit Directory | Pandit Profile | Booking Flow |
|---|---|---|
| Browse & filter pandits near you | Full-cover photo, services, muhurat | Calendar picker with auspicious dates |

| Booking Confirmation | Mantra Library | Mantra Player |
|---|---|---|
| Booking summary with pandit photo | 4 categories, search | Sanskrit text + simulated audio |

---

## Tech Stack

| Layer | Choice |
|---|---|
| Framework | Flutter 3.41.6 / Dart 3.11.4 |
| Platform | Android |
| State management | Provider 6.x |
| Navigation | go_router 14.x |
| Fonts | google_fonts (Inter) |
| Data | Local JSON assets (no API) |

---

## Prerequisites

Make sure the following are installed before running the project:

1. **Flutter SDK** — version 3.41.x or later
   ```bash
   flutter --version
   ```
   → Install from [flutter.dev](https://docs.flutter.dev/get-started/install)

2. **Android SDK** — API level 21+ (Android 5.0 Lollipop and above)
   - Install via [Android Studio](https://developer.android.com/studio) or the standalone SDK

3. **Android device or emulator**
   - Physical device: enable **Developer Options → USB Debugging**
   - Emulator: create a device via Android Studio's AVD Manager

4. **Java 17+** (required by the Android build toolchain)

Verify your environment is ready:
```bash
flutter doctor
```
All checks under **Android toolchain** should show a checkmark.

---

## Installation

```bash
# 1. Clone the repository
git clone <repo-url>
cd virtual_pandit

# 2. Install Flutter dependencies
flutter pub get
```

That's it — no `.env` files, no API keys, no backend setup needed.

---

## Running the App

### On a physical Android device

```bash
# Connect your device via USB, then:
flutter devices          # verify your device is listed
flutter run
```

### On an Android emulator

```bash
# Start an emulator from Android Studio (AVD Manager), then:
flutter run
```

### Targeting a specific device

```bash
flutter devices          # list all connected devices
flutter run -d <device-id>
```

### Debug vs Release build

```bash
# Debug (default — hot reload enabled)
flutter run

# Release (optimized, no debug overlay)
flutter run --release
```

---

## Project Structure

```
virtual_pandit/
├── assets/
│   └── data/
│       ├── pandits.json       # 5 pandit profiles with slots & muhurats
│       ├── mantras.json       # 11 mantras across 4 categories
│       └── bookings.json      # empty; bookings appended in-memory at runtime
│
├── lib/
│   ├── main.dart              # App entry point, MultiProvider setup
│   │
│   ├── core/
│   │   ├── models/            # PanditModel, MantraModel, BookingModel
│   │   ├── services/          # MockDataService (rootBundle JSON loader)
│   │   └── theme/             # Dharma Digital design tokens
│   │       ├── app_colors.dart
│   │       ├── app_text_styles.dart
│   │       ├── app_spacing.dart
│   │       ├── app_radius.dart
│   │       └── app_theme.dart
│   │
│   ├── navigation/
│   │   ├── app_router.dart    # GoRouter route definitions
│   │   └── main_scaffold.dart # Persistent bottom navigation shell
│   │
│   ├── shared/
│   │   └── widgets/           # AppButton, AppCard, AppChip, AppAvatar
│   │
│   └── features/
│       ├── pandits/           # Directory, Profile screens + provider
│       ├── booking/           # Modal, Confirmation, My Bookings + provider
│       └── mantras/           # Library, Category, Player screens + provider
│
└── test/
    └── widget_test.dart       # Smoke test: app launches, bottom nav visible
```

---

## Features

### Pandit Discovery
- Location-aware directory (city shown in header)
- Filter by category: All, Vedic, Astrology, Vastu
- Real-time name search
- Cards showing photo, rating, services, distance, availability

### Pandit Profile
- Full-cover photo  with gradient overlay
- Service tags with expandable "+N More"
- Languages spoken
- Next Available Muhurat with Fast Filling indicator
- "Check Availability / Book Now" → opens booking sheet

### Booking Flow
- Month calendar with saffron dots marking auspicious muhurats
- Time slot selection (slots pulled from pandit's JSON data)
- Address & special instructions input
- Inline booking confirmed state → auto-navigates to confirmation

### Mantra Library
- 4 categories: Morning Prayers, Festival Pujas, Navagraha Shanti, Daily Chants
- Search across all mantras and deities
- Category → mantra list → player flow

### Mantra Player
- Full Sanskrit text display
- English interpretation
- Simulated playback with progress scrubber and timestamps

---

## Development

### Run tests
```bash
flutter test
```

### Static analysis
```bash
flutter analyze
```

### Hot reload (while app is running)
Press `r` in the terminal to hot reload, or `R` for a full restart.

### Build APK
```bash
# Debug APK
flutter build apk --debug


---

## Design System

The app uses the **Dharma Digital** design system, inspired by the spiritual nature of the platform:

| Token | Value |
|---|---|
| Primary (Saffron) | `#E67E22` |
| Surface (Teal-white) | `#EEFCFD` |
| Font | Inter (via google_fonts) |
| Spacing unit | 8px grid |
| Card radius | 16px |
| Button radius | 12px |
| Bottom sheet radius | 24px |

---

## Notes

- **No network API calls** — all pandit and mantra data loads from `assets/data/*.json` via Flutter's `rootBundle`. Pandit photos use `pravatar.cc` URLs (internet connection required for photos only).
- **Bookings are in-memory** — created bookings persist for the session but reset on app restart. A real backend integration would replace `MockDataService`.
- **Audio playback is simulated** — the mantra player uses a `Timer` to advance the progress bar. Actual audio files are not bundled; integrating `just_audio` would enable real playback.

## Troubleshooting

**Time slots not showing in the booking calendar?**
The app prevents booking in the past. If the mock data in `assets/data/pandits.json` contains dates that are now in the past, time slots will not appear. To fix this, update the dates inside `availableSlots` and `auspiciousDates` in the JSON file to current or future dates.