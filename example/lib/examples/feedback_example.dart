// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

/// Shows the progress indicator, the alert dialog and the card widgets.
class FeedbackExample extends StatelessWidget {
  const FeedbackExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AssistiveUIProgressIndicator(value: 0.65, showLabel: true),
        const SizedBox(height: 16),
        AssistiveUIButton(
          label: 'Show dialog',
          icon: Icons.chat_bubble_outline,
          size: const Size(200, 56),
          onPressed:
              () => showDialog<void>(
                context: context,
                builder:
                    (_) => AssistiveUIAlertDialog(
                      title: 'Delete item?',
                      content: 'This action cannot be undone.',
                      confirmText: 'Delete',
                      cancelText: 'Cancel',
                      onConfirm: () => debugPrint('Confirmed'),
                      onCancel: () => debugPrint('Cancelled'),
                    ),
              ),
        ),
        const SizedBox(height: 16),
        AssistiveUIOverviewCard(
          value: 12,
          title: 'Open tasks',
          subtitle: 'Today',
          color: Colors.blue.shade50,
          surfaceTintColor: Colors.blue.shade900,
          onPressed: () => debugPrint('Overview card pressed'),
        ),
        const SizedBox(height: 16),
        AssistiveUITaskCard(
          actionBarText: 'Open',
          actionBarColor: Colors.blue.shade100,
          actionBarIcon: Icons.arrow_forward,
          actionBarOnPressed: () => debugPrint('Task card action pressed'),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Task title'),
              SizedBox(height: 8),
              Text('Task description'),
            ],
          ),
        ),
      ],
    );
  }
}
