# SignalSync

A frontend-only Flutter Android dashboard for monitoring connected devices and signal health.
Its public-safety visual system pairs deep navy surfaces with clear teal status indicators and restrained amber alerts.
It uses Material 3, responsive phone/tablet layouts, and light/dark/system themes.
The app opens with an animated SignalSync splash, introduces citizen traffic-signal reporting, explains how to submit and track a report, and offers citizen, traffic authority, and maintenance team sign-in previews. The citizen flow includes a dedicated dashboard for reports, tracking, alerts, and profile; traffic authority demo sign-in opens a responsive dashboard with sample report totals, status charts, recent submissions, a searchable report management view with demo image previews, and a local-only verification/rejection flow. Maintenance demo sign-in opens a dedicated task dashboard with assigned, pending, ongoing, and completed repair lists.
Welcome, onboarding, role selection, demo sign-in, and logout are connected as a role-based navigation flow. The optional device-monitoring shell also supports local demo device search/add/details, interactive preference switches, theme selection, and notification navigation.
Login, citizen registration, traffic-signal reporting, and reset-password flows provide client-side validation and demo-only feedback. The citizen My Reports screen displays sample traffic-signal report cards with search and fault-type filters, and Track shows a dated six-stage timeline with sample remarks. Photo selection and simulated camera capture stay local; the map and current-location selector use sample coordinates without accessing GPS or online maps. The app creates no accounts and sends no credentials, email, reports, or photos to a service.
Maintenance task cards open a detail view with report information, authority remarks, and a clearly labeled illustrative photo preview. Its location button shows a demo route message without opening maps or requesting GPS. The repair update screen provides Assigned, In progress, and Resolved statuses, repair notes, a sample after-repair photo preview, and a frontend-only completion confirmation. All three role dashboards include a shared notification center with dummy report updates, read/unread states, and a clear-all confirmation. It does not include authentication services, backend services, database storage, or network integrations.
Each role also has a sample-data profile and settings screen with locally editable profile details, validated password-change UI, help, about, privacy policy, and a logout confirmation that returns to role selection.

## Source structure

```text
lib/
├── app.dart
├── data/
├── models/
├── routes/
├── screens/
├── theme/
└── widgets/
```

| Folder / file | Purpose |
|---|---|
| `app.dart` | Creates the Material app and applies the theme. |
| `screens/` | Full pages and the responsive app shell that coordinates navigation. |
| `widgets/` | Reusable UI pieces shared across screens, such as device rows, metric cards, and charts. |
| `models/` | Typed Dart data structures for devices and analytics metrics. |
| `routes/` | Central route names and navigation destination metadata used by the app shell. |
| `theme/` | Material 3 light/dark palettes, component styles, typography, and shared spacing tokens. |
| `data/` | Local dummy devices, metrics, and chart values used to populate the frontend. Replace this source with a repository/API later if needed; no backend is currently connected. |

Screens consume models and dummy data, then compose reusable widgets. This keeps UI layout, data shape, navigation configuration, and styling in separate places.

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```

## Starting a new project here

If this folder is empty, scaffold the app in place:

```powershell
flutter create . --project-name <your_app> --org com.example --platforms=android,web
```

