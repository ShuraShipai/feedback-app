# Fieldnote

A Flutter app for collecting user feedback on the spot, on the device, and exporting it as a
CSV. Built for iOS.

## What it does

1. The device owner signs in with Google (Firebase Authentication).
2. They enter the reporter's name, email and contact number.
3. They describe the issue.
4. They attach photos or a video from the library.
5. A confirmation screen saves the entry and returns to step 2 for the next person.

Everything is stored on the device. Exporting the CSV asks for Face ID or the passcode.

## Screens

| | | |
|---|---|---|
| ![Sign in](docs/screenshots/01-sign-in.png) | ![Reporter](docs/screenshots/02-reporter.png) | ![Issue](docs/screenshots/03-issue.png) |
| Sign in with Google | Reporter details | The issue |
| ![Attachments](docs/screenshots/04-attachments.png) | ![Saved](docs/screenshots/05-thank-you.png) | |
| Photos or a video | Saved, back to an empty draft | |

## Run it

```bash
flutter pub get
flutter run
```

Firebase is already configured for project `feedback-app-ba3d1` in `lib/firebase_options.dart`,
`ios/Runner/GoogleService-Info.plist` and `android/app/google-services.json`. To point it at
your own project, run `flutterfire configure` and replace those three files.

Google sign-in needs the iOS client ID in `Info.plist` (`GIDClientID`) plus its reversed form as
a URL scheme. Both are already there.

On the simulator, enrol Face ID first (Features > Face ID > Enrolled), otherwise the export has
nothing to ask for.

## Layout

```
lib/
  core/        app shell, theme, dependency injection, device info
  data/        models, database, DAO, services (auth, biometric, export, media)
  logic/       auth, feedback and export blocs
  ui/screens/  sign in, reporter, issue, attachments, saved
  ui/widgets/  grouped section, text row, primary button, picker row, media row
third_party/
  google_sign_in_ios/   locally patched plugin, see DESIGN_NOTES.md
```

## Export

The share button in the navigation bar runs the biometric gate, then writes
`Documents/feedback_export_<timestamp>/` containing:

```
feedback_export_<timestamp>.csv
1734..._0.jpg
1734..._1.mov
```

The CSV sits next to a copy of every attachment, and `Media Links` holds those file names, so
the folder still works when it is opened on another machine. The folder is visible in Files
because `UIFileSharingEnabled` is on. The share sheet gets the CSV and the media files together.

Columns, in the order the brief asks for:

`Device Owner, User Details, Bug/Issue, User Device, Description, Media Links`

## Known limits

- `Media Links` are file names inside the export folder, not hosted URLs. Nothing is uploaded.
- There is no list of saved entries in the app. Export is the only way to read them back, and
  there is no way to delete one yet.
- A failed save can leave copied media behind, and removing an entry does not remove its files.
- The CSV has no UTF-8 BOM, so Excel on Windows may mangle non-ASCII names.
- `google_sign_in_ios` is vendored and patched to work with Firebase iOS SDK 13. See
  DESIGN_NOTES.md for the reason and the cleaner fix.
- No Sign in with Apple yet, which App Review expects when a third-party login is offered.
- One widget test covers the step header and the primary button. The flow, the DAO and the CSV
  builder have no tests.

Design decisions and the longer list of improvements are in [DESIGN_NOTES.md](DESIGN_NOTES.md).
