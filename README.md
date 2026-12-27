# 🛡️ Vault Notes

A highly secure, cross-platform Flutter utility application for managing personal notes and tasks. Built with a focus on privacy, it utilizes **Hive** and **Flutter Secure Storage** to encrypt all data locally. 

The application features a premium, deeply minimalist UI inspired by top-tier productivity apps, complete with fluid Hero animations, haptic feedback, and a satisfying swipe-to-delete workflow.

## ✨ Key Features

- **🔐 End-to-End Local Encryption:** All notes are encrypted using AES-256 via `hive_flutter` and `flutter_secure_storage`. Your data never leaves your device and cannot be read without the secure key.
- **⚡ Blazing Fast NoSQL:** Powered by Hive for instantaneous Read/Write operations.
- **🎨 Premium UI/UX:** 
  - Deep monochrome palette (Dark & Light mode supported).
  - Fluid **Hero Animations** for seamless screen transitions.
  - Smooth **Swipe-to-Delete** gestures.
  - Beautiful typography powered by Google Fonts (`Inter`).
- **📱 Fully Responsive:** Adapts flawlessly to mobile screens (List View) and tablets/desktops (Grid View) using `SliverLayoutBuilder`.
- **✍️ Document-Style Editor:** A distraction-free, borderless editor designed for a premium writing experience.

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (v3.12.0 or higher)
- Dart SDK
- Android Studio / VS Code

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/flutter-encrypted-local-crud.git
   cd flutter-encrypted-local-crud
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate Hive Adapters (If modifying models)**
   ```bash
   dart run build_runner build -d
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🏗️ Architecture & Libraries

- **State Management & UI:** `ValueListenableBuilder` tied directly to Hive boxes for reactive, boilerplate-free state updates.
- **Storage:** `hive`, `hive_flutter`
- **Security:** `flutter_secure_storage` (Generates and safely stores the 256-bit encryption key securely in the device's Keychain/Keystore).
- **Styling:** `google_fonts`

## 🛡️ Security Note on Android
This application requires a `minSdkVersion` of 18 or higher on Android to utilize the Android Keystore system for `flutter_secure_storage`.

---
*Built with Flutter 💙*