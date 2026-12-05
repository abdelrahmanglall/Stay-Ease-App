# StayEase — Hotel Booking App (Flutter Phase 2)

StayEase is a Flutter hotel booking mobile application prototype built from the approved Phase 1 UI/UX design. It connects travelers with transparent, all-inclusive hotel pricing (room rate + taxes & fees shown upfront from the first search result) and a streamlined 4-step booking flow.

> **Phase 2 Scope:** Complete interactive UI prototype using local Dart mock data (`MockStayEaseRepository`) and `Provider` state management (`AppState`). No backend, REST APIs, or external databases are used.

---

## Features

- **Authentication & Guest Access:** Login (`Log in`), Extended Sign-In (`Sign in`, `Remember me`, `Continue with Google`, `Create account`), and Password Reset (`Forget password?`) with full form validation.
- **Hotel Search & Popular Destinations:** Destination input, interactive Check-in / Check-out date pickers, Guests & rooms stepper modal, and quick-tap `Cairo` and `Hurghada` cards.
- **Dynamic Search Results:** `ListView.builder` results with transparent total pricing (`Taxes included`), `Filters` (free cancellation), and `Sort` (Recommended, Price low–high, Price high–low, Top rated).
- **Hotel Details & Room Selection:** Gallery preview, star ratings, amenities, cancellation policy, and selectable room cards (`Deluxe Double Room`, `Sea View Suite`).
- **Checkout & Booking Confirmation:** Guest details form with validation, full price breakdown (`Room price`, `Taxes & fees`, `Total · all taxes included`), payment method selection (`Pay by card` / `Pay at hotel`), and confirmation voucher (`SE-2026-10482`).
- **Trips, Saved & Settings:** Manage upcoming/cancelled bookings, toggle saved favorite hotels, edit user profile, switch language/currency, toggle notifications, and switch between Light & Dark themes.

---

## Tech Stack

- **Framework:** Flutter 3.47+ / Dart 3.13+
- **State Management:** `provider` (`ChangeNotifier`)
- **Architecture:** Layered (`models/`, `data/`, `repositories/`, `state/`, `theme/`, `routes/`, `widgets/`, `screens/`)
- **Design System:** Material 3 (`ThemeData`, `ColorScheme`, `TextTheme`) with StayEase Ocean Blue (`#0B5FA5`) palette and 4px spacing grid.

---

## Folder Structure

```text
lib/
  main.dart
  data/
    mock_data.dart
  models/
    app_models.dart
  preview/
    preview_shell.dart
  repositories/
    app_repository.dart
  routes/
    app_routes.dart
  screens/
    app_screens.dart
  state/
    app_state.dart
  theme/
    app_colors.dart
    app_theme.dart
  widgets/
    reusable_widgets.dart
```

---

## Setup & Run Instructions

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

To build a release Android APK:

```bash
flutter build apk --release
```

---

## Screenshots (Captured from Running Flutter Web Preview)

| Screen | File |
| :--- | :--- |
| 01. Login | `screenshots/screen_01.png` |
| 02. Sign In Options | `screenshots/screen_02.png` |
| 03. Forgot Password | `screenshots/screen_03.png` |
| 04. Home Search (Explore) | `screenshots/screen_04.png` |
| 05. Search Results | `screenshots/screen_05.png` |
| 06. Hotel Details | `screenshots/screen_06.png` |
| 07. Room Selection | `screenshots/screen_07.png` |
| 08. Booking Checkout | `screenshots/screen_08.png` |
| 09. Booking Confirmation | `screenshots/screen_09.png` |
| 10. Settings | `screenshots/screen_10.png` |

---

## Team Members

| # | Member Name | Student ID |
| :- | :--- | :--- |
| 1 | Yousef Mahmoud Abd Elmoneim | 241008926 |
| 2 | Abdelrahman Hamdy Saied | 241008795 |
| 3 | Ali Fawzy Mahmoude | 241009055 |
| 4 | Ibrahim Abdelmoneim Ibrahim | 241008528 |
| 5 | Esraa Radwan Mahmoud | 231008509 |
| 6 | Ammar Mohamed Adelrazek | 241008941 |
| 7 | Omer Mohamed Abdelaziz | 241008763 |
| 8 | Karim Tarek Mohamed | 241008535 |
| 9 | Nageh Emad Nageh | 241008862 |
| 10 | Manar Mohamed Abdel Razek Hussein | 231008951 |
