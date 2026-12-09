import 'package:flutter/material.dart';

import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../services/location_service.dart';
import '../state/app_scope.dart';
import '../state/event_controller.dart';

/// Halaman 3: detail kegiatan + form pendaftaran + LBS.
class EventDetailPage extends StatefulWidget {
  const EventDetailPage({super.key, required this.eventId});

  final int eventId;

  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  Coordinate? _coord;
  bool _locating = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _getLocation() async {
    final controller = AppScope.of(context).events;
    setState(() => _locating = true);
    final c = await controller.locate();
    if (!mounted) return;
    setState(() {
      _coord = c;
      _locating = false;
    });
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final controller = AppScope.of(context).events;
    final status = await controller.register(
      widget.eventId,
      _nameCtrl.text,
      coordinate: _coord,
    );
    messenger.showSnackBar(SnackBar(
      content: Text(status == SyncStatus.ok
          ? l.registeredSuccess
          : l.registeredOffline),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final controller = AppScope.of(context).events;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final event = controller.byId(widget.eventId);
        return Scaffold(
          appBar: AppBar(title: Text('${l.eventDetail} - $kNim')),
          body: event == null
              ? const SizedBox.shrink()
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(l.eventName,
                        style: Theme.of(context).textTheme.labelLarge),
                    Text(event.eventName,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    Text(l.description,
                        style: Theme.of(context).textTheme.labelLarge),
                    Text(event.description),
                    const SizedBox(height: 24),
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        key: const Key('studentNameField'),
                        controller: _nameCtrl,
                        decoration: InputDecoration(
                          labelText: l.studentName,
                          border: const OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? l.enterStudentName
                            : null,
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      onPressed: _locating ? null : _getLocation,
                      icon: _locating
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.my_location),
                      label: Text(l.getLocation),
                    ),
                    if (_coord != null || event.isRegistered)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          '${l.location}: '
                          '${(_coord?.latitude ?? event.latitude).toStringAsFixed(5)}, '
                          '${(_coord?.longitude ?? event.longitude).toStringAsFixed(5)}',
                        ),
                      ),
                    const SizedBox(height: 16),
                    if (controller.busy)
                      const Center(child: CircularProgressIndicator())
                    else if (event.isRegistered)
                      FilledButton.tonal(
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          await controller.cancelRegistration(event.id);
                          messenger.showSnackBar(
                              SnackBar(content: Text(l.cancelledSuccess)));
                        },
                        child: Text(l.cancelRegistration),
                      )
                    else
                      FilledButton(
                        onPressed: _register,
                        child: Text(l.register),
                      ),
                    const SizedBox(height: 8),
                    TextButton.icon(
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final nav = Navigator.of(context);
                        await controller.deleteEvent(event.id);
                        messenger.showSnackBar(
                            SnackBar(content: Text(l.deletedSuccess)));
                        nav.pop();
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: Text(l.delete),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
