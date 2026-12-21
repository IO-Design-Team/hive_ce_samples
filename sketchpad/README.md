# Sketchpad

Draw a few strokes, undo one and reload the page. Each completed stroke is an immutable `ColoredPath`. `@GenerateAdapters` creates adapters for `ColoredPath` and `Offset`, while `Hive.initFlutter()` registers the built-in `Color` adapter.

Run from this directory with the current stable Flutter SDK.

```sh
flutter pub get
flutter run -d chrome
```

After changing the model, run `dart run build_runner build` and keep the generated adapters, registrar and schema in [lib/hive](lib/hive) under version control.
