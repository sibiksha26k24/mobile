# VillageZone

A responsive Material 3 Flutter application for rural community hubs, supporting **Android** and **Web**, structured with **Clean Architecture** (feature-first `domain` / `data` / `presentation` layers).

## Architecture Overview

```text
lib/
├── main.dart                     # App entrypoint & composition root bootstrap
├── app.dart                      # Material 3 light/dark ThemeData & root widget
├── core/
│   ├── constants/                # Breakpoints, spacing, radii, app metadata
│   ├── di/                       # AppDependencies composition root (swap datasources here)
│   ├── errors/                   # Sealed Failure types
│   ├── theme/                    # ColorScheme.fromSeed palette, typography, M3 theme
│   ├── utils/                    # Formatters and responsive layout helpers
│   └── widgets/                  # Shared EmptyState, ErrorState, SectionHeader, StatusBadge
└── features/
    ├── home/                     # Community notices & village dashboard
    ├── marketplace/              # Searchable local produce/crafts catalog & inquiry bag
    ├── services/                 # Verified local service directory & emergency helplines
    ├── issues/                   # Civic issue reporting (validated form) & upvoting
    └── shell/                    # Adaptive NavigationBar (Android) / NavigationRail (Web)
```

Each feature is organized into:
- `domain/` — Pure Dart entities, repository contracts, and use cases (no Flutter UI imports).
- `data/` — JSON models, local seed datasources, and repository implementations.
- `presentation/` — `ChangeNotifier` controllers, reusable widgets, and pages.

## Common Commands (run inside `Source-Code/`)

```bash
flutter pub get
flutter analyze
flutter test
flutter run -d chrome         # Run on Web
flutter build web --release   # Production Web build
flutter build apk --release   # Production Android APK
```

## Notes
- Built for Flutter `3.24.3` / Dart `3.5.3` with zero third-party runtime dependencies.
- All datasources are offline-first in-memory implementations ready to swap in `lib/core/di/app_dependencies.dart`.
- See `android/gradle/wrapper/gradle-wrapper.properties` if upgrading Gradle to match a newer local JDK (Java 21+).
