// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_assistive_ui_components/flutter_assistive_ui_components.dart';

import 'examples/buttons_example.dart';
import 'examples/feedback_example.dart';
import 'examples/form_example.dart';
import 'examples/navigation_example.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => UserComponentProvider(),
      child: const ExampleApp(),
    ),
  );
}

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assistive UI Components',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const GalleryPage(),
    );
  }
}

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  void _applyPreset(BuildContext context, String preset) {
    final provider = Provider.of<UserComponentProvider>(context, listen: false);

    provider.clearConfigs();
    switch (preset) {
      case 'fine_motor':
        applyFineMotor(provider);
        break;
      case 'aphasia':
        applyAphasia(provider);
        break;
      case 'severe_motor':
        applySevereMotor(provider);
        break;
    }
    provider.setConfig('activePreset', preset);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assistive UI Components'),
      ),
      endDrawer: AssistiveUISideMenu(
        child: ListView(
          children: const [
            ListTile(leading: Icon(Icons.home), title: Text('Home')),
            ListTile(leading: Icon(Icons.settings), title: Text('Settings')),
            ListTile(leading: Icon(Icons.help_outline), title: Text('Help')),
          ],
        ),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _Section(
                title: 'Accessibility presets',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    AssistiveUIButton(
                      label: 'Fine motor',
                      size: const Size(160, 56),
                      onPressed: () => _applyPreset(context, 'fine_motor'),
                    ),
                    AssistiveUIButton(
                      label: 'Aphasia',
                      size: const Size(160, 56),
                      onPressed: () => _applyPreset(context, 'aphasia'),
                    ),
                    AssistiveUIButton(
                      label: 'Severe motor',
                      size: const Size(160, 56),
                      onPressed: () => _applyPreset(context, 'severe_motor'),
                    ),
                  ],
                ),
              ),
              const _Section(title: 'Buttons', child: ButtonsExample()),
              const _Section(title: 'Form controls', child: FormExample()),
              const _Section(title: 'Navigation', child: NavigationExample()),
              const _Section(
                title: 'Feedback and cards',
                child: FeedbackExample(),
              ),
            ],
          ),
          const FloatingAssistiveButton(
            enabled: true,
            initialPosition: Offset(24, 80),
            child: Icon(Icons.accessibility_new, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
