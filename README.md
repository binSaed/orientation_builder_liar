# orientation_builder_liar

A tiny Flutter demo that shows why **`OrientationBuilder` lies** — and what to use instead.

`OrientationBuilder` doesn't tell you the *device* orientation. It reports orientation based on the **local box constraints** it's given (`maxWidth > maxHeight ? landscape : portrait`). So inside a wide-but-short container — like a modal bottom sheet — it happily reports `landscape` while the phone is clearly held in `portrait`.

The reliable answer is **`MediaQuery.orientationOf(context)`**, which reads the actual screen size.

## Demo

https://github.com/user-attachments/assets/404f8745-0cd5-4abc-97c7-f85bf91837d0

## What you're looking at

The home screen prints the real device orientation via `MediaQuery.orientationOf`. Tap **Open bottom sheet** and the sheet shows the two answers side by side:

| Source | What it reads | Reliable? |
| --- | --- | --- |
| `OrientationBuilder` | the sheet's own box constraints (wide + short) | ❌ can disagree with the device |
| `MediaQuery.orientationOf` | the actual screen size | ✅ |

When the two disagree, the `OrientationBuilder` row turns red — that's the "lie."

## Takeaway

- Use `OrientationBuilder` **only** when you want to react to a *widget's* constraints, and understand it's really "is this box wider than it is tall?"
- Use `MediaQuery.orientationOf(context)` (or `MediaQuery.sizeOf`) when you actually mean the **device/screen** orientation.

## Run it

```bash
flutter pub get
flutter run
```

Requires Flutter (Dart SDK `^3.12.2`). The entire demo lives in [`lib/main.dart`](lib/main.dart).
