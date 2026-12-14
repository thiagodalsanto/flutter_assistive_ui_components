# Flutter Assistive UI Components

A Flutter package with assistive widgets for apps used by people with fine motor
difficulties. Every widget has a large touch target, optional haptic feedback,
optional visual feedback and a runtime configuration layer that can change size
and colors without a restart.

The package also includes accessibility presets for fine motor, aphasia and
severe motor profiles, and a draggable button that opens the configuration UI.

## Features

- Touch-tolerant widgets with configurable size, padding, colors and delays.
- Runtime configuration through `UserComponentProvider`, with no app restart.
- Optional haptic feedback and floating visual feedback on every interactive widget.
- Optional activation delay (`pressDelay`), useful for users with tremor.
- Accessibility presets: `fine_motor`, `aphasia` and `severe_motor`.
- `FloatingAssistiveButton`: a draggable button that opens the preset and
  configuration sheets.
- Widgets keep their own state and also report changes through callbacks.

## Requirements

- Dart SDK `^3.7.0`
- Flutter `>=3.22.0`
- Haptics have an effect only on devices that support them. Other platforms
  ignore the calls.

## Installation

Add the package to your app:

```yaml
dependencies:
  flutter_assistive_ui_components: ^1.2.1
```

For a local copy:

```yaml
dependencies:
  flutter_assistive_ui_components:
    path: ../flutter_assistive_ui_components
```

Then import it:

```dart
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';
```

