# Contacts

Add a contact and choose a relationship. Long-press a contact to delete it.

`@GenerateAdapters` creates adapters for the immutable `Contact` model and the `Relationship` enum.

Run from this directory with the current stable Flutter SDK.

```sh
flutter pub get
flutter run -d chrome
```

After changing the model, run `dart run build_runner build` and keep the generated adapters, registrar and schema in [lib/hive](lib/hive) under version control.
