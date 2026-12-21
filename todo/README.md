# To-do list

Add tasks, change their order and mark one complete. The app replaces the task under its original Hive key and stores the sort preference in a separate box.

Run from this directory with the current stable Flutter SDK.

```sh
flutter pub get
flutter run -d chrome
```

After changing the model, run `dart run build_runner build` and keep the generated adapters, registrar and schema in [lib/hive](lib/hive) under version control.
