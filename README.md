# hogwarts — Harry Potter Flutter App

> This is an archived, no-longer-maintained project kept as a reference. It is a Flutter project with a Dart SDK constraint of `^3.7.2`.

## What this project is
A Flutter app that displays Harry Potter characters from the Harry Potter API and
spells from a bundled JSON asset.

## Tech stack
- **Flutter** + **Dart**
- **`dio`** — HTTP client
- **`flutter_bloc`** — state management (Bloc + Cubit)

## Architecture
The code is organized into data, logic, and UI layers:
```
lib/
├── data/
│   ├── api/      — network calls
│   ├── models/   — data shapes
│   └── repos/    — repositories
├── logic/
│   ├── bloc/
│   └── cubit/
├── ui/
│   ├── screens/
│   └── widgets/
├── app_router.dart
└── main.dart
```

## Value
Reference implementation of data fetching with **Dio** and state-driven UI with
**flutter_bloc**.

## Status
Archived. Practice project.

## Running it
```bash
flutter pub get
flutter run
```

Because this project is archived, its SDK and dependency constraints may not work
unchanged with a newer Flutter installation. The project requires Dart `^3.7.2`;
use a compatible Flutter SDK if dependency resolution fails.

## License
Licensed under the [MIT License](LICENSE).
