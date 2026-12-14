# Example app

A small app that shows every widget of
[`flutter_assistive_ui_components`](../).

## Run it

```bash
flutter pub get
flutter run
```

## What is inside

- `lib/main.dart`: app shell, `UserComponentProvider`, accessibility preset
  buttons, side menu and `FloatingAssistiveButton`.
- `lib/examples/buttons_example.dart`: buttons, icon button and action menu.
- `lib/examples/form_example.dart`: checkbox, radio, switch, slider, dropdown,
  text field and time picker.
- `lib/examples/navigation_example.dart`: tab bar, bottom bar and side menu.
- `lib/examples/feedback_example.dart`: progress indicator, alert dialog,
  overview card and task card.

Each file uses only the public API of the package:

```dart
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
```
