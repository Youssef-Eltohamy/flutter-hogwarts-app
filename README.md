<div align="center">

<img src="docs/banner.png" alt="Hogwarts - Harry Potter Flutter app" width="100%">

**A Flutter app that lists Harry Potter characters from a public REST API and spells from a bundled JSON asset.**

[![Status](https://img.shields.io/badge/status-archived%20learning%20project-8b8b8b)](#status)
[![Flutter](https://img.shields.io/badge/Flutter-Dart-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Networking](https://img.shields.io/badge/http-dio-0175C2)](https://pub.dev/packages/dio)
[![State](https://img.shields.io/badge/state-flutter__bloc-8A2BE2)](https://bloclibrary.dev)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

</div>

---

## What it is

A practice app built while learning the Bloc pattern. It fetches characters from the
[Harry Potter API](https://hp-api.onrender.com/) over `dio` and renders them as a scrollable list with a
detail screen; spell data is read from a JSON file shipped in `assets/` rather than the network, so the
app has both a remote and a local data source to model.

## What it demonstrates

- **A three-layer split that survives growth.** `data/` (api, models, repos), `logic/` (bloc, cubit) and
  `ui/` (screens, widgets) are separate directories with a one-way dependency: UI knows about logic,
  logic knows about data, and nothing points back.
- **Repositories as the seam.** Screens never call `dio`. They talk to a repository, which is the only
  place that knows whether a given list came from HTTP or from a bundled asset.
- **Bloc and Cubit side by side.** The heavier list flow uses a `Bloc` with explicit events; the simpler
  state uses a `Cubit`, which is the distinction the pattern is actually for.
- **Named routing.** `app_router.dart` centralises route names and argument passing instead of scattering
  `MaterialPageRoute` calls across widgets.

```
lib/
├── data/
│   ├── api/          network calls
│   ├── models/       data shapes
│   └── repos/        repositories
├── logic/
│   ├── bloc/
│   └── cubit/
├── ui/
│   ├── screens/
│   └── widgets/
├── app_router.dart
└── main.dart
```

## Running it

```bash
flutter pub get
flutter run
```

The project declares Dart `^3.7.2`. It is archived, so its pinned dependency versions may not resolve on
a newer Flutter installation; use a contemporary SDK if `pub get` fails.

## Status

Archived. A learning project, kept for reference and not maintained.

## License

[MIT](LICENSE).
