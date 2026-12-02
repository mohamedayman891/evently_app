<div align="center">

# Evently App

Evently is a Flutter event management application backed by Firebase Authentication and Cloud Firestore, featuring Light & Dark themes, English & Arabic localization, Google Sign-In, and real-time event discovery, favorites, and management.

</div>

---

## App Screens

### Light Mode

<div align="center">
<table>
  <tr>
    <td align="center"><img src="assets/screenshot/splash_light.png" width="200"><br><sub>Splash Screen</sub></td>
    <td align="center"><img src="assets/screenshot/start_light.png" width="200"><br><sub>Start (Personalize)</sub></td>
    <td align="center"><img src="assets/screenshot/onboarding1_light.png" width="200"><br><sub>Onboarding 1</sub></td>
    <td align="center"><img src="assets/screenshot/onboarding2_light.png"  width="200"><br><sub>Onboarding 2</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/screenshot/onboarding3_light.png" width="200"><br><sub>Onboarding 3</sub></td>
    <td align="center"><img src="assets/screenshot/login_light.png" width="200"><br><sub>Login</sub></td>
    <td align="center"><img src="assets/screenshot/register_light.png" width="200"><br><sub>Register</sub></td>
    <td align="center"><img src="assets/screenshot/home_light.png" width="200"><br><sub>Home</sub></td>
  </tr>
  <tr>
  <td align="center"><img src="assets/screenshot/home_filtered_light.png" width="200"><br><sub>Home (Category Filter)</sub></td>
    <td align="center"><img src="assets/screenshot/favorite_light.png" width="200"><br><sub>Favorites</sub></td>
    <td align="center"><img src="assets/screenshot/profile_light.png" width="200"><br><sub>Profile</sub></td>
    <td align="center"><img src="assets/screenshot/add_event_light.png" width="200"><br><sub>Add Event</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/screenshot/event_details_light.png" width="200"><br><sub>Event Details</sub></td>
    <td align="center"><img src="assets/screenshot/edit_event_light.png" width="200"><br><sub>Edit Event</sub></td>
    <td></td>
  </tr>
</table>
</div>

### Dark Mode

<div align="center">
<table>
  <tr>
    <td align="center"><img src="assets/screenshot/splash_dark.png" width="200"><br><sub>Splash Screen</sub></td>
    <td align="center"><img src="assets/screenshot/start_dark.png" width="200"><br><sub>Start (Personalize)</sub></td>
    <td align="center"><img src="assets/screenshot/onboarding1_dark.png" width="200"><br><sub>Onboarding 1</sub></td>
    <td align="center"><img src="assets/screenshot/onboarding2_dark.png" width="200"><br><sub>Onboarding 2</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/screenshot/onboarding3_dark.png" width="200"><br><sub>Onboarding 3</sub></td>
    <td align="center"><img src="assets/screenshot/login_dark.png" width="200"><br><sub>Login</sub></td>
    <td align="center"><img src="assets/screenshot/register_dark.png" width="200"><br><sub>Register</sub></td>
    <td align="center"><img src="assets/screenshot/home_dark.png" width="200"><br><sub>Home</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/screenshot/home_filtered_dark.png" width="200"><br><sub>Home (Category Filter)</sub></td>
    <td align="center"><img src="assets/screenshot/favorite_dark.png" width="200"><br><sub>Favorites</sub></td>
    <td align="center"><img src="assets/screenshot/profile_dark.png" width="200"><br><sub>Profile</sub></td>
    <td align="center"><img src="assets/screenshot/add_event_dark.png" width="200"><br><sub>Add Event</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/screenshot/event_details_dark.png" width="200"><br><sub>Event Details</sub></td>
    <td align="center"><img src="assets/screenshot/edit_event_dark.png" width="200"><br><sub>Edit Event</sub></td>
    <td></td>
  </tr>
</table>
</div>

---

## Features

- **Splash Screen**
  - Animated Evently logo and Route branding adapting to the active theme.
- **Personalize & Onboarding**
  - Start screen to select preferred Language (English / Arabic) and Theme (Light / Dark) before continuing.
  - 3-page onboarding flow with smooth page indicators and Skip / Next / Get Started navigation.
- **Authentication**
  - Email & password Login and Registration via Firebase Auth, synced with Firestore user documents (`UserDM`).
  - One-tap Google Sign-In integrated with Firebase Auth and `.env` client configuration.
  - Toast feedback for validation, auth errors, and success states.
- **Home & Category Filtering**
  - Real-time Firestore stream of events (`StreamBuilder`) displaying event cards with category artwork, day badge, title, and favorite toggle.
  - Scrollable `CategoriesTabBar` to filter events by category (`All`, `Sport`, `Book Club`, `Birthday`, `Meeting`, `Exhibition`).
- **Favorites**
  - Dedicated Favorites tab querying and displaying the current user's bookmarked events from Firestore.
  - Instant favorite/unfavorite toggling directly from event cards.
- **Add, View & Edit Events**
  - Create new events with category selection, title, description, date picker, and time picker.
  - Event Details screen showing full event metadata, formatted date/time, and actions to edit or delete (with confirmation dialog).
  - Edit Event screen pre-populated with the event's existing category, title, description, date, and time.
- **Profile & Settings**
  - Displays the signed-in user's name and email.
  - Live Dark Mode switch and English / Arabic (`en` / `ar`) language toggle powered by `AppProvider`.
  - Logout button signing out via `FirebaseHelper`.
