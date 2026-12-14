// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// One item of an [AssistiveUITabBar].
///
/// Holds the label, the icon and the optional colors of one tab.
class TabItem {
  /// Text shown in the tab.
  final String label;

  /// Icon shown in the tab.
  final IconData icon;

  /// Color used when this tab is selected.
  final Color? activeColor;

  /// Color used when this tab is not selected.
  final Color? inactiveColor;

  /// Creates a tab item.
  TabItem({
    required this.label,
    required this.icon,
    this.activeColor,
    this.inactiveColor,
  });
}
