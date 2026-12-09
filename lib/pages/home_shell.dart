import 'package:flutter/material.dart';

import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../state/app_scope.dart';
import 'events_page.dart';
import 'profile_page.dart';
import 'summary_page.dart';

/// Kerangka dengan BottomNavigationBar (Halaman 2, 4, 5) + tombol Light/Dark.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scope = AppScope.of(context);
    final titles = [l.campusEvents, l.registrationSummary, l.profileSettings];
    const pages = [EventsPage(), SummaryPage(), ProfilePage()];

    return Scaffold(
      appBar: AppBar(
        // NIM Genap: '[Judul] - [NIM]'
        title: Text('${titles[_index]} - $kNim'),
        actions: [
          ListenableBuilder(
            listenable: scope.settings,
            builder: (context, _) => IconButton(
              tooltip: l.darkMode,
              icon: Icon(
                  scope.settings.isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: scope.settings.toggleTheme,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: ListenableBuilder(
            listenable: scope.events,
            builder: (context, _) => scope.events.busy
                ? const LinearProgressIndicator()
                : const SizedBox(height: 4),
          ),
        ),
      ),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.event), label: l.campusEvents),
          NavigationDestination(
              icon: const Icon(Icons.fact_check), label: l.joinedEvents),
          NavigationDestination(
              icon: const Icon(Icons.person), label: l.profileSettings),
        ],
      ),
    );
  }
}
