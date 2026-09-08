# 🏛️ Civic Issue Reporter — Mobile Application

> **"See it. Report it. Improve your city."**

A production-quality **Civic Issue Reporter** mobile application built with **Flutter & Dart**, targeting both **Android and iOS**. The app empowers citizens to report civic problems such as potholes, broken streetlights, garbage dumps, damaged roads, water leakages, and other public infrastructure hazards with photo evidence, GPS location tagging, reverse geocoding, and offline-first local database storage.

---

## 📥 Direct Download Options

Click below to download the application directly to your device:

<div align="center">

[![Direct Download Android APK](https://img.shields.io/badge/⚡_Direct_Download-Android_APK_(v1.0.0)-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/download/v1.0.0/Civic-Issue-Reporter-Android.apk)
&nbsp;&nbsp;
[![Direct Download iOS Payload](https://img.shields.io/badge/⚡_Direct_Download-iOS_Payload_(v1.0.0)-000000?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/download/v1.0.0/Civic-Issue-Reporter-iOS-Payload.zip)

</div>

### 📦 Quick Download Links Table

| Platform | Package | Direct Download Link | Description |
| :--- | :---: | :---: | :--- |
| **Android** | `.apk` | [⬇️ **Download Android APK**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/download/v1.0.0/Civic-Issue-Reporter-Android.apk) | Direct installer for any Android phone (Android 8.0+) |
| **Android** | `.aab` | [⬇️ **Download Android AppBundle**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/download/v1.0.0/Civic-Issue-Reporter-Android.aab) | For Google Play Store submission |
| **iOS** | `.zip` | [⬇️ **Download iOS Payload**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/download/v1.0.0/Civic-Issue-Reporter-iOS-Payload.zip) | iOS Runner payload for testing & deployment |
| **All Releases** | Assets | [🚀 **View Latest Release Page**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/latest) | Full release notes, changelog & assets |

---

### 📲 Quick Installation Instructions

#### For Android (.apk):
1. Tap [**Download Android APK**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/download/v1.0.0/Civic-Issue-Reporter-Android.apk) on your mobile browser.
2. Once downloaded, tap the file in your notification bar or downloads folder.
3. Tap **Install** (if prompted, enable *"Install from this source"* in browser settings).
4. Launch and start reporting civic issues!

#### For iOS:
1. Download the [**iOS Payload (.zip)**](https://github.com/snehalsarkar7/Civic_Issue_Reporter/releases/download/v1.0.0/Civic-Issue-Reporter-iOS-Payload.zip) or clone and run:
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
- **💾 Offline-First Local Storage**:
  - Reports stored in high-performance **Hive NoSQL database**.
  - Photo files are permanently copied to local app storage (`civic_reports/{reportId}/photo_xxx.jpg`).
  - Works 100% offline without requiring any cloud server or login.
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
│   └── repositories/        # LocalReportRepository (Hive NoSQL implementation)
├── domain/
│   ├── entities/            # CivicReport, CivicCategory, ReportStatus, StatusUpdate
│   └── repositories/        # Abstract ReportRepository contract
├── services/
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
└── main.dart                # Application entry point & Riverpod Scope
```

---

## 🚀 Getting Started

### 1. Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.24.0 or higher)
- [Dart SDK](https://dart.dev/get-dart) (version 3.5.0 or higher)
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

## ☁️ Future Cloud Backend / Firebase Migration

Because the app is built on clean architecture, integrating Firebase or a REST backend requires **zero changes to the UI layer**:

1. Create `lib/data/repositories/firebase_report_repository.dart` implementing `ReportRepository`:
   ```dart
   class FirebaseReportRepository implements ReportRepository {
     final FirebaseFirestore _firestore = FirebaseFirestore.instance;
     final FirebaseStorage _storage = FirebaseStorage.instance;
     // Implement getReports(), createReport(), watchReports(), etc.
   }
   ```
2. In `lib/presentation/controllers/providers.dart`, swap `reportRepositoryProvider` with `FirebaseReportRepository`:
   ```dart
   final reportRepositoryProvider = Provider<ReportRepository>((ref) {
     return FirebaseReportRepository();
   });
   ```
3. All screens, controllers, widgets, filters, and timelines will immediately work with Firebase without changing a single UI file.

---

## 📄 License

Developed for Civic Technology and Municipal Infrastructure Governance.
