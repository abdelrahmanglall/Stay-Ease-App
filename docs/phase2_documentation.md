# StayEase — Hotel Booking App | Phase 2 Documentation

**Group No:** `[Fill in Group Number]`  
**Submission File:** `Group[No]_Phase2.pdf`

---

## 1.1 Phase 1 Updates

### Application Summary (from Phase 1)
StayEase is a Flutter mobile application that lets travelers find, compare, and book hotels with the full, all-inclusive price (room rate plus taxes and fees) visible from the first search result onward. It eliminates hidden checkout charges, scattered searches, and unclear cancellation terms.

### Original Functionality & Purpose
- **Guest (Traveler) Flow:** Authenticate or browse as a guest, search hotels by destination/dates/guests, filter and sort results with transparent total pricing, inspect hotel details and cancellation policies, choose a room type, complete guest & payment details, receive a booking confirmation reference, and manage bookings, saved hotels, and settings.
- **Design System:** Ocean Blue (`#0B5FA5`), Deep Sea (`#084A82`), Sky Tint (`#E6F0FA`), Amber (`#F5A623`), Green (`#16A34A`), Red (`#DC2626`), Mist (`#F7F9FC`), Ink (`#0F172A`), Slate (`#64748B`), Cloud (`#E2E8F0`), 4px spacing grid, 12px card/button radius, 20px chip radius.

### Changes Made After Phase 1
- No changes were made to the approved 10-screen UI/UX design or guest booking flow.
- Implemented using local Dart mock data (`MockStayEaseRepository`) and `Provider` (`AppState`) in accordance with Phase 2 UI-only rules (no backend or external APIs).
- Added a branded Splash Screen, Light/Dark theme toggle in Settings, and in-app Trips & Saved tab views on the bottom navigation bar to ensure zero dead controls.

---

## 1.2 Project Structure

```text
lib/
  main.dart                   # App entry point, ChangeNotifierProvider<AppState>, MaterialApp
  data/
    mock_data.dart            # Local Dart dummy data (hotels, rooms, bookings, destinations, user)
  models/
    app_models.dart           # Pure Dart model classes (Hotel, RoomType, Booking, UserProfile, enums)
  preview/
    preview_shell.dart        # Web mobile preview launcher & Clean Screenshot Mode
  repositories/
    app_repository.dart       # StayEaseRepository interface & MockStayEaseRepository implementation
  routes/
    app_routes.dart           # Named route constants & smooth fade/slide PageRouteBuilder transitions
  screens/
    app_screens.dart          # All 10 approved screens + SplashScreen
  state/
    app_state.dart            # AppState ChangeNotifier managing auth, search, selection, bookings, theme
  theme/
    app_colors.dart           # Centralized Phase 1 color palette & AppSpacing constants
    app_theme.dart            # Light and Dark ThemeData (ColorScheme & TextTheme)
  widgets/
    reusable_widgets.dart     # Shared UI components (buttons, fields, cards, bottom nav, empty states)
```

---

## 1.3 Screens Mapping

| Design Screen | Flutter Widget | Flutter File | Route | Design Screenshot | Running App Screenshot |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1. Login | `LoginScreen` | `lib/screens/app_screens.dart` | `/login` | `WhatsApp Image 2026-12-04 at 10.31.04 PM (3).jpeg` | `screenshots/screen_01.png` |
| 2. Sign In Options | `SignInOptionsScreen` | `lib/screens/app_screens.dart` | `/sign-in-options` | `WhatsApp Image 2026-12-04 at 10.31.04 PM (1).jpeg` | `screenshots/screen_02.png` |
| 3. Forgot Password | `ForgotPasswordScreen` | `lib/screens/app_screens.dart` | `/forgot-password` | `WhatsApp Image 2026-12-04 at 10.31.04 PM (2).jpeg` | `screenshots/screen_03.png` |
| 4. Home Search | `HomeSearchScreen` | `lib/screens/app_screens.dart` | `/home-search` | `WhatsApp Image 2026-12-04 at 10.31.04 PM.jpeg` | `screenshots/screen_04.png` |
| 5. Search Results | `SearchResultsScreen` | `lib/screens/app_screens.dart` | `/search-results` | `WhatsApp Image 2026-12-04 at 10.31.03 PM (1).jpeg` | `screenshots/screen_05.png` |
| 6. Hotel Details | `HotelDetailsScreen` | `lib/screens/app_screens.dart` | `/hotel-details` | `WhatsApp Image 2026-12-04 at 10.31.03 PM.jpeg` | `screenshots/screen_06.png` |
| 7. Room Selection | `RoomSelectionScreen` | `lib/screens/app_screens.dart` | `/room-selection` | `WhatsApp Image 2026-12-04 at 10.31.01 PM.jpeg` | `screenshots/screen_07.png` |
| 8. Booking Checkout | `BookingCheckoutScreen` | `lib/screens/app_screens.dart` | `/booking-checkout` | `WhatsApp Image 2026-12-04 at 10.30.58 PM (1).jpeg` | `screenshots/screen_08.png` |
| 9. Booking Confirmation | `BookingConfirmationScreen` | `lib/screens/app_screens.dart` | `/booking-confirmation` | `WhatsApp Image 2026-12-04 at 10.30.58 PM.jpeg` | `screenshots/screen_09.png` |
| 10. Settings | `SettingsScreen` | `lib/screens/app_screens.dart` | `/settings` | `WhatsApp Image 2026-12-04 at 10.30.57 PM.jpeg` | `screenshots/screen_10.png` |

---

## 1.4 Team Task Distribution

> **Note:** Fill in each member's assigned screens, widgets, and features before final PDF export so every member is prepared for the individual discussion.

| Team Member | Student ID | Implemented Screens | Widgets | Features |
| :--- | :--- | :--- | :--- | :--- |
| Yousef Mahmoud Abd Elmoneim | 241008926 | `[Assign]` | `[Assign]` | `[Assign]` |
| Abdelrahman Hamdy Saied | 241008795 | `[Assign]` | `[Assign]` | `[Assign]` |
| Ali Fawzy Mahmoude | 241009055 | `[Assign]` | `[Assign]` | `[Assign]` |
| Ibrahim Abdelmoneim Ibrahim | 241008528 | `[Assign]` | `[Assign]` | `[Assign]` |
| Esraa Radwan Mahmoud | 231008509 | `[Assign]` | `[Assign]` | `[Assign]` |
| Ammar Mohamed Adelrazek | 241008941 | `[Assign]` | `[Assign]` | `[Assign]` |
| Omer Mohamed Abdelaziz | 241008763 | `[Assign]` | `[Assign]` | `[Assign]` |
| Karim Tarek Mohamed | 241008535 | `[Assign]` | `[Assign]` | `[Assign]` |
| Nageh Emad Nageh | 241008862 | `[Assign]` | `[Assign]` | `[Assign]` |
