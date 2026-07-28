# 🚊 Transit Calendar App

A beautiful, feature-rich calendar application for managing your train, bus, and tram schedules. Built with Flutter for Android.

## ✨ Features

### 📅 Smart Calendar
- Month view with event indicators
- Day-by-day event listing
- Quick date navigation
- Event count badges

### 🚆 Multi-Transit Support
- **Train** 🚆 - Long-distance and local trains
- **Bus** 🚌 - City buses and routes
- **Tram** 🚊 - Streetcar and light rail
- Each with unique emoji indicators

### 🎨 4 Beautiful Themes
1. **Transit Blue** (Default) - Modern transit authority blue
2. **Subway Dark** - Dark metro aesthetic with gold accents
3. **Rail Elegant** - Classic rail transport look
4. **Bus Green** - Green transit branding

### 🌙 Dark Mode
- Full dark mode support
- Easy toggle in settings
- Respects system preferences
- Reduces eye strain in low light

### ⭐ Favorites System
- Star your frequent routes
- Quick access from favorites screen
- Perfect for regular commutes

### 📝 Full Event Management
- Create detailed transit events
- Edit existing events
- Delete events
- Add custom notes
- Set station information
- Track journey duration

### 💾 Local Storage
- All data stored on device
- No internet required
- No account needed
- Privacy-focused

### 🎯 Journey Information
- Departure and arrival times
- Route numbers
- From/To locations
- Duration calculation
- Station details

## 📱 Screenshots

```
┌─────────────────┐
│  TRANSIT CAL    │
│  Jul 2024       │
│  S M T W T F S  │
│   1 2 3 4 5 6   │
│ 7[8]9 10 11 12  │
│ 14 15 16 17 18  │
│ ─────────────── │
│ 🚆 Morning Comm. │
│ Sta → Downtown  │
│ 08:15 - 08:45   │
└─────────────────┘
```

## 🚀 Getting Started

### Quick Start (5 minutes)
```bash
# 1. Install Flutter (https://flutter.dev)
# 2. Clone/extract project
cd transit_calendar

# 3. Get dependencies
flutter pub get

# 4. Run
flutter run

# 5. Build APK
flutter build apk --release
```

See `QUICK_START.md` for detailed steps.

### Building APK
```bash
# Debug (testing)
flutter build apk --debug

# Release (distribution)
flutter build apk --release
```

Output: `build/app/outputs/apk/release/app-release.apk`

Full guide: See `BUILD_INSTRUCTIONS.md`

## 📚 Project Structure

```
transit_calendar/
├── lib/
│   ├── main.dart                 # App entry & theme setup
│   ├── models/
│   │   ├── transit_event.dart   # Event data model
│   │   └── theme_model.dart     # Theme definitions
│   ├── services/
│   │   └── event_service.dart   # Data management
│   └── screens/
│       ├── home_screen.dart     # Calendar & events
│       ├── add_event_screen.dart    # Create events
│       ├── event_detail_screen.dart # View/edit events
│       ├── favorites_screen.dart    # Favorites
│       └── settings_screen.dart     # Settings & themes
├── android/                      # Android configuration
├── pubspec.yaml                  # Flutter dependencies
├── BUILD_INSTRUCTIONS.md         # Detailed build guide
├── QUICK_START.md               # 5-minute setup
└── README.md                    # This file
```

## 🛠️ Technologies

- **Framework**: Flutter 3.0+
- **Language**: Dart
- **Database**: SharedPreferences (local storage)
- **UI**: Material Design 3
- **Calendar**: table_calendar package
- **Localization**: intl package

## 📋 Dependencies

```yaml
- table_calendar: Calendar widget
- intl: Date/time formatting
- shared_preferences: Local data storage
- uuid: Unique event IDs
- flutter_local_notifications: Notification support
```

See `pubspec.yaml` for complete list.

## 🎮 How to Use

### Add an Event
1. Tap the ➕ button
2. Select transit type (Train/Bus/Tram)
3. Fill in event details:
   - Name (e.g., "Morning Commute")
   - Route number
   - From/To stations
   - Start & end times
4. (Optional) Add notes and station info
5. Tap "Save Event"

### View Events
- Calendar shows dots on days with events
- Tap a day to see all events
- Tap an event to view details

### Edit Events
1. Tap an event to open details
2. Tap the ✏️ edit button
3. Modify fields
4. Tap "Save Changes"

### Star Favorites
- Tap the heart icon ♥️ on any event
- View all favorites in ⭐ Favorites tab
- Great for regular commutes!

### Change Theme
1. Tap ⚙️ Settings
2. Under "Color Theme", select desired theme:
   - 🚇 Transit Blue
   - 🌆 Subway Dark
   - 🚆 Rail Elegant
   - 🚌 Bus Green
3. Theme updates instantly

### Dark Mode
1. Tap ⚙️ Settings
2. Toggle "Dark Mode" switch
3. App theme switches to dark colors

## 🎨 Customization

### Change Colors
Edit `lib/models/theme_model.dart`:
```dart
static const Color _transitPrimary = Color(0xFF0066CC);
static const Color _transitAccent = Color(0xFFFF6B35);
```

### Modify Themes
Each theme defined in `ThemeModel` class with:
- Primary color
- Accent color
- Light and dark variants

### Add New Transit Type
In `lib/models/transit_event.dart`:
```dart
enum TransitType { train, bus, tram, yourNewType }
```

## ⚙️ Settings

Located in `lib/screens/settings_screen.dart`:
- Dark mode toggle
- Theme selection
- App version info
- About information

## 🔐 Privacy

- ✅ No account required
- ✅ No internet needed
- ✅ All data stored locally
- ✅ No tracking
- ✅ No ads
- ✅ Open source friendly

## 🐛 Troubleshooting

### App won't run
```bash
flutter clean
flutter pub get
flutter run
```

### Build errors
```bash
flutter doctor  # Check for issues
flutter pub get
flutter build apk
```

### Gradle issues
- Update Android SDK
- Check Java installation
- Clear build cache: `flutter clean`

See `BUILD_INSTRUCTIONS.md` for detailed troubleshooting.

## 🚀 Future Features

Potential enhancements:
- 📍 GPS integration for station location
- 🔔 Push notifications for departure times
- ☁️ Cloud backup (Google Drive)
- 🗺️ Map view of routes
- 📊 Journey analytics
- 📱 Widget for home screen
- 🌍 Multiple language support
- 🔗 Integration with transit APIs

## 📄 License

Personal use. Feel free to modify and distribute!

## 🤝 Contributing

Ideas for improvements?
- Add more transit types
- Implement notifications
- Enhance UI design
- Add features to favorites
- Improve theme system

## 📞 Support

- **Flutter Issues**: https://flutter.dev/docs
- **Flutter Community**: https://flutter.dev/community
- **Dart Docs**: https://dart.dev/guides

## 🎉 Credits

Built with:
- Flutter framework
- Material Design 3
- Community packages
- ☕ Coffee ☕

---

**Happy commuting! 🚆🚌🚊**

Made with ❤️ for transit enthusiasts.

_Last updated: July 2026_