The package exports `Provider` and `ChangeNotifierProvider` from the
[`provider`](https://pub.dev/packages/provider) package, and
`SalomonBottomBarItem` from
[`salomon_bottom_bar`](https://pub.dev/packages/salomon_bottom_bar). You do not
need to add `provider` as a direct dependency to use this package.

## Getting started

Every widget reads configuration from `UserComponentProvider`. Wrap the app, or
the part of the app that uses the widgets, with `ChangeNotifierProvider`:

```dart
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserComponentProvider(),
      child: const MyApp(),
    ),
  );
}
```

Then use any widget:

```dart
AssistiveUIButton(
  label: 'Save',
  icon: Icons.check,
  enableHaptic: true,
  showFeedback: true,
  feedbackText: 'Saved',
  onPressed: () {},
)
```

## Example app

The [`example`](example) folder contains a complete app that shows every widget.
It has one file per widget group:

| File | Contents |
| --- | --- |
| [`example/lib/main.dart`](example/lib/main.dart) | App shell, provider, preset buttons, side menu and floating button. |
| [`example/lib/examples/buttons_example.dart`](example/lib/examples/buttons_example.dart) | `AssistiveUIButton`, `AssistiveUIBigButton`, `AssistiveUITextButton`, `AssistiveUIIconButton`, `AssistiveUIActionMenu`. |
| [`example/lib/examples/form_example.dart`](example/lib/examples/form_example.dart) | Checkbox, radio, switch, slider, dropdown, text field and time picker. |
| [`example/lib/examples/navigation_example.dart`](example/lib/examples/navigation_example.dart) | Tab bar, bottom bar and side menu. |
| [`example/lib/examples/feedback_example.dart`](example/lib/examples/feedback_example.dart) | Progress indicator, alert dialog, overview card and task card. |

Run it with:

```bash
cd example
flutter pub get
flutter run
```

## Components

Prefix is the key used in the runtime configuration, for example
`button_width`. See [Runtime configuration](#runtime-configuration).

### Buttons

| Widget | Prefix | Description |
| --- | --- | --- |
| `AssistiveUIButton` | `button` | Elevated button with optional icon, haptics, feedback and press delay. |
| `AssistiveUIBigButton` | `bigbutton` | Full-width button with a larger default height (80). |
| `AssistiveUITextButton` | `textbutton` | Text button with the same behavior as `AssistiveUIButton`. |
| `AssistiveUIIconButton` | `iconbutton` | Icon-only button with configurable size, radius and icon size. |
| `AssistiveUIActionMenu` | `actionmenu` | Floating menu: one main button that opens a list of icon actions. |

```dart
AssistiveUIButton(
  label: 'Continue',
  icon: Icons.arrow_forward,
  onPressed: () {},
)

AssistiveUIIconButton(
  icon: Icons.add,
  iconColor: Colors.white,
  color: Colors.blue,
  size: const Size(56, 56),
  iconSize: 28,
  onPressed: () {},
)

AssistiveUIActionMenu(
  label: 'Actions',
  children: [
    AssistiveUIActionMenuItem(
      label: 'Share',
      icon: Icons.share,
      onPressed: () {},
    ),
  ],
)
```

### Selection controls

| Widget | Prefix | Description |
| --- | --- | --- |
| `AssistiveUICheckbox` | `checkbox` | Checkbox with a scalable visual and its own checked state. |
| `AssistiveUIRadio<T>` | `radio` | Generic radio button controlled by `value` and `groupValue`. |
| `AssistiveUISwitch` | `switch` | Switch with a large touch area and press animation. |
| `AssistiveUISlider` | `slider` | Slider with a large gesture area and configurable track. |

```dart
AssistiveUICheckbox(
  initialChecked: false,
  onChanged: (checked) {},
)

AssistiveUIRadio<String>(
  value: 'yes',
  groupValue: selectedValue,
  onChanged: (value) {},
)

AssistiveUISwitch(
  value: enabled,
  onChanged: (value) {},
)

AssistiveUISlider(
  value: 50,
  min: 0,
  max: 100,
  onChanged: (value) {},
)
```

### Inputs

| Widget | Prefix | Description |
| --- | --- | --- |
| `AssistiveUITextField` | `textfield` | Text field built on `FormBuilderTextField`, with optional password rules. |
| `AssistiveUIDropdown<T>` | `dropdown` | Generic dropdown with a large touch area. |
| `AssistiveUITimePicker` | `timepicker` | Button that opens the native `showTimePicker` dialog. |

```dart
AssistiveUITextField(
  label: 'Email',
  textInputAction: TextInputAction.next,
  onSaved: (value) {},
)

AssistiveUIDropdown<String>(
  value: selected,
  items: const [
    DropdownMenuItem(value: 'a', child: Text('Option A')),
    DropdownMenuItem(value: 'b', child: Text('Option B')),
  ],
  onChanged: (value) {},
)

AssistiveUITimePicker(
  value: selectedTime,
  onChanged: (time) {},
)
```

Notes for `AssistiveUITextField`:

- `label`, `onSaved` and `textInputAction` are required.
- Set `isPassword: true` to show the password rule hints. The rules come from
  `PasswordHintString`, and the field uses a fixed height for this layout.
- A normal field sizes by its content. Inside a scroll view, give it a bounded
  height, as the example does with `SizedBox`.

### Navigation

| Widget | Prefix | Description |
| --- | --- | --- |
| `AssistiveUITabBar` | `tabbar` | Tab bar with optional icons, an active underline and its own index. |
| `AssistiveUIBottomBar` | `bottombar` | Bottom bar with animated item selection. |
| `AssistiveUISideMenu` | `sidemenu` | `Drawer` wrapper that scales its content with the preset. |

```dart
AssistiveUITabBar(
  currentIndex: index,
  items: [
    TabItem(label: 'Home', icon: Icons.home),
    TabItem(label: 'Settings', icon: Icons.settings),
  ],
  onChanged: (index) {},
)

AssistiveUIBottomBar(
  currentIndex: index,
  items: [
    SalomonBottomBarItem(
      icon: const Icon(Icons.home),
      title: const Text('Home'),
      selectedColor: Colors.blue,
    ),
  ],
  onChanged: (index) {},
)
```

Use `AssistiveUISideMenu` as the `drawer` or `endDrawer` of a `Scaffold`:

```dart
Scaffold(
  endDrawer: AssistiveUISideMenu(
    child: ListView(
      children: const [
        ListTile(leading: Icon(Icons.home), title: Text('Home')),
      ],
    ),
  ),
  body: ...,
)
```

### Feedback, dialogs and cards

| Widget | Prefix | Description |
| --- | --- | --- |
| `AssistiveUIProgressIndicator` | `linearprogress` | Linear progress bar with animation and an optional percentage label. |
| `AssistiveUIAlertDialog` | `alertdialog` | Dialog with large confirm and cancel buttons. |
| `AssistiveUIOverviewCard` | `overviewcard` | Card with a large value, a title and an optional subtitle. |
| `AssistiveUITaskCard` | `taskcard` | Card with free content and an action bar at the bottom. |

```dart
AssistiveUIProgressIndicator(value: 0.65, showLabel: true)

showDialog<void>(
  context: context,
  builder: (_) => AssistiveUIAlertDialog(
    title: 'Delete item?',
    content: 'This action cannot be undone.',
    confirmText: 'Delete',
    cancelText: 'Cancel',
    onConfirm: () {},
  ),
)

AssistiveUIOverviewCard(
  value: 12,
  title: 'Open tasks',
  subtitle: 'Today',
  onPressed: () {},
)

AssistiveUITaskCard(
  actionBarText: 'Open',
  actionBarColor: Colors.blue.shade100,
  actionBarIcon: Icons.arrow_forward,
  child: const Text('Task content'),
)
```

### Floating assistive button

`FloatingAssistiveButton` opens the accessibility preset sheet. It renders a
`Positioned` widget, so it must be a child of a `Stack`.

```dart
Stack(
  children: [
    const Center(child: Text('Your app content')),
    const FloatingAssistiveButton(
      enabled: true,
      initialPosition: Offset(24, 80),
      child: Icon(Icons.accessibility_new, color: Colors.white),
    ),
  ],
)
```

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `child` | `Widget` | Required | Content shown inside the button. |
| `enabled` | `bool` | Required | Shows or hides the button. |
| `initialPosition` | `Offset` | Required | Initial `left` and `top` position inside the parent `Stack`. |
| `size` | `double` | `72` | Button width and height. |
| `color` | `Color` | `Colors.blue` | Button base color. |
| `navigatorKey` | `GlobalKey<NavigatorState>?` | `null` | Navigator used to open the sheet. |

## Runtime configuration

Each widget reads its values in this order:

1. Global configuration from `UserComponentProvider`.
2. Constructor values of the widget.
3. Values defined in the widget code.

Runtime keys follow this pattern:

```text
<componentPrefix>_<property>
```

For example:

```dart
final provider = Provider.of<UserComponentProvider>(context, listen: false);

provider.setConfig('button_width', 260.0);
provider.setConfig('button_height', 72.0);
provider.setConfig('button_color', Colors.indigo);
provider.setConfig('button_enableHaptic', true);
provider.setConfig('button_showFeedback', true);
provider.setConfig('button_pressDelay', 250.0);
```

Delay keys are stored as milliseconds with a `num` value. Constructor delay
values use `Duration`.

`clearConfigs()` removes every runtime value and goes back to the constructor
values:

```dart
provider.clearConfigs();
```

### Configuration keys per component

| Widget | Prefix | Configurable properties |
| --- | --- | --- |
| `AssistiveUIButton` | `button` | `width`, `height`, `fontSize`, `touchPadding`, `padding`, `color`, `fontColor`, `enableHaptic`, `showFeedback`, `feedbackText`, `pressDelay`, `iconEnabled`, `icon` |
| `AssistiveUIBigButton` | `bigbutton` | Same keys as `button`. |
| `AssistiveUITextButton` | `textbutton` | Same keys as `button`. |
| `AssistiveUIIconButton` | `iconbutton` | `width`, `height`, `iconSize`, `touchPadding`, `padding`, `iconColor`, `color`, `borderRadius`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUIActionMenu` | `actionmenu` | `width`, `height`, `itemSize`, `iconSize`, `fontSize`, `spacing`, `padding`, `buttonPadding`, `labelIconSpacing`, `borderRadius`, `color`, `fontColor`, `enableHaptic`, `showFeedback`, `pressDelay`, `hapticDuration`, `elevation` |
| `AssistiveUICheckbox` | `checkbox` | `scale`, `padding`, `touchPadding`, `color`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUIRadio` | `radio` | `size`, `padding`, `touchPadding`, `color`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUISwitch` | `switch` | `width`, `height`, `touchPadding`, `color`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUISlider` | `slider` | `width`, `height`, `padding`, `touchPadding`, `activeColor`, `inactiveColor` |
| `AssistiveUITextField` | `textfield` | `width`, `height`, `touchPadding`, `padding`, `color`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUIDropdown` | `dropdown` | `width`, `height`, `touchPadding`, `padding`, `color`, `listColor`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUITimePicker` | `timepicker` | `width`, `height`, `fontSize`, `touchPadding`, `padding`, `color`, `fontColor`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUIProgressIndicator` | `linearprogress` | `width`, `height`, `borderRadius`, `color`, `valueColor`, `showLabel`, `animated`, `animationDuration`, `borderColor`, `labelColor` |
| `AssistiveUITabBar` | `tabbar` | `height`, `padding`, `backgroundColor`, `activeColor`, `inactiveColor`, `showIcon`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUIBottomBar` | `bottombar` | `backgroundColor`, `inactiveColor`, `opacity`, `itemPaddingVertical`, `itemPaddingHorizontal`, `margin`, `enableHaptic`, `showFeedback`, `pressDelay` |
| `AssistiveUIAlertDialog` | `alertdialog` | `width`, `padding`, `borderRadius`, `backgroundColor`, `titleColor`, `contentColor`, `feedbackText`, `pressDelay`, `enableHaptic`, `showFeedback`, `confirmWidth`, `confirmHeight`, `confirmRadius`, `confirmBg`, `confirmTextColor`, `cancelWidth`, `cancelHeight`, `cancelRadius`, `cancelBg`, `cancelTextColor` |
| `AssistiveUIOverviewCard` | `overviewcard` | `height`, `touchPadding`, `color`, `surfaceTintColor`, `feedbackText`, `pressDelay`, `enableHaptic`, `showFeedback` |
| `AssistiveUITaskCard` | `taskcard` | `padding`, `actionBarHeight`, `backgroundColor`, `actionBarColor` |
| `AssistiveUISideMenu` | `sidemenu` | `width`, `backgroundColor` |

## Accessibility presets

A preset writes a full set of values into the provider. Presets are exported
from the package root.

```dart
final provider = Provider.of<UserComponentProvider>(context, listen: false);

applyFineMotor(provider);
applyAphasia(provider);
applySevereMotor(provider);
```

`applyPreset` does the same and also closes the current route, so call it from
a modal or a sheet:

```dart
applyPreset(context, 'fine_motor');
```

Valid names are `fine_motor`, `aphasia` and `severe_motor`. Any other value
throws `ArgumentError`.

### Size multiplier

Presets change a size multiplier, not the constructor values. To scale a
component group yourself:

```dart
applyPresetSizeMultiplier(provider, 1.4);
```

To start the custom mode, where the base value of each widget is kept:

```dart
applyCustomPreset(context);
```

The multiplier key is `<prefix>_presetSizeMultiplier`. The custom mode uses
`<prefix>_multiplier_<property>` for each property. The prefixes that scale are
listed in `presetScalableComponentPrefixes`.

`getScaledPresetConfig` resolves one property with both multipliers applied.

## Supporting models

### `TabItem`

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `String` | Required | Tab label. |
| `icon` | `IconData` | Required | Tab icon. |
| `activeColor` | `Color?` | `null` | Selected color for this item. |
| `inactiveColor` | `Color?` | `null` | Unselected color for this item. |

### `PasswordHintString`

Text shown by the password rule hints, plus the error message:
`hasMinLengthEight`, `hasOneLowercase`, `hasOneUppercase`, `hasOneNumber`,
`hasOneSymbol` and `errorPasswordRequirementsNotMeet`.

### `ComponentPreset`

Data class with optional values for a preset: size, padding, delays, colors,
dialog button properties, spacing and so on. It is used to describe preset
values in one object.

## API reference

Full API documentation: <https://pub.dev/documentation/flutter_assistive_ui_components/latest/>.

## Troubleshooting

- **`ProviderNotFoundException`**: wrap the app, or the screen, with
  `ChangeNotifierProvider(create: (_) => UserComponentProvider())`.
- **`FloatingAssistiveButton` does not show**: it must be a child of a `Stack`.
- **Feedback text is not updated**: the widget reads feedback text from the
  provider only for the components listed in the configuration table.
- **Delay has no effect**: provider delay keys use milliseconds, not `Duration`.

## Contributing

1. Open an issue before a large change.
2. Keep the code style of the project (`flutter analyze` must pass).
3. Update `CHANGELOG.md` and, when needed, the `example` app.

## License

MIT. See [LICENSE](LICENSE).
