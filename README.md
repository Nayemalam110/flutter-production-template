# Flutter Production Template (RxDart + Dio + GetIt)

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev)
[![RxDart](https://img.shields.io/badge/State-RxDart%20Streams-7C3AED?style=flat-square)](https://pub.dev/packages/rxdart)
[![Dio](https://img.shields.io/badge/Network-Dio%20Singleton-0EA5E9?style=flat-square)](https://pub.dev/packages/dio)
[![License: MIT](https://img.shields.io/badge/License-MIT-10B981?style=flat-square)](LICENSE)

A battle-tested **Flutter production starter boilerplate** built around the real-world architecture I use across client apps and teach to **40+ Flutter developers** — combining **RxDart (`BehaviorSubject` + `StreamBuilder`)**, **`DioSingleton`**, **`GetIt` dependency injection**, **`GetStorage`**, **`ScreenUtil`**, and **feature-first `rx_*` vertical slices**.

---

## Architecture Overview

```mermaid
flowchart LR
    UI["Presentation Layer\n(Screens + StreamBuilder + Common Widgets)"]
    RX["Reactive Layer (rx.dart)\n(RxResponseInt<T> + BehaviorSubject)"]
    API["Endpoint Layer (api.dart)\n(Singleton API Class per Endpoint)"]
    NET["Network Core (lib/networks/)\n(DioSingleton + Logger + ErrorMessageHandler)"]
    STORAGE["Local & DI (lib/helpers/)\n(GetIt diSetup + GetStorage + RouteGenerator)"]

    UI --> RX
    RX --> API
    API --> NET
    UI -. "navigation & helpers" .-> STORAGE
    NET -. "token / storage" .-> STORAGE
```

### Core Design Principles
- **Predictable Vertical Slices (`rx_<verb>_<action>/`):** Every API integration lives in its own self-contained folder with two focused files:
  - `api.dart` — Singleton HTTP call using `DioSingleton` + `Endpoints` + status-code handling.
  - `rx.dart` — Extends `RxResponseInt<T>`, manages the `BehaviorSubject` stream, and funnels errors through `ErrorMessageHandler`.
- **Single Networking Entrypoint:** `DioSingleton` centralizes base URL configuration (`--dart-define=API_BASE_URL`), request/response logging (`Logger`), Bearer token updates (`DioSingleton.instance.update(token)`), and global error interception.
- **Zero Boilerplate Friction for Teams:** New or mid-level developers can add a full feature in minutes by copying `lib/features/example/` and registering the stream in `lib/networks/api_access.dart`.
- **Reusable UI & Utilities Out of the Box:** Pre-built `CustomAppBar`, `CustomButton`, `CustomTextFormField`, `AppNetworkImage`, `WaitingWidget`, `NoDataWidget`, `NotFoundWidget`, centralized routing (`RouteGenerator` + `NavigationService`), and responsive scaling (`flutter_screenutil`).

---

## Project Structure

```text
lib/
├── main.dart                                # App bootstrap: GetStorage, diSetup(), DioSingleton, ScreenUtilInit
├── loading_screen.dart                      # Auth & initial routing gate
├── navigation_screen.dart                   # Bottom navigation shell
├── welcome_screen.dart                      # Onboarding / welcome entry
├── common_widgets/                          # Shared reusable UI (AppBar, Buttons, Inputs, Empty/Loading states)
├── constants/                               # App constants, custom theme, typography styles, form validators
├── gen/                                     # FlutterGen generated Assets, AppColors & Fonts
├── helpers/                                 # GetIt DI, RouteGenerator, NavigationService, ErrorMessageHandler, Toasts, Notifications, Location
├── networks/
│   ├── api_access.dart                      # Central registry of Rx instances
│   ├── endpoints.dart                       # API base URL (--dart-define) & endpoint builders
│   ├── rx_base.dart                         # Abstract RxResponseInt<T> base class with BehaviorSubject lifecycle
│   ├── dio/                                 # DioSingleton & structured HTTP Logger
│   └── exception_handler/                   # Typed DataSource, Failure & ResponseCode mappings
└── features/
    ├── auth/                                # Login & Signup (rx_post_login, rx_post_signup)
    ├── product/                             # Product grid, infinite pagination & product details
    ├── user_profile/                        # Authenticated user profile (rx_get_profile)
    ├── home/                                # Home dashboard
    └── example/                             # Copy-paste reference vertical slice (GET + POST)
```

---

## Adding a New Feature (3-Step Team Workflow)

1. **Add the endpoint** in `lib/networks/endpoints.dart`.
2. **Create a feature slice** under `lib/features/<feature>/data/rx_<method>_<name>/`:
   - `api.dart` for the `Dio` request
   - `rx.dart` extending `RxResponseInt<T>`
3. **Register & consume:**
   - Expose the `Rx` instance in `lib/networks/api_access.dart`
   - Listen to its `ValueStream` with `StreamBuilder` in `presentation/`

---

## Getting Started

```bash
# 1. Install dependencies
flutter pub get

# 2. Run with default demo endpoint
flutter run

# 3. Or point to your own backend using --dart-define
flutter run --dart-define=API_BASE_URL=https://api.example.com/v1
```

### Static Analysis & Tests

```bash
flutter analyze --fatal-infos
flutter test --reporter expanded
```

---

## Author

**Nayem Alam** — Senior Flutter Developer & Mobile Technical Lead
- Portfolio: [na-dev.netlify.app](https://na-dev.netlify.app)
- GitHub: [@Nayemalam110](https://github.com/Nayemalam110)
- Email: [Nayemalam110@gmail.com](mailto:Nayemalam110@gmail.com)
