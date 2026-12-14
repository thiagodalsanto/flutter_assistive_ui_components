import 'package:flutter_assistive_ui_components/src/providers/providers.dart';

/// Property name used for the size multiplier key of each component.
const String presetSizeMultiplierProperty = 'presetSizeMultiplier';

/// Component prefixes that grow with the size multiplier of a preset.
const List<String> presetScalableComponentPrefixes = [
  'button',
  'actionmenu',
  'bigbutton',
  'textbutton',
  'iconbutton',
  'linearprogress',
  'alertdialog',
  'tabbar',
  'bottombar',
  'checkbox',
  'radio',
  'slider',
  'switch',
  'textfield',
  'dropdown',
  'timepicker',
  'overviewcard',
  'taskcard',
  'sidemenu',
  // Escala de texto de página (títulos, subtítulos, listas etc.) usada
  // pelo app através de um MediaQuery com TextScaler por preset.
  'pagetext',
];

/// Writes [multiplier] for every prefix in [presetScalableComponentPrefixes].
void applyPresetSizeMultiplier(
  UserComponentProvider provider,
  double multiplier,
) {
  for (final prefix in presetScalableComponentPrefixes) {
    provider.setConfig('${prefix}_$presetSizeMultiplierProperty', multiplier);
  }
}

/// Returns the size multiplier of [prefix], or `1.0` when it is not set.
double getPresetSizeMultiplier(UserComponentProvider provider, String prefix) {
  return provider
          .getConfig<num>('${prefix}_$presetSizeMultiplierProperty')
          ?.toDouble() ??
      1.0;
}

/// Multiplicador por propriedade (usado pelo modo Personalizado, onde o
/// Fine — valor base do widget — é somado do crescimento escolhido).
/// Returns the multiplier of one property in the custom mode, or `1.0`.
///
/// The custom mode stores the growth of each property as
/// `<prefix>_multiplier_<property>`.
double getPropSizeMultiplier(
  UserComponentProvider provider,
  String prefix,
  String property,
) {
  return provider
          .getConfig<num>('${prefix}_multiplier_$property')
          ?.toDouble() ??
      1.0;
}

/// Resolves one size property of a widget with the preset multipliers.
///
/// Reads `<prefix>_<property>` from [provider] and falls back to [fallback].
/// Then it applies the global preset multiplier, or the per-property
/// multiplier when the custom mode set one.
double getScaledPresetConfig(
  UserComponentProvider provider,
  String prefix,
  String property,
  double fallback,
) {
  final globalMultiplier = getPresetSizeMultiplier(provider, prefix);
  final propMultiplier = getPropSizeMultiplier(provider, prefix, property);
  // No modo Personalizado (global 1.0), vale o crescimento por prop honrando
  // a base do widget; nos presets, vale o multiplicador global do preset.
  final multiplier = propMultiplier != 1.0 ? propMultiplier : globalMultiplier;
  final value =
      provider.getConfig<num>('${prefix}_$property')?.toDouble() ?? fallback;
  return value * multiplier;
}
