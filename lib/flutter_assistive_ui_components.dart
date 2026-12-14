/// Assistive UI widgets for Flutter apps used by people with fine motor
/// difficulties.
///
/// The widgets have large touch targets, optional haptic feedback, optional
/// floating feedback and a runtime configuration layer. Wrap the app with
/// [ChangeNotifierProvider] and a [UserComponentProvider] to use them.
library;

// Components (Public UI Widgets)
export 'src/components/alert_dialogs.dart';
export 'src/components/action_menu.dart';
export 'src/components/bottom_bar.dart';
export 'src/components/buttons.dart';
export 'src/components/big_buttons.dart';
export 'src/components/text_buttons.dart';
export 'src/components/checkboxes.dart';
export 'src/components/dropdowns.dart';
export 'src/components/icon_buttons.dart';
export 'src/components/progress_indicators.dart';
export 'src/components/radio_buttons.dart';
export 'src/components/sliders.dart';
export 'src/components/switches.dart';
export 'src/components/tab_bars.dart';
export 'src/components/text_fields.dart';
export 'src/components/time_pickers.dart';
export 'src/components/overview_card.dart';
export 'src/components/task_card.dart';
export 'src/components/side_menu.dart';

// Models (Public Data Structures)
export 'src/models/models.dart';

// Providers (State Management)
export 'src/providers/providers.dart';

// Presets (Accessibility Configurations - Optional)
export 'src/presets/presets.dart';

// Helpers (Utilities - Optional)
export 'src/helpers/helpers.dart';

// Internal (For Package Authors Only - Not Recommended for App Developers)
export 'src/internal/internal.dart';

// Re-export external dependencies
export 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
export 'package:provider/provider.dart' show Provider, ChangeNotifierProvider;
