# Previews

`preview/01-sign-in.png` ... `preview/05-thank-you.png`, 1179 x 2556 px
(393 x 852 pt at @3x).

How they were made, and what that means: this machine has no Flutter SDK and no
iOS simulator, so these are **not** `flutter_test` goldens. Each PNG is a
pixel-for-pixel reproduction of the widget tree built from the same tokens in
`lib/core/app_theme.dart` (same type sizes, line heights, paddings, radii,
colours and 393 x 852 geometry), rendered in headless Chrome. Text is Inter,
not San Francisco, because SF Pro is not licensed for embedding; on the phone
the app uses the system font.

To get true goldens on her Mac:

```bash
flutter test --update-goldens   # after adding test/golden_test.dart
```

A golden test wraps each screen in `MaterialApp(theme: AppTheme.light)` with
fake blocs, sets `tester.view.physicalSize = const Size(1179, 2556)` and
`devicePixelRatio = 3`, and calls `expectLater(find.byType(...),
matchesGoldenFile('preview/01-sign-in.png'))`. The status bar and home
indicator in these images are the device chrome, not the app.
