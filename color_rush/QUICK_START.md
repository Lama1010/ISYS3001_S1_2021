# Color Rush - Quick Start Guide ⚡

Get your game running in **under 10 minutes**!

## 🚀 Fast Track to Launch

### Step 1: Install Flutter (5 minutes)
```bash
# Download Flutter SDK
# Visit: https://docs.flutter.dev/get-started/install

# Verify installation
flutter doctor
```

### Step 2: Run the Game (2 minutes)
```bash
cd color_rush
flutter pub get
flutter run
```

**That's it!** The game is now running with test ads.

## 💰 Enable Real Ads (3 minutes)

### 1. Create AdMob Account
- Go to [admob.google.com](https://admob.google.com)
- Sign in with Google
- Click "Get Started"

### 2. Register Your App
- Click "Apps" → "Add App"
- Enter name: "Color Rush"
- Copy your **App ID**

### 3. Create Ad Units
Create these 3 ad units:
- Banner Ad (320x50)
- Interstitial Ad
- Rewarded Video Ad

Copy all the **Ad Unit IDs**.

### 4. Update Code
Edit `lib/services/ad_service.dart`:

Replace the test IDs (lines 20-50) with your IDs:
```dart
// Android Banner
return 'ca-app-pub-YOUR_ID_HERE';

// iOS Banner  
return 'ca-app-pub-YOUR_ID_HERE';

// Repeat for interstitial and rewarded
```

### 5. Update Config Files

**Android** - `android/app/src/main/AndroidManifest.xml` (line 30):
```xml
android:value="ca-app-pub-YOUR_APP_ID_HERE"/>
```

**iOS** - `ios/Runner/Info.plist` (line 45):
```xml
<string>ca-app-pub-YOUR_APP_ID_HERE</string>
```

## 📱 Build for Release

### Android
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### iOS
```bash
flutter build ios --release
```
Then open in Xcode and archive.

## 🏪 Publish

### Google Play
1. Create account: [play.google.com/console](https://play.google.com/console)
2. Create new app
3. Upload APK/AAB
4. Submit for review

### App Store
1. Create account: [developer.apple.com](https://developer.apple.com)
2. Open App Store Connect
3. Create new app
4. Upload build from Xcode
5. Submit for review

## 📊 Start Earning!

Once approved (1-3 days):
- Users download your game
- They see ads while playing
- You earn money automatically
- Check earnings in AdMob dashboard

## 💡 Quick Tips

1. **Test First**: Use test ads during development
2. **Real Device**: Always test on real phones
3. **Good Screenshots**: Take 3-5 exciting gameplay shots
4. **App Icon**: Make it colorful and eye-catching
5. **Description**: Highlight "addictive", "free", "fun"

## 🎯 Expected Timeline

- **Today**: Set up and test (30 min)
- **Tomorrow**: Create store assets (2 hours)
- **Day 3**: Submit to stores (1 hour)
- **Day 4-7**: Wait for approval
- **Day 7**: Launch! 🚀

## 📈 Revenue Expectations

**Conservative estimates:**
- 100 downloads: $1-5/day
- 1,000 downloads: $10-30/day
- 10,000 downloads: $100-300/day
- 100,000 downloads: $1,000-3,000/day

## 🆘 Need Help?

### Common Issues

**"Flutter not found"**
```bash
# Add Flutter to PATH
export PATH="$PATH:/path/to/flutter/bin"
```

**"No devices found"**
```bash
# Enable USB debugging on Android
# Or use emulator: flutter emulators --launch <emulator_id>
```

**"Ads not showing"**
- Check internet connection
- Verify ad IDs are correct
- Wait 24-48 hours for AdMob approval

### Resources
- Full guide: `DEPLOYMENT_GUIDE.md`
- Monetization: `MONETIZATION_STRATEGY.md`
- Project info: `PROJECT_SUMMARY.md`

## ✅ Launch Checklist

- [ ] Flutter installed
- [ ] Game runs on device
- [ ] AdMob account created
- [ ] Ad IDs updated
- [ ] Release build tested
- [ ] Store accounts created
- [ ] Screenshots captured
- [ ] App submitted

## 🎉 You're Ready!

Everything is set up. Just follow these steps and you'll have a published game earning money within a week!

**Questions?** Check the detailed guides in the project folder.

**Good luck! 🚀💰**

---

**Next Steps:**
1. Read `PROJECT_SUMMARY.md` for overview
2. Follow `DEPLOYMENT_GUIDE.md` for details
3. Study `MONETIZATION_STRATEGY.md` for revenue tips
