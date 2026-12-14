# Changelog

## 1.2.2
- Documented the public API with dartdoc: the documented part of the API went
  from 13.8% to 39.5%. The library file, models, presets, provider, helpers and
  every widget class now have documentation comments.
- `AssistiveUITextField` now uses `TextFormField`. Removed the
  `flutter_form_builder` and `form_builder_validators` dependencies, which
  also removes the `material_ui` type conflict on Flutter 3.47 and later.
- Fixed unused variables and formatting. `flutter analyze` and `dart format`
  now report no issues.
- The package passes all pub.dev checks (160/160 with pana 0.23.19).

## 1.2.1
- README restructured to the pub.dev layout: features, requirements,
  installation, getting started, component catalog with runtime prefixes,
  runtime configuration keys, presets, models, API reference and
  troubleshooting. Defaults and feedback texts now match the code.
- Added the `example` app: one runnable gallery with one file per widget group
  (buttons, form controls, navigation, feedback and cards).

## 1.2.0
- Color editor rebuilt for the Custom (Personalizado) mode: every color row
  (component colors and font colors alike) now opens a full RGB editor with
  R / G / B / A sliders in steps of 1, a live preview, a hexadecimal field
  (accepting #RGB, #RRGGBB and #AARRGGBB) and a row of quick color swatches
  — instead of the limited palette-only picker.
- Removed the `flutter_colorpicker` dependency; the editor is self-contained.

## 1.1.0
- Manual config sheet: size sliders now show GROWTH in % over the base (Fine)
  value instead of the raw dimension.
- Custom preset mode: saves a per-property size multiplier
  (`<component>_multiplier_<property>`) so the Fine base + chosen % is applied
  on the widget's real size (40% growth matches the Severe preset scale).
- Reopening the manual config sheet now shows the previously saved growth
  percentage per property.
- Preset presets (Fine/Aphasia/Severe) keep their global size multiplier
  behavior; custom mode zeroes it and takes over via per-property multipliers.

## 1.0.0
- Package first version
- Public Release