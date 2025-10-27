# Color Rush 🎮

An addictive, fast-paced mobile game for Android and iOS where players tap colored tiles before they fade away!

## 🎯 Game Features

- **Progressive Difficulty**: Speed increases as you level up
- **Combo System**: Build combos for higher scores
- **Power-ups**:
  - ⭐ Bonus tiles for extra points
  - 🎬 Slow motion tiles for more time
  - 2️⃣ Double points tiles for 2x scoring
- **High Score Tracking**: Persistent local storage
- **Haptic Feedback**: Vibration on tile taps
- **Beautiful UI**: Gradient backgrounds and smooth animations
- **Ad Monetization**: Banner, interstitial, and rewarded video ads

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.35.7 or higher)
- Android Studio / Xcode
- Google AdMob account (for production ads)

### Installation

1. Clone the repository:
```bash
cd color_rush
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
# For Android
flutter run

# For iOS
flutter run -d ios
```

## 📱 Building for Production

### Android

1. Build APK:
```bash
flutter build apk --release
```

2. Build App Bundle (for Google Play):
```bash
flutter build appbundle --release
```

The APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

### iOS

1. Build for iOS:
```bash
flutter build ios --release
```

2. Open in Xcode and archive for App Store submission:
```bash
open ios/Runner.xcworkspace
```

## 💰 Ad Monetization Setup

The app currently uses **test ad units**. To enable real ads and start earning:

### 1. Create AdMob Account
- Go to [Google AdMob](https://admob.google.com/)
- Create an account and register your app

### 2. Get Your Ad Unit IDs
- Create ad units for:
  - Banner Ad
  - Interstitial Ad
  - Rewarded Video Ad

### 3. Update Ad IDs in Code

Edit `lib/services/ad_service.dart` and replace test IDs with your production IDs:

```dart
// Replace these with your AdMob IDs
static String get bannerAdUnitId {
  if (Platform.isAndroid) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // Your Android banner ID
  } else if (Platform.isIOS) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // Your iOS banner ID
  }
}

static String get interstitialAdUnitId {
  if (Platform.isAndroid) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // Your Android interstitial ID
  } else if (Platform.isIOS) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // Your iOS interstitial ID
  }
}

static String get rewardedAdUnitId {
  if (Platform.isAndroid) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // Your Android rewarded ID
  } else if (Platform.isIOS) {
    return 'ca-app-pub-XXXXXXXXXXXXXXXX/YYYYYYYYYY'; // Your iOS rewarded ID
  }
}
```

### 4. Update App IDs

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY"/>
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY</string>
```

## 🎮 How to Play

1. Tap colored tiles before they fade away
2. Build combos by tapping tiles consecutively
3. Collect power-up tiles for special abilities
4. Avoid missing tiles to maintain your combo
5. Survive as long as possible and beat your high score!

## 📊 Monetization Strategy

- **Banner Ads**: Displayed on home and game over screens (non-intrusive)
- **Interstitial Ads**: Shown every 3 games (balanced frequency)
- **Rewarded Video Ads**: Optional ads for bonus rewards (user choice)

## 🛠️ Tech Stack

- **Framework**: Flutter 3.35.7
- **Language**: Dart 3.9.2
- **Ad Platform**: Google AdMob
- **Storage**: SharedPreferences
- **Audio**: AudioPlayers
- **Animations**: Flutter Animate

## 📦 Dependencies

```yaml
dependencies:
  google_mobile_ads: ^5.2.0      # Ad monetization
  shared_preferences: ^2.3.3     # Local storage
  audioplayers: ^6.1.0           # Sound effects
  vibration: ^2.0.0              # Haptic feedback
  flutter_animate: ^4.5.0        # Animations
```

## 🎨 Customization

### Change Colors
Edit `lib/models/game_state.dart`:
```dart
static const List<Color> gameColors = [
  Colors.red,
  Colors.blue,
  Colors.green,
  // Add your custom colors
];
```

### Adjust Difficulty
Edit `lib/models/game_state.dart`:
```dart
int getSpawnInterval() {
  int baseInterval = 800;  // Change base spawn rate
  int reduction = (level - 1) * 50;  // Change difficulty curve
  // ...
}
```

### Modify Tile Lifetime
Edit `lib/models/tile.dart`:
```dart
int getLifetime() {
  switch (type) {
    case TileType.normal:
      return 2500;  // Milliseconds before tile fades
    // ...
  }
}
```

## 📈 Publishing

### Google Play Store
1. Create a Google Play Developer account
2. Build app bundle: `flutter build appbundle --release`
3. Upload to Google Play Console
4. Complete store listing and submit for review

### Apple App Store
1. Enroll in Apple Developer Program
2. Build for iOS: `flutter build ios --release`
3. Archive in Xcode and upload to App Store Connect
4. Complete app information and submit for review

## 🐛 Troubleshooting

### Ads not showing
- Ensure you're using test ad IDs during development
- Check internet connection
- Verify AdMob account is active
- Check logcat/console for ad loading errors

### Build errors
```bash
flutter clean
flutter pub get
flutter build apk
```

### iOS build issues
```bash
cd ios
pod install
cd ..
flutter build ios
```

## 📄 License

This project is open source and available for personal and commercial use.

## 🤝 Contributing

Feel free to fork, modify, and improve the game!

## 📞 Support

For issues or questions, please open an issue on the repository.

---

**Made with ❤️ using Flutter**

Start earning with your addictive mobile game! 🎮💰
