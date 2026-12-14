// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

/// Shows every button widget of the package.
class ButtonsExample extends StatelessWidget {
  const ButtonsExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AssistiveUIButton(
          label: 'Save',
          icon: Icons.check,
          enableHaptic: true,
          showFeedback: true,
          feedbackText: 'Saved',
          onPressed: () => debugPrint('Save pressed'),
        ),
        const SizedBox(height: 12),
        AssistiveUIBigButton(
          label: 'Big button',
          icon: Icons.touch_app,
          enableHaptic: true,
          onPressed: () => debugPrint('Big button pressed'),
        ),
        const SizedBox(height: 12),
        AssistiveUITextButton(
          label: 'Text button',
          icon: Icons.info_outline,
          enableHaptic: true,
          showFeedback: true,
          onPressed: () => debugPrint('Text button pressed'),
        ),
        const SizedBox(height: 12),
        AssistiveUIIconButton(
          icon: Icons.add,
          iconColor: Colors.white,
          color: Colors.blue,
          size: const Size(56, 56),
          iconSize: 28,
          onPressed: () => debugPrint('Icon button pressed'),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: AssistiveUIActionMenu(
            label: 'Actions',
            activeLabel: 'Close',
            children: [
              AssistiveUIActionMenuItem(
                label: 'Share',
                icon: Icons.share,
                onPressed: () => debugPrint('Share pressed'),
              ),
              AssistiveUIActionMenuItem(
                label: 'Delete',
                icon: Icons.delete,
                onPressed: () => debugPrint('Delete pressed'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
