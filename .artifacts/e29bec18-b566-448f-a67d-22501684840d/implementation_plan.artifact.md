# Build Secure Personal Notes and Task Manager

This plan outlines the steps to build a complete, responsive Flutter utility application for managing personal notes securely using `hive_flutter` and `flutter_secure_storage`.

## Goal

Create a secure personal notes app with complete CRUD functionality. The app will feature an encrypted local database using `hive`, with encryption keys securely stored via `flutter_secure_storage`. It will also employ a clean architecture with a responsive UI.

## Proposed Changes

### Dependencies (pubspec.yaml)
We will add the following packages:
- `hive` & `hive_flutter`: For local NoSQL database.
- `flutter_secure_storage`: For storing the Hive encryption key securely.
- `intl`: For date/time formatting.
- `hive_generator` & `build_runner`: For generating Hive TypeAdapters (dev dependencies).

---

### Folder Structure & Files

We will establish a clean architecture in the `lib` directory:

#### `lib/models`
- **[NEW] `lib/models/note.dart`**: Define the `Note` data class. We will annotate this for Hive generation. It will contain fields for `id`, `title`, `description`, `category`, and `timestamp`.

#### `lib/services`
- **[NEW] `lib/services/secure_storage_service.dart`**: Handle fetching or generating the secure encryption key using `flutter_secure_storage`.
- **[NEW] `lib/services/hive_service.dart`**: Initialize Hive with the secure encryption key and handle all CRUD operations (Create, Read, Update, Delete) on the `notes` box.

#### `lib/screens`
- **[NEW] `lib/screens/home_screen.dart`**: The main dashboard. It will use a `ValueListenableBuilder` to listen to Hive box changes for real-time list updates. It will implement a responsive layout (e.g., using `GridView` for tablets/desktops and `ListView` for phones).
- **[NEW] `lib/screens/note_editor_screen.dart`**: A responsive form screen to capture and validate user input (title, description, category, timestamp) for both creating and updating notes.

#### `lib/widgets`
- **[NEW] `lib/widgets/note_card.dart`**: A reusable card widget to display an individual note's summary on the `home_screen`.

#### `lib/main.dart`
- **[MODIFY] `lib/main.dart`**: Initialize Flutter bindings, set up Hive with the secure key, register the Hive adapter, open the box, and configure the root `MaterialApp` with a modern theme.

## Open Questions
- We will need to run `flutter pub run build_runner build` to generate the `note.g.dart` file. The plan is to execute this command for you.

## User Review Required

> [!IMPORTANT]
> The encrypted Hive box relies on `flutter_secure_storage`. On Android, this requires a minimum SDK version of 18 (typically, it is configured correctly in new projects, but if you have custom Android configurations, we might need to update `android/app/build.gradle`).

> [!TIP]
> This plan uses standard Flutter Material Design 3 for the UI. If you have specific design guidelines or color schemes, please let me know.

## Verification Plan

### Automated Steps
1. `flutter pub get` to fetch dependencies.
2. `dart run build_runner build -d` to generate the Hive model adapter.
3. Code compilation check.

### Manual Verification
- You will need to run the application on an emulator or physical device.
- Verify adding, editing, and deleting a note reflects immediately in the UI.
- Verify restarting the app retains the notes (testing local persistence).
