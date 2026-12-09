import 'package:flutter/material.dart';

import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../state/app_scope.dart';

/// Halaman 5: profil & pengaturan.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scope = AppScope.of(context);

    return ListenableBuilder(
      listenable: Listenable.merge([scope.events, scope.settings]),
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(l.studentIdentity),
                subtitle: Text('${l.nameLabel}: $kStudentFullName\nNIM: $kNim'),
                isThreeLine: true,
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.event_available),
                title: Text(l.joinedEvents),
                trailing: Text(
                  '${scope.events.registeredCount}',
                  key: const Key('joinedCount'),
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(l.language, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'id', label: Text('Indonesia')),
                ButtonSegment(value: 'en', label: Text('English')),
              ],
              selected: {scope.settings.locale.languageCode},
              onSelectionChanged: (s) =>
                  scope.settings.setLocale(Locale(s.first)),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              title: Text(l.darkMode),
              value: scope.settings.isDark,
              onChanged: scope.settings.setDark,
            ),
          ],
        );
      },
    );
  }
}
