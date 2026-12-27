# Feature Expansion Plan (Dart Code Increase)

To guarantee that GitHub recognizes this as a Dart project, we will add several new functional, premium features. This will significantly increase the amount of Dart code in the repository, permanently tipping the scales in Dart's favor while making the app even better.

## Goal
Introduce new simple but highly useful features to add hundreds of lines of Dart code to the repository.

## Proposed Features

### 1. Search Functionality (`lib/screens/search_screen.dart`)
- **[NEW] `lib/screens/search_screen.dart`**: Add a dedicated search screen or a Custom `SearchDelegate` that allows the user to search their encrypted notes by Title or Description.
- **[MODIFY] `lib/screens/home_screen.dart`**: Add a Search icon to the `SliverAppBar` that triggers the search feature.

### 2. Vault Statistics Widget (`lib/widgets/vault_stats_card.dart`)
- **[NEW] `lib/widgets/vault_stats_card.dart`**: A beautifully designed, horizontal scrollable widget at the top of the Home Screen that displays:
  - Total number of notes
  - Breakdown of notes by Category (e.g., 5 Work, 2 Ideas, 1 Urgent)
- This adds data manipulation logic and new UI components.

### 3. Settings / Profile Screen (`lib/screens/settings_screen.dart`)
- **[NEW] `lib/screens/settings_screen.dart`**: A new screen accessible from the Home Screen.
  - **About:** Information about the app's encryption and security.
  - **Data Management:** A "Delete All Notes" (Nuke) button that clears the entire Hive database with a double-confirmation dialog.

## User Review Required

> [!TIP]
> Adding a **Search feature**, **Statistics Summary**, and a **Settings screen** will easily add a few hundred lines of clean Dart code to the repository, practically guaranteeing GitHub will label it as Dart.
>
> Does this feature list look good to you? If so, I'll start adding the code immediately!