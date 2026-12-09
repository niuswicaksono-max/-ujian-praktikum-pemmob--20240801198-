import 'package:flutter/material.dart';

import '../constants.dart';
import '../l10n/app_localizations.dart';
import 'home_shell.dart';

/// Halaman 1: Splash / Onboarding.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: scheme.primaryContainer,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.event_available, size: 96, color: scheme.primary),
                const SizedBox(height: 16),
                Text(l.campusEvents,
                    style: Theme.of(context).textTheme.headlineMedium),
                Text(l.welcomeSubtitle),
                const SizedBox(height: 24),
                Text(kStudentFullName,
                    style: Theme.of(context).textTheme.titleMedium),
                Text('NIM: $kNim',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const HomeShell()),
                  ),
                  icon: const Icon(Icons.login),
                  label: Text(l.enterPortal),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
