// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

/// Default values used by the accessibility presets.
///
/// The presets in `lib/src/presets/presets` read these values and write them
/// into `UserComponentProvider`.
class PresetDefaults {
  /// Press delay for the default profile, in milliseconds.
  static const defaultPressDelay = 0.0;

  /// Press delay for the aphasia profile, in milliseconds.
  static const defaultPressDelayAphasia = 150.0;

  /// Press delay for the severe motor profile, in milliseconds.
  static const defaultPressDelaySevere = 300.0;

  /// Default value of the multi-modal feedback switch.
  static const defaultMultiModalFeedback = false;

  /// Default touch padding, in logical pixels.
  static const defaultTouchPadding = 8.0;

  /// Default internal padding, in logical pixels.
  static const defaultPadding = 8.0;

  /// Default border radius, in logical pixels.
  static const defaultBorderRadius = 12.0;

  /// Default animation duration, in milliseconds.
  static const defaultAnimationDuration = 150.0;

  /// Default color of inactive elements.
  static const defaultInactiveColor = Colors.grey;

  /// Default width of the standard button.
  static const buttonDefaultWidth = 100.0;

  /// Default height of the standard button.
  static const buttonDefaultHeight = 60.0;

  /// Default font size of the standard button.
  static const buttonDefaultFontSize = 20.0;

  /// Default font color of the standard button.
  static const buttonDefaultFontColor = Colors.white;

  /// Default width of the text button.
  static const textButtonDefaultWidth = 200.0;

  /// Default height of the text button.
  static const textButtonDefaultHeight = 56.0;

  /// Default font size of the text button.
  static const textButtonDefaultFontSize = 16.0;

  /// Default font color of the text button.
  static const textButtonDefaultFontColor = Colors.black;

  /// Default width of the big button.
  static const bigButtonDefaultWidth = double.infinity;

  /// Default height of the big button.
  static const bigButtonDefaultHeight = 80.0;

  /// Default font size of the big button.
  static const bigButtonDefaultFontSize = 24.0;

  /// Default font color of the big button.
  static const bigButtonDefaultFontColor = Colors.white;

  /// Default width of the icon button.
  static const iconButtonDefaultWidth = 48.0;

  /// Default height of the icon button.
  static const iconButtonDefaultHeight = 48.0;

  /// Default icon size of the icon button.
  static const iconButtonDefaultIconSize = 28.0;

  /// Default width of the linear progress indicator.
  static const linearProgressDefaultWidth = 180.0;

  /// Default height of the linear progress indicator.
  static const linearProgressDefaultHeight = 40.0;

  /// Default track color of the linear progress indicator.
  static const linearProgressDefaultColor = Colors.white;

  /// Default label visibility of the linear progress indicator.
  static const linearProgressDefaultShowLabel = true;

  /// Default animation flag of the linear progress indicator.
  static const linearProgressDefaultIsAnimated = true;

  /// Default border color of the linear progress indicator.
  static const linearProgressDefaultBorderColor = Colors.black;

  /// Default height of the tab bar.
  static const tabBarDefaultHeight = 64.0;

  /// Default padding of a tab item.
  static const tabBarDefaultPadding = 2.0;

  /// Default height of the time picker trigger.
  static const timePickerDefaultHeight = 48.0;

  /// Default width of the time picker trigger.
  static const timePickerDefaultWidth = 200.0;

  /// Default font size of the time picker trigger.
  static const timePickerDefaultFontSize = 16.0;

  /// Default height of the dropdown.
  static const dropdownDefaultHeight = 48.0;

  /// Default width of the dropdown.
  static const dropdownDefaultWidth = 300.0;

  /// Default width of the text field.
  static const textfieldDefaultWidth = 300.0;

  /// Default height of the text field.
  static const textfieldDefaultHeight = 48.0;

  /// Default width of the switch.
  static const switchDefaultWidth = 72.0;

  /// Default height of the switch.
  static const switchDefaultHeight = 40.0;

  /// Default width of the slider.
  static const sliderDefaultWidth = 300.0;

  /// Default height of the slider track.
  static const sliderDefaultHeight = 8.0;

  /// Default size of the radio button.
  static const radioDefaultSize = 10.0;

  /// Default visual scale of the checkbox.
  static const checkboxDefaultScale = 1.4;

  /// Default horizontal padding of a bottom bar item.
  static const bottomBarDefaultItemPaddingHorizontal = 16.0;

  /// Default vertical padding of a bottom bar item.
  static const bottomBarDefaultItemPaddingVertical = 12.0;

  /// Default outer margin of the bottom bar.
  static const bottomBarDefaultMargin = 4.0;

  /// Default opacity of the selected bottom bar item.
  static const bottomBarDefaultSelectedColorOpacity = 0.0;

  /// Default background color of the bottom bar.
  static const bottomBarBackgroundColor = Color.fromARGB(50, 243, 243, 243);

  /// Default width of the alert dialog.
  static const alertDialogWidth = 280.0;

  /// Default width of a dialog button.
  static const alertDialogButtonWidth = 120.0;

  /// Default height of a dialog button.
  static const alertDialogButtonHeight = 55.0;

  /// Default background color of the alert dialog.
  static const alertDialogBackgroundColor = Colors.white;

  /// Default title color of the alert dialog.
  static const alertDialogTitleColor = Colors.black;

  /// Default content color of the alert dialog.
  static const alertDialogContentColor = Colors.black87;

  /// Default title style of the alert dialog.
  static const alertDialogTitleStyle = FontStyle.normal;

  /// Default content style of the alert dialog.
  static const alertDialogContentStyle = FontStyle.italic;

  /// Default background of the confirm button.
  static const alertDialogConfirmBackgroundColor = Colors.greenAccent;

  /// Default text color of the confirm button.
  static const alertDialogConfirmTextColor = Colors.black;

  /// Default background of the cancel button.
  static const alertDialogCancelBackgroundColor = Colors.redAccent;

  /// Default text color of the cancel button.
  static const alertDialogCancelTextColor = Colors.white;
}
