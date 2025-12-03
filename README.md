# hero_app

This repository contains an educational Flutter project used to practice

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Hero App – Educational Flutter Project 🦸‍♂️

This repository contains an educational Flutter project used to practice:

- Flutter installation and environment setup
- Project structure and basic architecture
- Running and debugging Flutter apps on Windows

> ℹ️ This README assumes a Windows environment and a user named `joangellom`.
> If your username is different, simply replace it in the paths shown below.

---

## 📦 Prerequisites

Before running this project, you need to:

- Install **Flutter** (see detailed guide below)
- Have **Git** installed (optional but recommended)
- Use an IDE such as:
  - Android Studio
  - VS Code
  - IntelliJ IDEA

---

## 🐦 Flutter Installation Guide (Windows – user: `joangellom`)

### 1. Download the Flutter SDK

1. Open the official Flutter installation page for Windows:
   👉 <https://docs.flutter.dev/get-started/install/windows>
2. Click the **“Download Flutter SDK”** button.
   This will download a `.zip` file, for example:

```text
flutter_windows_3.29.3-stable.zip
```

---

### 2. Create the Installation Folder

1. Open File Explorer.

2. Go to your user folder, typically:

```text
C:\Users\joangellom\
```

3. Create a new folder named:

```text
Development
```

4. Your final path should look like:

```text
C:\Users\joangellom\Development
```

### 3. Extract the SDK ZIP

- Go to your Downloads folder and right–click the downloaded .zip.

- Select “Extract All...”.

Choose this destination:

```text
C:\Users\joangellom\Development
```

- This will create a flutter folder inside Development:

```text
C:\Users\joangellom\Development\flutter

```

### 4. Add Flutter to the PATH

- Press Windows + Pause/Break or search for
“View advanced system settings” and open it.

- Click on “Advanced system settings”.

- Go to the “Advanced” tab and click “Environment Variables…”.

- In User variables, select Path and click Edit.

- Click New and add this path:

```text
%USERPROFILE%\Development\flutter\bin
```

---

### 5. Verify the Installation

- Open a new terminal:

- PowerShell, CMD, or Windows Terminal.

- Run:

```text
flutter --version
```

- Then:

```text
dart --version
```

🎉 Flutter is correctly installed!

---

## ✨ Features

### 1. Characters List

- Grid of all available characters.
- Data loaded from a **characters API** through:
  - `CharacterResource` (network layer)
  - `CharacterRepository` (domain layer)
- **Pagination + infinite scroll**:
  - Characters are requested in pages using a range of IDs.
  - When the user scrolls near the bottom, the next page is automatically requested.
- Each item uses the shared `Character` domain model.

### 2. Character Detail

For each character, the detail screen shows:

- Portrait image (local asset with fallback when missing).
- Basic info:
  - ID
  - Name
  - Full name (if available)
  - Publisher
  - Alignment (good / bad / neutral)
- Biography:
  - Aliases
  - First appearance
  - Place of birth
- Power stats:
  - Intelligence, strength, speed, durability, power, combat
  - Displayed in a structured layout (e.g. labels + progress/visual representation).
- Favorite toggle:
  - Characters can be added/removed from favorites directly from the detail screen.

### 3. Favorites

The app supports marking characters as favorites and viewing them in a dedicated section.

- **FavoritesRepository**
  - Persists favorite character IDs locally (using `StreamingSharedPreferences`).
  - Exposes a reactive `Stream` so the UI updates in real time.
- **Integration with characters:**
  - The `Character` model includes an `isFavorite` flag.
  - Shared `CharacterCard` shows a filled/outlined heart icon based on this flag.
- **Favorites tab / screen:**
  - Subscribes to favorite IDs.
  - Uses `CharacterRepository.show` to load full character details for each favorite ID.
  - Displays the list of favorite characters using the same `CharacterCard` widget.

### 4. Search (Characters)

- Screen dedicated to searching characters by name.
- Uses `CharacterRepository.search(String name)` to query the API.
- Results are displayed using the same shared `CharacterCard` component.
- Integrates with favorites (you can favorite/unfavorite from search results as well).

### 5. Theming & Settings

The app supports switching between **light** and **dark** themes.

- **ThemeRepository**
  - Responsible for reading and persisting the current `ThemeMode`.
  - Backed by `StreamingSharedPreferences`.
  - API:
    - `Stream<ThemeMode> stream`
    - `Future<ThemeMode> retrieve()`
    - `Future<void> update(ThemeMode theme)`
- **Settings feature**
  - `SettingsBloc` subscribes to `ThemeRepository.stream`.
  - A `Switch` in the Settings screen lets the user toggle between light and dark.
  - The selected theme is persisted and applied across app restarts.
- **DSTheme**
  - `themeData` for light mode.
  - `darkThemeData` for dark mode:
    - Adjusts `scaffoldBackgroundColor`, surfaces, text colors, etc.
    - Provides dark styling for `AppBar`, `Card`, `NavigationBar`, `SnackBar`, etc.
  - Uses a custom `DSColorScheme`, spacing, radius, and typography tokens.

### 6. Navigation

The app uses `go_router` with a **StatefulShellRoute + bottom navigation**:

- Tabs / destinations:
  - **Home / Characters**
  - **Search**
  - **Favorites**
  - **Settings**
- Key named routes:
  - `charactersScreen` – main characters grid.
  - `favoriteCharactersScreen` – favorites list.
  - `characterDetailScreen` – character detail view (`/characters/:id`).

---

## 🎥 Demo

[Download / watch demo](demo/Hero-App-Demo.mp4)
