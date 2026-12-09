import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/event_registration.dart';
import 'storage_service.dart';

/// Penyimpanan ke Cloud Firestore, koleksi `events` (doc id = id kegiatan).
class FirestoreStorage implements EventStorage {
  // Diakses secara lazy supaya pengujian (tanpa Firebase) tidak error.
  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('events');

  static const _timeout = Duration(seconds: 8);

  @override
  Future<List<EventRegistration>> load() async {
    final snap = await _col.get().timeout(_timeout);
    final list = snap.docs
        .map((d) => EventRegistration.fromJson(d.data()))
        .toList()
      ..sort((a, b) => a.id.compareTo(b.id));
    return list;
  }

  @override
  Future<void> save(List<EventRegistration> events) async {
    final existing = await _col.get().timeout(_timeout);
    final keepIds = events.map((e) => e.id.toString()).toSet();
    final batch = FirebaseFirestore.instance.batch();
    for (final doc in existing.docs) {
      if (!keepIds.contains(doc.id)) batch.delete(doc.reference);
    }
    for (final e in events) {
      batch.set(_col.doc(e.id.toString()), e.toJson());
    }
    await batch.commit().timeout(_timeout);
  }
}
