// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// Runtime configuration store for the assistive widgets.
///
/// The widgets read their values from this provider with keys in the form
/// `<componentPrefix>_<property>`, for example `button_width`. When a key is
/// not set, the widget uses its constructor value.
///
/// Wrap the app with `ChangeNotifierProvider<UserComponentProvider>` before
/// you use any widget of this package.
class UserComponentProvider extends ChangeNotifier {
  final Map<String, dynamic> _configs = {};
  final Map<String, double> _fineMotorBaselines = {};

  /// Name of the component that is being configured right now, if any.
  String? activeConfigComponent;

  /// Prefix of the component allowed to write configuration values.
  ///
  /// When it is not `null`, only keys with this prefix are accepted.
  String? configWriteComponent;

  /// Reads the value stored for [key], or `null` when the key is not set.
  T? getConfig<T>(String key) {
    if (_configs.containsKey(key)) return _configs[key] as T;
    return null;
  }

  /// Stores [value] for [key] and notifies the widgets.
  ///
  /// Keys with another component prefix are ignored while
  /// [configWriteComponent] is set.
  void setConfig(String key, dynamic value) {
    final writeComponent = configWriteComponent;
    if (writeComponent != null &&
        key != 'activePreset' &&
        key.split('_').first.toLowerCase() != writeComponent) {
      return;
    }
    _configs[key] = value;
    notifyListeners();
  }

  /// Returns the stored fine motor base value for [key], or stores [value].
  ///
  /// The base value is the size of the widget before a preset scales it.
  double getOrStoreFineMotorBaseline(String key, double value) {
    return _fineMotorBaselines.putIfAbsent(key, () => value);
  }

  /// Removes every runtime value and goes back to the widget defaults.
  void clearConfigs() {
    _configs.clear();
    configWriteComponent = null;
    notifyListeners();
  }
}
