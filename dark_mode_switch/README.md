# Dark mode switch

Toggle dark mode and reload the page. `@GenerateAdapters` creates an adapter for Flutter's `ThemeMode` enum, and both the theme and the switch read from a `Box<ThemeMode>`.

Run from this directory with the current stable Flutter SDK.

```sh
flutter pub get
flutter run -d chrome
```

After changing the adapters, run `dart run build_runner build` and keep the generated adapters, registrar and schema in [lib/hive](lib/hive) under version control.
