# Fieldnote

A Flutter app for collecting user feedback on the spot and exporting it as a CSV. iOS.

## What it does

The device owner signs in with Google, then sits with a person and records one piece of
feedback at a time: who they are, what went wrong, and any photos or a video. Everything is
stored on the device. The owner can export the whole set as a CSV after Face ID or the
passcode.

## The five screens

1. **Sign in.** The only way in. Google sign-in through Firebase Authentication.
2. **New feedback.** Name, email and contact number for the person giving feedback. Validated
   before moving on.
3. **The issue.** A title and a description of what happened.
4. **Attachments.** Photos or one video from the library, each removable. Saving writes the
   entry and copies the media into the app's own storage.
5. **Saved.** Confirms the save and goes back to screen 2 with an empty draft, ready for the
   next person.

## How it is built

- **State:** `flutter_bloc`. Three blocs, one per concern. `AuthBloc` owns the session,
  `FeedbackBloc` owns the draft and the save, `ExportBloc` owns the biometric gate, the CSV
  and the share sheet. Screens read state with `BlocBuilder` and `BlocConsumer` and never hold
  form data themselves, so the draft survives navigation.
- **Database:** `sqflite`. `AppDatabase` opens and migrates `fieldnote_feedback.db` (version 1,
  one `feedback` table, media links stored as a JSON array in one column). `FeedbackDao` is the
  only class that writes SQL. Nothing above the DAO knows the schema.
- **Injection:** `get_it`. Services are lazy singletons registered in
  `lib/core/injection.dart`; the blocs are built in `main.dart` from those singletons, so the
  widget tree has no construction logic and the blocs can be tested with fakes.
- **Auth:** Firebase Auth plus Google Sign-In. The Google ID token is exchanged for a Firebase
  credential. The iOS client ID is in `Info.plist` as `GIDClientID`, with its reversed form as
  a URL scheme; the web client ID in `AuthService` is what makes the token audience acceptable
  to Firebase.
- **Media:** `image_picker`. Picker results live in a temporary directory, so the files are
  copied into `Application Support/feedback_media` at save time. A later library cleanup cannot
  break an entry.
- **Device:** `device_info_plus` reads the machine identifier and OS version at save time, so
  each row keeps the device it was captured on.
- **Export:** `local_auth` gates the action. `biometricOnly` is false, so the system offers the
  passcode when Face ID is not available. The CSV is written to
  `Documents/feedback_export_<timestamp>/`, next to a copy of every attachment, and the share
  sheet gets the CSV plus those files.

## The CSV

Six columns, in the order the brief asks for:

`Device Owner, User Details, Bug/Issue, User Device, Description, Media Links`

`User Details` is the reporter's name, email and phone. `Device Owner` is the signed-in
Firebase user. `Media Links` holds the file names of the copies sitting beside the CSV, so the
links work after the folder leaves the phone. Separated by semicolons when there is more than
one.

## Design choices

The first build looked like Android with iOS words in it, so I rebuilt the visual layer against
Apple's Human Interface Guidelines and against real iOS screens of the same kind.

- **Cupertino, not Material.** `CupertinoPageScaffold` and `CupertinoNavigationBar`: 44pt bars,
  a 0.5pt hairline, 17pt semibold titles, and a back button that names the screen behind it.
  Icons are `CupertinoIcons`, the SF Symbols shapes, not the Material set.
- **One colour.** `systemBlue` (#007AFF) for everything tappable and nothing else. The green is
  used once, on the app mark on the sign-in screen. Colour tells you what you can press.
- **Type from the HIG scale.** Large title 34/41 bold, body 17/22, subhead 15/20, footnote
  13/18, caption 12/16. San Francisco through the platform default.
- **Lists.** Inset grouped cards, 10pt corners, rows at 44pt minimum, separators 0.5pt inset to
  the text (16pt, or after a leading glyph). Section headers are 13pt uppercase secondary, and
  each card can carry a footer caption.
- **Where the action sits.** The primary button is 50pt tall with 14pt corners at the end of the
  form. On sign-in and on the saved screen it is anchored at the bottom, above the home
  indicator, because that is where a thumb is and what iOS onboarding screens do.
- **No Material leftovers.** No ripple, no snackbars. Pressed states come from
  `CupertinoButton`, and results appear in `CupertinoAlertDialog`.
- **Keyboard.** Email keyboard with no autocapitalise, phone keypad for the contact number,
  next and done keys that move the form along, and autofill hints so iOS offers the owner's
  saved details.
- **Haptics.** A light tap on primary actions, a selection click when media is added or removed,
  a success notification when an entry saves.
- **Motion.** The step bar animates between screens, the sign-in block fades and rises once, the
  tick springs in, and auth changes cross-fade. Nothing runs longer than half a second.

## What was hard

- **Firebase and Google Sign-In on iOS.** The Firebase iOS SDK 13 needs GTMSessionFetcher 4.x,
  while the published `google_sign_in_ios` at this Flutter version pins GoogleSignIn 9.x, which
  needs 3.x. The resolution here is a locally patched copy of the plugin under
  `third_party/google_sign_in_ios` that points at GoogleSignIn 10.x. The cleaner fix is a
  Flutter SDK new enough for `google_sign_in_ios` 6.4.0, which supports GoogleSignIn 10.x
  natively. Then the override and the vendored copy can both go.
- **Media lifetime.** Picker results are temporary. Copying at save time was the only way to
  make an entry survive a library cleanup.
- **Export links that only worked on one phone.** The first export wrote `file://` paths into
  the app sandbox, so a photo opened on the capturing phone and nowhere else. The export now
  writes a folder with the CSV and the media side by side, and the CSV names those files
  relative to itself.
- **Biometrics on the simulator.** Face ID has to be enrolled (Features > Face ID > Enrolled)
  or `local_auth` has nothing to ask for and the export silently looks broken.
- **Making it read as iOS.** The honest version: the first pass had the right vocabulary and the
  wrong result. Green on every control, Material glyphs, a Material app bar, an uppercase step
  label and a hero headline on a form screen all read as Android. Rebuilding the visual layer
  around one tint, Cupertino widgets and the HIG type scale is what changed it.

## What I would improve with more time

- A list of saved entries inside the app, with delete and per-entry share, so the owner can
  review before exporting instead of opening the CSV.
- Delete the copied media when an entry is removed, and clean up orphans if a save fails
  halfway. Today a failed save can leave files behind.
- Upload media to Firebase Storage and put real URLs in `Media Links`. Today they resolve
  inside the export folder, not on the open web.
- A UTF-8 BOM on the CSV so Excel on Windows opens non-ASCII names correctly.
- Tests for the DAO and the CSV builder, and a widget test that walks the whole flow. Today
  there is one widget test on the step header and the primary button.
- Sign in with Apple, which App Review expects when a third-party login is offered.
- A zip of the export folder, so the CSV and its media always travel together instead of
  arriving as loose attachments.
