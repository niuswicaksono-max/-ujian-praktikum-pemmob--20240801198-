import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'pages/splash_page.dart';
import 'services/api_service.dart';
import 'services/firestore_storage.dart';
import 'state/app_scope.dart';
import 'state/event_controller.dart';
import 'state/settings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const UprakApp());
}

class UprakApp extends StatefulWidget {
  const UprakApp({super.key, this.events, this.settings});

  /// Dapat disuntikkan untuk pengujian.
  final EventController? events;
  final SettingsController? settings;

  @override
  State<UprakApp> createState() => _UprakAppState();
}

class _UprakAppState extends State<UprakApp> {
  late final SettingsController _settings;
  late final EventController _events;

  @override
  void initState() {
    super.initState();
    _settings = widget.settings ?? SettingsController();
    _events = widget.events ??
        EventController(api: ApiService(), storage: FirestoreStorage());
    _events.init();
  }

  ThemeData _theme(Brightness brightness) {
    // NIM Genap -> tema Biru/Indigo.
    final scheme = ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      settings: _settings,
      events: _events,
      child: ListenableBuilder(
        listenable: _settings,
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Campus Events',
          theme: _theme(Brightness.light),
          darkTheme: _theme(Brightness.dark),
          themeMode: _settings.themeMode,
          locale: _settings.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SplashPage(),
        ),
      ),
    );
  }
}
