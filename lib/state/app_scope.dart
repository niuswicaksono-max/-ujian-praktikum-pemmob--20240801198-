import 'package:flutter/widgets.dart';

import 'event_controller.dart';
import 'settings_controller.dart';

class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.settings,
    required this.events,
    required super.child,
  });

  final SettingsController settings;
  final EventController events;

  static AppScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!;

  @override
  bool updateShouldNotify(AppScope old) =>
      settings != old.settings || events != old.events;
}
