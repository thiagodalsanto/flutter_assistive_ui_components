// ignore_for_file: deprecated_member_use

import 'package:flutter_assistive_ui_components/src/providers/providers.dart';
import 'package:flutter_assistive_ui_components/src/helpers/preset_size_multiplier.dart';
import 'package:flutter_assistive_ui_components/src/presets/models.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Applies the accessibility preset [preset] and closes the current route.
///
/// Valid names are `fine_motor`, `aphasia` and `severe_motor`. Any other name
/// throws an [ArgumentError]. Call it from a modal or a sheet, because it pops
/// the navigator when it is done.
void applyPreset(BuildContext context, String preset) {
  final p = Provider.of<UserComponentProvider>(context, listen: false);

  if (!const {"aphasia", "severe_motor", "fine_motor"}.contains(preset)) {
    throw ArgumentError.value(
      preset,
      'preset',
      'Preset de acessibilidade desconhecido',
    );
  }

  p.clearConfigs();
  switch (preset) {
    case "aphasia":
      applyAphasia(p);
      break;
    case "severe_motor":
      applySevereMotor(p);
      break;
    case "fine_motor":
      applyFineMotor(p);
      break;
  }

  p.setConfig('activePreset', preset);
  Navigator.pop(context);
}

/// Starts the custom preset mode and closes the current route.
///
/// The size multiplier goes back to `1.0`, and each widget uses its own
/// constructor values as the base for the per-property multipliers.
void applyCustomPreset(BuildContext context) {
  final p = Provider.of<UserComponentProvider>(context, listen: false);
  applyPresetSizeMultiplier(p, 1.0);
  p.setConfig('activePreset', 'custom');
}
