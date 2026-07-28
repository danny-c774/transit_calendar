# 🚀 Quick Start Guide - Transit Calendar

Get the app running in under 10 minutes!

## ⚡ TL;DR - Fastest Path

```bash
# 1. Install Flutter (if needed)
# https://flutter.dev/docs/get-started/install

# 2. Navigate to project
cd transit_calendar

# 3. Get dependencies
flutter pub get

# 4. Run on device/emulator
flutter run

# 5. Build APK
flutter build apk --release
```

Your APK will be at: `build/app/outputs/apk/release/app-release.apk`

---

## Step-by-Step

### Check Flutter Installation
```bash
flutter doctor
```
All checks should pass with checkmarks ✓

### Install Dependencies
```bash
cd transit_calendar
flutter pub get
```

### Run the App
```bash
# On emulator or connected device
flutter run

# In release mode (faster)
flutter run --release
```

### Create Test Data
1. Tap the ➕ button to add a new event
2. Fill in:
   - Event name: "Morning Commute"
   - Type: Train
   - From: Central Station
   - To: Downtown
   - Route: Line 5
   - Times: Pick any time
3. Tap "Save Event"

### Try the Features
- 🎨 Tap ⚙️ Settings → Change color theme
- 🌙 Toggle dark mode in Settings
- ⭐ Tap the heart icon to favorite routes
- ✏️ Tap an event to view/edit details
- 📅 Navigate months to see different events

---

## Building the APK

### Debug APK (Quick, for testing)
```bash
flutter build apk --debug
```
→ `build/app/outputs/apk/debug/app-debug.apk` (~60MB)

### Release APK (Optimized, for distribution)
```bash
flutter build apk --release
```
→ `build/app/outputs/apk/release/app-release.apk` (~20-30MB)

**Note:** Release builds require signing setup (see full guide)

---

## Installing on Your Phone

### Via USB (Recommended)
1. Enable Developer Mode:
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times
   - Go to Settings → Developer Options → USB Debugging: ON

2. Connect phone via USB
3. Run:
   ```bash
   flutter install
   ```

### Via APK File
1. Download APK to phone
2. Open file manager → tap APK
3. Follow installation prompts

---

## Common Issues

| Issue | Fix |
|-------|-----|
| "Flutter not found" | Add Flutter to PATH or use full path to `flutter` |
| "No devices found" | `flutter emulators --launch Pixel_4` or connect phone |
| "Gradle sync failed" | Run `flutter clean && flutter pub get` |
| "Build failed" | Check `flutter doctor` for missing dependencies |

---

## What's Inside

- **🗓️ Calendar** - See all your transit events
- **🚆 Transit Types** - Train, Bus, Tram emojis
- **🎨 4 Themes** - Transit Blue, Subway Dark, Rail Elegant, Bus Green
- **⭐ Favorites** - Quick access to regular routes
- **✏️ Full CRUD** - Create, read, update, delete events
- **💾 Local Storage** - No login needed, data on device

---

## Next Steps

1. ✅ Get it running (`flutter run`)
2. ✅ Add some test events
3. ✅ Try different themes
4. ✅ Build APK (`flutter build apk --release`)
5. ✅ Share with friends!

---

## Want to Customize?

See `BUILD_INSTRUCTIONS.md` for:
- Changing app icon
- Modifying themes
- Adjusting colors
- Adding features

---

**Questions?** Check the full `BUILD_INSTRUCTIONS.md` guide or see Flutter docs at https://flutter.dev/docs
