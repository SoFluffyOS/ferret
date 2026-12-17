# ferret_apps

The apps on an Android device that have a launcher icon: their package names, labels and icons (72 px PNGs).

```dart
if (FerretApps.isSupported) {
  for (final app in await FerretApps().launcherApps()) {
    print('${app.label} ${app.packageName}');
  }
}
```

It finds them through a `<queries>` launcher filter in its manifest, so the app needs no `QUERY_ALL_PACKAGES` and never sees packages without an icon. The app itself is left out.

Ferret uses it for the notifications app picker and for Ferret Desktop's launcher on a computer.

Android only. Regenerate the platform code with `dart run pigeon --input pigeon/messages.dart`.
