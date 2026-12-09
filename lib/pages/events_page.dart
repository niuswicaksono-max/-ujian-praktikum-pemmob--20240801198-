import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../state/app_scope.dart';
import 'event_detail_page.dart';

/// Halaman 2: daftar kegiatan (NIM Genap -> GridView 2 kolom).
class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scope = AppScope.of(context);
    final controller = scope.events;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        if (controller.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.loadFailed && controller.events.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l.loadFailed),
                if (controller.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(controller.errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12)),
                  ),
                const SizedBox(height: 12),
                FilledButton(onPressed: controller.init, child: Text(l.retry)),
              ],
            ),
          );
        }
        final grid = GridView.builder(
          key: const Key('eventsGrid'),
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemCount: controller.events.length,
          itemBuilder: (context, i) {
            final e = controller.events[i];
            return Card(
              key: Key('eventCard_${e.id}'),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => EventDetailPage(eventId: e.id)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          e.eventName,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Chip(
                              visualDensity: VisualDensity.compact,
                              avatar: Icon(
                                e.isRegistered
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                size: 16,
                              ),
                              label: Text(
                                e.isRegistered
                                    ? l.statusRegistered
                                    : l.statusNotRegistered,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 11),
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: l.delete,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () async {
                              final messenger = ScaffoldMessenger.of(context);
                              await controller.deleteEvent(e.id);
                              messenger.showSnackBar(
                                SnackBar(content: Text(l.deletedSuccess)),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
        return Column(
          children: [
            if (controller.saveError != null)
              Container(
                width: double.infinity,
                color: Colors.red.shade100,
                padding: const EdgeInsets.all(8),
                child: SelectableText(
                  controller.saveError!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            Expanded(child: grid),
          ],
        );
      },
    );
  }
}