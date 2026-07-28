# Transit Calendar - Build Instructions

A modern calendar app for managing train, bus, and tram events with beautiful themes and features.

## 📱 Features

- 🗓️ **Calendar View** - Beautiful month calendar with event indicators
- 🚆 **Multi-Transit Support** - Train, Bus, and Tram events
- 🎨 **4 Stunning Themes**:
  - Transit Blue (Default)
  - Subway Dark
  - Rail Elegant
  - Bus Green
- 🌙 **Dark Mode** - Full dark theme support
- ⭐ **Favorites** - Star your favorite routes
- ✏️ **Event Management** - Create, edit, and delete events
- 📝 **Route Details** - Full trip information with notes
- 💾 **Local Storage** - All data saved on your device

## Prerequisites

1. **Flutter SDK** - [Install Flutter](https://flutter.dev/docs/get-started/install)
2. **Android SDK** - [Install Android Studio](https://developer.android.com/studio) or Android SDK Command-line Tools
3. **Java Development Kit (JDK)** - Version 11 or higher

## Installation Steps

### 1. Extract and Navigate
```bash
cd transit_calendar
```

### 2. Get Flutter Dependencies
```bash
flutter pub get
```

### 3. Configure Android (First Time Only)

#### Option A: Using Android Studio
1. Open Android Studio
2. Go to File → Open and select the `android` folder
3. Wait for Gradle sync to complete
4. Android Studio will handle most configuration automatically

#### Option B: Manual Setup
```bash
# Create local.properties file if it doesn't exist
cd android
# Edit local.properties and add:
# flutter.sdk=/path/to/flutter/sdk
# Example: flutter.sdk=/Users/yourname/flutter
```

### 4. Run on Emulator or Device

**To list available devices:**
```bash
flutter devices
```

**To run the app:**
```bash
flutter run
```

**To run in release mode (faster):**
```bash
flutter run --release
```

## 📦 Building an APK

### Debug APK (For Testing)
```bash
flutter build apk --debug
```
Output: `build/app/outputs/apk/debug/app-debug.apk`

### Release APK (For Distribution)

#### Step 1: Create a Keystore (First Time Only)
```bash
keytool -genkey -v -keystore ~/transit_calendar_keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias transit_calendar_key
```
You'll be prompted for passwords and keystore information. Remember your passwords!

#### Step 2: Create key.properties File
In the `android` folder, create a file named `key.properties`:

```properties
storePassword=your_store_password
keyPassword=your_key_password
keyAlias=transit_calendar_key
storeFile=/path/to/transit_calendar_keystore.jks
```

#### Step 3: Build the Release APK
```bash
flutter build apk --release
```

Output: `build/app/outputs/apk/release/app-release.apk`

## 🔧 Troubleshooting

### "Flutter SDK not found"
Make sure Flutter is installed and added to PATH:
```bash
flutter doctor
```

### "SDK location not found"
Create/edit `android/local.properties`:
```
flutter.sdk=/path/to/flutter
sdk.dir=/path/to/android/sdk
```

### "Gradle build failed"
```bash
flutter clean
flutter pub get
flutter build apk
```

### "Android SDK not found"
```bash
# Set ANDROID_SDK_ROOT environment variable
export ANDROID_SDK_ROOT=/path/to/android/sdk
```

## 📱 Installing the APK

### On Physical Device
1. Enable "Unknown Sources" in Settings → Security
2. Transfer APK file to device
3. Open file manager and tap the APK to install

### Using Command Line
```bash
# Debug APK
flutter install

# Or manually:
adb install path/to/app-release.apk
```

## 🎨 Theme Customization

To modify themes, edit `lib/models/theme_model.dart`:

```dart
// Example: Change Transit Blue theme
static const Color _transitPrimary = Color(0xFF0066CC);
static const Color _transitAccent = Color(0xFFFF6B35);
```

## 📲 App Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── transit_event.dart   # Event data model
│   └── theme_model.dart     # Theme definitions
├── services/
│   └── event_service.dart   # Data persistence
└── screens/
    ├── home_screen.dart     # Calendar view
    ├── add_event_screen.dart # Create events
    ├── event_detail_screen.dart # Event details
    ├── settings_screen.dart # Settings
    └── favorites_screen.dart # Favorites
```

## 🚀 Development Tips

1. **Hot Reload** - Press 'R' while running to reload code changes
2. **Debug** - Use `flutter logs` to see console output
3. **Performance** - Build release APKs to test actual performance

## 📄 APK Information

- **Minimum SDK**: Android 5.1 (API 21)
- **Target SDK**: Android 14 (API 34)
- **Size**: ~50-60MB (depends on build optimization)

## ❓ FAQ

**Q: Can I use this app without internet?**
A: Yes! All data is stored locally on your device.

**Q: How do I backup my events?**
A: Currently saved to device storage. Consider implementing cloud backup for future versions.

**Q: Can I change the app icon?**
A: Yes! Replace images in `android/app/src/main/res/mipmap-*` folders.

## 🤝 Contributing

Feel free to customize and enhance the app with:
- Additional transit types
- Notification reminders
- GPS location tracking
- Cloud synchronization
- Dark mode fine-tuning

## 📝 License

This app is provided as-is for personal use.

## Support

For issues with Flutter, see:
- [Flutter Documentation](https://flutter.dev/docs)
- [Flutter Troubleshooting](https://flutter.dev/docs/testing/troubleshooting)
- [Android Studio Help](https://developer.android.com/studio/intro)

---

**Happy commuting! 🚆🚌🚊**
