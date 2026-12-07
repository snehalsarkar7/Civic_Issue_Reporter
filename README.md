# 🏛️ Civic Issue Reporter — Mobile Application

> **"See it. Report it. Improve your city."**

A production-quality **Civic Issue Reporter** mobile application built with **Flutter & Dart**, targeting both **Android and iOS**. The app empowers citizens to report civic problems such as potholes, broken streetlights, garbage dumps, damaged roads, water leakages, and other public infrastructure hazards with photo evidence, GPS location tagging, reverse geocoding, and offline-first local database storage.

---

## 📥 Direct Download Options

Click the button below to download and install the APK directly on your Android device:

<div align="center">

[![Direct Download Android APK](https://img.shields.io/badge/⚡_Direct_Download-Android_APK_(v1.0.0)-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/snehalsarkar7/Civic_Issue_Reporter/raw/main/releases/app-release.apk)
&nbsp;&nbsp;
[![View Releases Page](https://img.shields.io/badge/🚀_View-GitHub_Releases-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases)

</div>

### 📦 Quick Download Links Table

| Platform | Format | Direct Download Link | Description |
| :--- | :---: | :---: | :--- |
| **Android** | `.apk` (Direct) | [⬇️ **Download Android APK (Direct Link)**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/raw/main/releases/app-release.apk) | Direct installer for any Android phone (Android 8.0+) |
| **Android** | `.apk` (Mirror) | [🌐 **Download Mirror (Raw Git Link)**](https://raw.githubusercontent.com/snehalsarkar7/Civic_Issue_Reporter/main/releases/app-release.apk) | Fast direct raw download mirror |
| **GitHub Releases** | All Assets | [🚀 **View GitHub Releases Page**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases) | Full release notes & changelog |

---

### 📲 Quick Installation Instructions

#### For Android (.apk):
1. Tap [**Download Android APK**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/raw/main/releases/app-release.apk) on your mobile browser.
2. Once downloaded, open the file from your notifications or Downloads folder.
3. Tap **Install** (if prompted by Android, allow *"Install from this source"*).
4. Launch and start reporting civic issues!

#### For iOS:
1. Clone the repository and run on your connected iPhone:
   ```bash
   flutter run --release
   ```

---

## 📱 Features

- **⚡ Fast 5-Step Report Wizard**:
  1. **Category**: Choose from 10 civic categories (Pothole, Broken Streetlight, Garbage Dump, Water Leakage, Damaged Road, Drainage Issue, Traffic Signal, Public Property Damage, Illegal Dumping, Other).
  2. **Photo Evidence**: Capture photos with the native camera or select up to 5 photos from the device gallery. Includes zoomable full-screen viewer and deletion.
  3. **Location Pinning**: Automatic device GPS location fetching with fallback coordinates and reverse geocoded street-level addresses.
  4. **Description**: Detailed context with minimum length enforcement and character counters.
  5. **Review & Submit**: Full verification preview before permanent local persistence.
- **💾 Offline-First Report Storage**:
   - Reports are stored locally in the **Hive NoSQL database** first.
   - When Firebase is configured, reports also synchronize with **Cloud Firestore**; local data remains available if cloud access is unavailable.
  - Photo files are permanently copied to local app storage (`civic_reports/{reportId}/photo_xxx.jpg`).
- **🔐 Google Sign-In**: Firebase Authentication sign-in on supported platforms, with a local Demo Mode fallback when Firebase is not configured.
- **📍 Interactive Maps**: Google Map visualization of all community reports with category markers and modal preview sheets.
- **📊 Real-time Dashboard & Statistics**: Live tracking of submitted, in-progress, and resolved issues.
- **🔍 Search, Filter & Sort**: Fast full-text search by ID, category, description, and area; filter chips by status; sort by newest/oldest/status.
- **📈 Visual Status Timeline**: Interactive lifecycle tracker (`Submitted` ➔ `Under Review` ➔ `Assigned` ➔ `In Progress` ➔ `Resolved` / `Rejected`).
- **🧪 Demo Simulator & Seed Tools**: Pre-populated realistic sample data and interactive status transition simulator for testing and presentations.
- **🎨 Civic-Tech Design System**: Material 3 theming with Light, Dark, and System modes.

---

## 🏗️ Clean Architecture & Project Structure

The project follows clean architecture principles with strict separation of concerns:

```
lib/
├── core/
│   ├── constants/           # Core constants
│   ├── seed/                # Sample civic issues seeder (SeedDataService)
│   ├── theme/               # AppColors, Material 3 Light & Dark AppTheme
│   └── utils/               # IdGenerator (CIV-YYYY-XXXXXX), DateFormatter
├── data/
│   ├── models/              # Model serialization & mapping
│   └── repositories/        # LocalReportRepository (Hive) & HybridReportRepository (Firestore sync)
├── domain/
│   ├── entities/            # CivicReport, CivicCategory, ReportStatus, StatusUpdate
│   └── repositories/        # Abstract ReportRepository contract
├── services/
│   ├── auth/                # Firebase Authentication & Google Sign-In, plus Demo Mode
│   ├── firebase/            # Safe Firebase initialization and offline fallback
│   ├── camera/              # CameraService (Camera & Multi-image picker)
│   ├── location/            # LocationService (GPS & Reverse Geocoding)
│   ├── preferences/         # PreferencesService (Theme & settings persistence)
│   └── storage/             # StorageService (Permanent photo directory manager)
├── presentation/
│   ├── controllers/         # Riverpod StateNotifiers & Providers
│   ├── screens/
│   │   ├── splash/          # Animated logo splash screen
│   │   ├── main_shell/      # Bottom navigation shell with Report FAB
│   │   ├── home/            # Dashboard greeting, stats, category grid, recent reports
│   │   ├── create_report/   # 5-step report creation flow
│   │   ├── success/         # Animated submission confirmation with Tracking ID
│   │   ├── reports/         # Searchable, filterable report list
│   │   ├── report_detail/   # Photo gallery, lifecycle timeline, status simulator
│   │   ├── map/             # Fullscreen map with category markers
│   │   └── profile/         # Citizen profile, storage manager, demo tools
│   └── widgets/             # Reusable UI components (StatCard, ReportCard, StatusBadge, etc.)
└── main.dart                # Application entry point, Firebase bootstrap & Riverpod Scope
```

Reports use `HybridReportRepository`: Hive is the local data store, and Cloud Firestore synchronization is enabled when Firebase initializes successfully.

---

## 🚀 Getting Started

### 1. Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.35.6 or compatible)
- Dart SDK 3.9.2 or compatible (as constrained by `pubspec.yaml`)
- Android Studio / Xcode for device simulation and builds

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run Application

```bash
# Run on connected Android or iOS device
flutter run
```

### Firebase and Google Sign-In

Android Firebase configuration is included in `android/app/google-services.json`, and Android/Web Firebase options are defined in `lib/firebase_options.dart`. To use Google Sign-In and cloud report synchronization:

1. In the Firebase Console for your project, enable **Google** under Authentication sign-in providers and create or select a Cloud Firestore database.
2. Register the Android app with application ID `com.civictech.reporter.civic_issue_reporter`.
3. Add the SHA-1 and SHA-256 fingerprints for each signing key used to build the app (including debug and release keys) in Firebase project settings, then download the refreshed `google-services.json` into `android/app/`.
4. Android sign-in uses the Web OAuth client ID from the Firebase configuration. The current value is the default in `lib/services/auth/auth_service.dart`; to override it for another Firebase project, run:
   ```bash
   flutter run --dart-define=GOOGLE_SERVER_CLIENT_ID=<web-client-id>
   ```

Without valid Firebase options, the app continues in Demo Mode and stores reports locally. Other platforms need their own Firebase app registrations and generated options; run `flutterfire configure` after setting them up.

### Android Build Toolchain

The Android project is configured for Android Gradle Plugin 8.9.1, Gradle 8.12, Kotlin 2.4.0, and Java/Kotlin JVM target 11. Keep Kotlin plugin and dependency versions aligned if changing the toolchain.

---

## 🔐 Permissions Configuration

### Android Configuration (`android/app/src/main/AndroidManifest.xml`)

The following permissions are configured:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" android:maxSdkVersion="32" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" android:maxSdkVersion="29" />
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
```

### iOS Configuration (`ios/Runner/Info.plist`)

The following usage description keys are configured:

```xml
<key>NSCameraUsageDescription</key>
<string>Camera access is required to capture evidence of civic issues.</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Photo access is required to attach evidence of civic issues.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Location access is required to automatically tag your civic report.</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>Location access is required to automatically tag your civic report.</string>
```

---

## 🗺️ Google Maps Setup

1. Obtain an API key from the [Google Cloud Console](https://console.cloud.google.com/) with **Maps SDK for Android** and **Maps SDK for iOS** enabled.
2. **Android**: Update `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <meta-data
       android:name="com.google.android.geo.API_KEY"
       android:value="YOUR_GOOGLE_MAPS_API_KEY_HERE" />
   ```
3. **iOS**: In `ios/Runner/AppDelegate.swift`, supply the API key:
   ```swift
   GMSServices.provideAPIKey("YOUR_GOOGLE_MAPS_API_KEY_HERE")
   ```

---

## 💾 How Local Storage Works

1. **Hive NoSQL Database**: Reports are serialized into key-value documents in Hive box `civic_reports_box`.
2. **Local Photo Storage**: Photos chosen from camera or gallery are permanently copied by `StorageService` to:
   ```
   <App_Documents_Directory>/civic_reports/{reportId}/photo_001.jpg
   ```
3. **Report Deletion**: Deleting a report automatically purges its dedicated folder and image files.
4. **Storage Manager**: View total photo storage usage in MB under Citizen Profile with one-click cleanup.

---

## 🧪 Running Automated Tests

Run all unit tests, model validations, and widget tests:

```bash
flutter test
```

Run static analysis:

```bash
dart analyze
```

---

## 📦 Building for Production

### Android APK / App Bundle

```bash
# Release APK
flutter build apk --release

# Release App Bundle (Google Play)
flutter build appbundle --release
```

### iOS Release Build

```bash
flutter build ios --release
```

---

## ☁️ Firebase Data Behavior

The app uses Firebase Authentication for Google sign-in and Cloud Firestore for optional report synchronization. Reports are written to Hive first; Firestore reads and writes are attempted when Firebase is initialized, with local Hive data used as a fallback when cloud access fails. Photos remain in local app storage and are not uploaded by the current repository implementation. Configure Firestore security rules before opening a database to users.

---

## 📄 License

Developed for Civic Technology and Municipal Infrastructure Governance.
