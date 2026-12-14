// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

/// Shows the input widgets: checkbox, radio, switch, slider, dropdown,
/// text field and time picker.
class FormExample extends StatefulWidget {
  const FormExample({super.key});

  @override
  State<FormExample> createState() => _FormExampleState();
}

class _FormExampleState extends State<FormExample> {
  bool _accepted = false;
  bool _notifications = false;
  double _volume = 50;
  String _option = 'a';
  String _radio = 'yes';
  TimeOfDay? _time;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AssistiveUICheckbox(
              initialChecked: _accepted,
              onChanged: (value) => setState(() => _accepted = value),
            ),
            const Text('Accept the terms'),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            AssistiveUISwitch(
              value: _notifications,
              enableHaptic: true,
              onChanged: (value) => setState(() => _notifications = value),
            ),
            const SizedBox(width: 16),
            const Text('Notifications'),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            AssistiveUIRadio<String>(
              value: 'yes',
              groupValue: _radio,
              onChanged: (value) => setState(() => _radio = value),
            ),
            const Text('Yes'),
            const SizedBox(width: 16),
            AssistiveUIRadio<String>(
              value: 'no',
              groupValue: _radio,
              onChanged: (value) => setState(() => _radio = value),
            ),
            const Text('No'),
          ],
        ),
        const SizedBox(height: 16),
        AssistiveUISlider(
          value: _volume,
          width: 240,
          max: 100,
          onChanged: (value) => setState(() => _volume = value),
        ),
        const SizedBox(height: 16),
        AssistiveUIDropdown<String>(
          value: _option,
          items: const [
            DropdownMenuItem(value: 'a', child: Text('Option A')),
            DropdownMenuItem(value: 'b', child: Text('Option B')),
          ],
          onChanged: (value) => setState(() => _option = value),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: AssistiveUITextField(
            label: 'Email',
            initialValue: 'user@example.com',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            onSaved: (value) => debugPrint('Email: $value'),
          ),
        ),
        const SizedBox(height: 16),
        AssistiveUITextField(
          label: 'Password',
          isPassword: true,
          showObscure: true,
          textInputAction: TextInputAction.done,
          onSaved: (value) => debugPrint('Password saved'),
          onSubmitted: (value) => debugPrint('Password submitted'),
        ),
        const SizedBox(height: 16),
        AssistiveUITimePicker(
          value: _time,
          label: 'Select a time',
          onChanged: (value) => setState(() => _time = value),
        ),
      ],
    );
  }
}
