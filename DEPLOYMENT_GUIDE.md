# Panduan Deployment Aplikasi Scan KTM

## 🚀 Quick Start

### Prasyarat
- Flutter SDK sudah terinstall
- Android Studio / VS Code dengan Flutter extension
- Device Android atau Emulator

### Install Dependencies
```bash
cd flutter_project_smurf
flutter pub get
```

### Jalankan Aplikasi
```bash
# Pastikan device/emulator sudah running
flutter devices

# Run aplikasi
flutter run
```

## 📱 Build untuk Android

### 1. Build APK (Debug)
```bash
flutter build apk --debug
```
Output: `build/app/outputs/flutter-apk/app-debug.apk`

### 2. Build APK (Release)
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### 3. Build App Bundle (untuk Google Play)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

### 4. Split APK per ABI (ukuran lebih kecil)
```bash
flutter build apk --split-per-abi
```
Output:
- `app-armeabi-v7a-release.apk`
- `app-arm64-v8a-release.apk`
- `app-x86_64-release.apk`

## 🍎 Build untuk iOS

### 1. Build iOS App
```bash
flutter build ios --release
```

### 2. Open di Xcode
```bash
open ios/Runner.xcworkspace
```

### 3. Archive dan Submit ke App Store
1. Pilih Generic iOS Device
2. Product > Archive
3. Distribute App

## 🔧 Konfigurasi Sebelum Deploy

### Android - AndroidManifest.xml
Sudah dikonfigurasi:
- ✅ Camera permission
- ✅ Camera feature

### iOS - Info.plist
Sudah dikonfigurasi:
- ✅ NSCameraUsageDescription

### Update App Info
Edit `pubspec.yaml`:
```yaml
name: flutter_project_smurf
description: "Sistem Scanning KTM Mahasiswa"
version: 1.0.0+1
```

### Update App Name

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
android:label="Scan KTM Smurf"
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>CFBundleDisplayName</key>
<string>Scan KTM Smurf</string>
```

## 📦 Testing Build

### Install APK ke Device
```bash
# Build APK
flutter build apk --release

# Install ke device
flutter install
```

### Atau install manual:
```bash
adb install build/app/outputs/flutter-apk/app-release.apk
```

## 🎨 Customize App Icon

### 1. Install flutter_launcher_icons
```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/app_icon.png"
```

### 2. Generate Icons
```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

## 🔐 Code Signing (Android)

### 1. Generate Keystore
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

### 2. Konfigurasi key.properties
Buat file `android/key.properties`:
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<path-to-keystore>
```

### 3. Update build.gradle
Edit `android/app/build.gradle`:
```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    ...
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

## 📊 Optimize Build Size

### 1. Enable Code Shrinking
`android/app/build.gradle`:
```gradle
buildTypes {
    release {
        minifyEnabled true
        shrinkResources true
        proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
    }
}
```

### 2. Split APK
```bash
flutter build apk --target-platform android-arm,android-arm64 --split-per-abi
```

### 3. Use App Bundle
```bash
flutter build appbundle
```

## 🧪 Testing Checklist

Sebelum deploy, pastikan:

- [ ] Aplikasi bisa di-build tanpa error
- [ ] Scanner berfungsi dengan baik
- [ ] CRUD operation berfungsi
- [ ] Database berfungsi normal
- [ ] Tidak ada memory leak
- [ ] UI responsive di berbagai ukuran layar
- [ ] Permission kamera berfungsi
- [ ] Testing dengan data real
- [ ] Testing di berbagai device/OS version

## 📝 Version Management

### Semantic Versioning
Format: `MAJOR.MINOR.PATCH+BUILD`

Contoh:
- `1.0.0+1` - Release pertama
- `1.0.1+2` - Bug fix
- `1.1.0+3` - Fitur baru minor
- `2.0.0+4` - Breaking changes

### Update Version
Edit `pubspec.yaml`:
```yaml
version: 1.0.1+2
```

## 🚀 Deployment Checklist

### Pre-Deployment
- [ ] Update version number
- [ ] Update app name dan description
- [ ] Customize app icon
- [ ] Test di real device
- [ ] Check permissions
- [ ] Remove debug code
- [ ] Update README

### Build
- [ ] Clean build
  ```bash
  flutter clean
  flutter pub get
  ```
- [ ] Build release
  ```bash
  flutter build apk --release
  ```
- [ ] Test release APK

### Post-Deployment
- [ ] Upload to distribution platform
- [ ] Update documentation
- [ ] Monitor crash reports
- [ ] Gather user feedback

## 📱 Distribution Options

### 1. Direct APK Distribution
- Upload APK ke Google Drive/Dropbox
- Share link ke users
- Install via file manager

### 2. Google Play Store
- Perlu Google Play Console account ($25 one-time)
- Build App Bundle
- Upload via Play Console
- Fill store listing
- Submit for review

### 3. Internal Testing
- TestFlight (iOS)
- Google Play Internal Testing
- Firebase App Distribution

## 🔍 Debugging Release Build

```bash
# Build release dengan debug symbols
flutter build apk --release --split-debug-info=build/debug-info

# Analyze APK size
flutter build apk --analyze-size
```

## 📞 Support & Troubleshooting

### Common Issues

**1. Build Failed**
```bash
flutter clean
flutter pub get
flutter build apk
```

**2. Camera Permission Denied**
- Check AndroidManifest.xml
- Check Info.plist (iOS)
- Request permission in app

**3. Database Error**
- Clear app data
- Reinstall app
- Check database migration

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Android Deployment](https://flutter.dev/docs/deployment/android)
- [iOS Deployment](https://flutter.dev/docs/deployment/ios)

---

**Good luck with deployment! 🎉**
