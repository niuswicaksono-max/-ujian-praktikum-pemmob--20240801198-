import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../state/app_scope.dart';

/// Halaman 4: ringkasan kegiatan yang diikuti.
class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final controller = AppScope.of(context).events;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final items = controller.registered;
        if (controller.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (items.isEmpty) {
          return Center(child: Text(l.noRegistrations));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: items.length,
          itemBuilder: (context, i) {
            final e = items[i];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.eventName,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text('${l.studentName}: ${e.studentName}'),
                    Text('${l.location}: '
                        '${e.latitude.toStringAsFixed(5)}, '
                        '${e.longitude.toStringAsFixed(5)}'),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          await controller.cancelRegistration(e.id);
                          messenger.showSnackBar(
                              SnackBar(content: Text(l.cancelledSuccess)));
                        },
                        icon: const Icon(Icons.cancel_outlined),
                        label: Text(l.cancelRegistration),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
