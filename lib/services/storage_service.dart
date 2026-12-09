import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';

import '../models/event_registration.dart';

abstract class EventStorage {
  Future<List<EventRegistration>> load();
  Future<void> save(List<EventRegistration> events);
}

/// Penyimpanan persisten ke file lokal `events.json`.
class LocalJsonStorage implements EventStorage {
  // Di web (Chrome) tidak ada akses file, jadi pakai cache memori.
  List<EventRegistration> _webCache = [];

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/events.json');
  }

  @override
  Future<List<EventRegistration>> load() async {
    if (kIsWeb) return [..._webCache];
    final file = await _file();
    if (!await file.exists()) return [];
    final text = await file.readAsString();
    if (text.trim().isEmpty) return [];
    final list = jsonDecode(text) as List<dynamic>;
    return list
        .map((e) => EventRegistration.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(List<EventRegistration> events) async {
    if (kIsWeb) {
      _webCache = [...events];
      return;
    }
    final file = await _file();
    await file.writeAsString(jsonEncode(events.map((e) => e.toJson()).toList()));
  }
}

/// Penyimpanan di memori (untuk pengujian).
class MemoryStorage implements EventStorage {
  MemoryStorage([List<EventRegistration>? initial]) : _data = [...?initial];

  List<EventRegistration> _data;

  @override
  Future<List<EventRegistration>> load() async => [..._data];

  @override
  Future<void> save(List<EventRegistration> events) async {
    _data = [...events];
  }
}