- **Shared UI & Localization**
  - Reusable widgets (`CustomButton`, `CustomTextField`, `GoogleButton`, `CategoriesTabBar`, `EventWidget`, `ProfileWidget`, `AppBarIcon`, `SelectionItem`).
  - Centralized themes, colors, generated asset paths (`app_images.dart`), and `go_router` navigation (`app_router.dart`).
  - Full English and Arabic `.arb` localization (`flutter_localizations` + `l10n.yaml`).

---

## Packages Used

| Package                                                     | What it does in this app                                                                     |
| ----------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| [firebase_core](https://pub.dev/packages/firebase_core)     | Initializes Firebase for the current platform at app startup.                                |
| [firebase_auth](https://pub.dev/packages/firebase_auth)     | Handles email/password login, registration, Google credential sign-in, and sign-out.         |
| [cloud_firestore](https://pub.dev/packages/cloud_firestore) | Stores and streams events and user profiles (including favorite event IDs) in real time.     |
| [google_sign_in](https://pub.dev/packages/google_sign_in)   | Authenticates users with their Google account for Firebase login/registration.               |
| [provider](https://pub.dev/packages/provider)               | Manages app-wide theme mode (`light`/`dark`) and locale (`en`/`ar`) via `AppProvider`.       |
| [go_router](https://pub.dev/packages/go_router)             | Declarative navigation across Splash, Start, Onboarding, Auth, Main tabs, and Event screens. |
| [flutter_dotenv](https://pub.dev/packages/flutter_dotenv)   | Loads environment variables (such as `CLIENT_SERVER_ID`) from the `.env` asset file.         |
| [intl](https://pub.dev/packages/intl)                       | Formats event dates/times and supports generated localization classes.                       |
| [animate_do](https://pub.dev/packages/animate_do)           | Ready-made entrance animations for UI widgets.                                               |
| [dots_indicator](https://pub.dev/packages/dots_indicator)   | Renders page indicator dots on the onboarding screens.                                       |
| [fluttertoast](https://pub.dev/packages/fluttertoast)       | Displays toast notifications for authentication and event actions.                           |
| [google_fonts](https://pub.dev/packages/google_fonts)       | Provides custom typography for the light and dark app themes.                                |
| [material_ui](https://pub.dev/packages/material_ui)         | Material UI widgets and theming components used across screens.                              |
| [cupertino_ui](https://pub.dev/packages/cupertino_ui)       | Cupertino-style widgets (such as the Dark Mode switch in Profile).                           |
| [cupertino_icons](https://pub.dev/packages/cupertino_icons) | iOS-style icon set.                                                                          |
| [device_preview](https://pub.dev/packages/device_preview)   | Optional device preview wrapper for testing responsive layouts across screen sizes.          |
| [flutter_lints](https://pub.dev/packages/flutter_lints)     | Recommended lint rules for cleaner, safer Dart code.                                         |

---

## Architecture

The project follows a clean, feature-first layout:

```text
lib/
├── core/
│   ├── app_provider/
│   │   └── app_provider.dart
│   ├── l10n/
│   │   ├── app_ar.arb
│   │   ├── app_en.arb
│   │   ├── app_localizations.dart
│   │   ├── app_localizations_ar.dart
│   │   └── app_localizations_en.dart
│   ├── model/
│   │   ├── category_dm.dart
│   │   ├── event_dm.dart
│   │   ├── onboarding_dm.dart
│   │   └── user_dm.dart
│   ├── services/
│   │   ├── firebase_helper.dart
│   │   ├── firebase_options.dart
│   │   └── firestore_helper.dart
│   ├── utils/
│   │   ├── app_colors.dart
│   │   ├── app_images.dart
│   │   ├── app_router.dart
│   │   └── app_theme.dart
│   └── widgets/
│       ├── appbar_icon.dart
│       ├── categories_tab_bar.dart
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       ├── event_widget.dart
│       ├── google_button.dart
│       ├── profile_widget.dart
│       ├── selection_item.dart
│       └── show_toast_msg.dart
├── features/
│   ├── add_event/
│   │   └── add_event_screen.dart
│   ├── edit_event/
│   │   └── edit_event_screen.dart
│   ├── event_details/
│   │   └── event_details_screen.dart
│   ├── login/
│   │   └── login_screen.dart
│   ├── main/
│   │   ├── tabs/
│   │   │   ├── favorite_screen.dart
│   │   │   ├── home_screen.dart
│   │   │   └── profile_screen.dart
│   │   └── main_screen.dart
│   ├── onboarding/
│   │   ├── onboarding_item.dart
│   │   └── onboarding_screen.dart
│   ├── register/
│   │   └── register_screen.dart
│   ├── splash/
│   │   └── splash_screen.dart
│   └── start/
│       └── start_screen.dart
└── main.dart
```

---

## Getting Started

1. Create a `.env` file in the project root based on `.env.example` and add your Google Sign-In server client ID:
   ```env
   CLIENT_SERVER_ID=your_firebase_web_client_id
   ```
2. Install dependencies, generate localizations, and run the app:
   ```bash
   flutter pub get
   flutter gen-l10n
   flutter run
   ```

---

## 👨‍💻 Developer

<div align="center">

**Mohamed Ayman**  
Flutter Developer  
Passionate about building modern, responsive, and scalable Flutter applications.

<p align="center">
  <a href="https://github.com/mohamedayman891">
    <img src="https://img.shields.io/badge/GitHub-mohamedayman891-181717?style=for-the-badge&logo=github"/>
  </a>
  <a href="https://www.linkedin.com/in/mohamed-ayman09">
    <img src="https://img.shields.io/badge/LinkedIn-Mohamed%20Ayman-0A66C2?style=for-the-badge&logo=linkedin"/>
  </a>
</p>

</div>
