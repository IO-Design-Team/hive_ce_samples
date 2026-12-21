# Back up and restore favorite books

Mark a few books as favorites, then use **Back up favorites** to save a `.hivebackup` file. Change the selection and use **Restore favorites** to recover it.

The file contains a JSON object mapping catalog indices to titles. The app validates the whole file before updating the box.

Run from this directory with the current stable Flutter SDK.

```sh
flutter pub get
flutter run -d chrome
```
