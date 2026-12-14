// ignore_for_file: deprecated_member_use

import 'dart:core';
import 'dart:ui';

import 'package:flutter/material.dart';

/// Full set of optional configuration values for one component.
///
/// A preset groups the values that a component reads from
/// `UserComponentProvider`. Every field is optional: a `null` value means
/// "do not override this property".
class ComponentPreset {
  /// Component width in logical pixels.
  final double? width;

  /// Component height in logical pixels.
  final double? height;

  /// Font size of the label or text.
  final double? fontSize;

  /// Size of the icon inside the component.
  final double? iconSize;

  /// Visual scale used by checkbox-like components.
  final double? scale;

  /// Extra tappable area around the component.
  final double? touchPadding;

  /// Internal padding of the component.
  final double? padding;

  /// Delay before the component runs its action, in milliseconds.
  final double? pressDelay;

  /// Enables haptic feedback on interaction.
  final bool? enableHaptic;

  /// Enables the floating feedback message.
  final bool? showFeedback;

  /// Main color of the component.
  final Color? color;

  /// Color of the text and icons.
  final Color? fontColor;

  /// Color of the active or selected part.
  final Color? activeColor;

  /// Color of the inactive part.
  final Color? inactiveColor;

  /// Color used while the component is pressed.
  final Color? colorPressed;

  /// Number of days shown by a calendar-based component.
  final int? days;

  /// Size of one day cell in a calendar-based component.
  final double? daySize;

  /// Color of the icon.
  final Color? iconColor;

  /// Corner radius of the component.
  final double? borderRadius;

  /// Time reserved for haptic feedback, as a duration.
  final Duration? hapticDuration;

  /// Shows the value label, for example the progress percentage.
  final bool? showLabel;

  /// Animates value changes.
  final bool? isAnimated;

  /// Shows icons in bars and menus.
  final bool? showIcon;

  /// Animation duration in milliseconds.
  final double? animationDuration;

  /// Color of the filled part of a progress bar.
  final Color? valueColor;

  /// Color of the border.
  final Color? borderColor;

  /// Color of the label.
  final Color? labelColor;

  /// Background color of the component or container.
  final Color? backgroundColor;

  /// Tint color applied over the surface.
  final Color? surfaceTintColor;

  /// Text shown by the floating feedback message.
  final String? feedbackText;

  /// Color of the title text.
  final Color? titleColor;

  /// Color of the body text.
  final Color? contentColor;

  /// Font style of the title text.
  final FontStyle? titleStyle;

  /// Font style of the body text.
  final FontStyle? contentStyle;

  /// Width of the confirm button of a dialog.
  final double? confirmWidth;

  /// Height of the confirm button of a dialog.
  final double? confirmHeight;

  /// Corner radius of the confirm button of a dialog.
  final double? confirmBorderRadius;

  /// Background color of the confirm button of a dialog.
  final Color? confirmBackgroundColor;

  /// Text color of the confirm button of a dialog.
  final Color? confirmTextColor;

  /// Width of the cancel button of a dialog.
  final double? cancelWidth;

  /// Height of the cancel button of a dialog.
  final double? cancelHeight;

  /// Corner radius of the cancel button of a dialog.
  final double? cancelBorderRadius;

  /// Background color of the cancel button of a dialog.
  final Color? cancelBackgroundColor;

  /// Text color of the cancel button of a dialog.
  final Color? cancelTextColor;

  /// Horizontal padding of a bottom bar item.
  final double? itemPaddingHorizontal;

  /// Vertical padding of a bottom bar item.
  final double? itemPaddingVertical;

  /// Outer margin of the component.
  final double? margin;

  /// Opacity of the selected item background.
  final double? selectedColorOpacity;

  /// Generic size value.
  final double? size;

  /// Background color of a dropdown list.
  final Color? listColor;

  /// Creates a preset. All values are optional.
  const ComponentPreset({
    this.width,
    this.height,
    this.fontSize,
    this.iconSize,
    this.scale,
    this.touchPadding,
    this.padding,
    this.pressDelay,
    this.enableHaptic,
    this.showFeedback,
    this.color,
    this.fontColor,
    this.activeColor,
    this.showIcon,
    this.inactiveColor,
    this.colorPressed,
    this.days,
    this.daySize,
    this.iconColor,
    this.borderRadius,
    this.hapticDuration,
    this.showLabel,
    this.isAnimated,
    this.animationDuration,
    this.valueColor,
    this.borderColor,
    this.labelColor,
    this.backgroundColor,
    this.titleColor,
    this.contentColor,
    this.titleStyle,
    this.contentStyle,
    this.confirmWidth,
    this.confirmHeight,
    this.confirmBorderRadius,
    this.confirmBackgroundColor,
    this.confirmTextColor,
    this.surfaceTintColor,
    this.feedbackText,
    this.cancelWidth,
    this.cancelHeight,
    this.cancelBorderRadius,
    this.cancelBackgroundColor,
    this.cancelTextColor,
    this.itemPaddingHorizontal,
    this.itemPaddingVertical,
    this.margin,
    this.selectedColorOpacity,
    this.size,
    this.listColor,
  });
}
