import 'package:flutter/foundation.dart';

import '../constants.dart';
import '../models/event_registration.dart';
import '../services/api_service.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';

enum SyncStatus { ok, offline }

class EventController extends ChangeNotifier {
  EventController({
    required this.api,
    required this.storage,
    LocationProvider? locate,
  }) : _locate = locate ?? getCurrentCoordinate;

  final ApiService api;
  final EventStorage storage;
  final LocationProvider _locate;

  List<EventRegistration> events = [];
  bool loading = false;
  bool busy = false;
  bool loadFailed = false;
  String? errorMessage;
  String? saveError;

  List<EventRegistration> get registered =>
      events.where((e) => e.isRegistered).toList();

  /// Jumlah kegiatan dengan isRegistered == true.
  int get registeredCount => registered.length;

  EventRegistration? byId(int id) {
    for (final e in events) {
      if (e.id == id) return e;
    }
    return null;
  }

  /// Muat data tersimpan dulu; jika kosong, ambil 5 data dari API lalu simpan.
  Future<void> init() async {
    loading = true;
    loadFailed = false;
    errorMessage = null;
    notifyListeners();
    try {
      try {
        events = await storage.load();
      } catch (e) {
        saveError = 'LOAD ERROR: $e';
        events = []; // storage gagal dibaca -> anggap kosong
      }
      if (events.isEmpty) {
        events = await api.fetchEvents();
        try {
          await storage.save(events);
        } catch (e) {
          saveError = 'SAVE ERROR: $e';
        }
      }
    } catch (e) {
      loadFailed = true;
      errorMessage = e.toString();
    }
    loading = false;
    notifyListeners();
  }

  Future<Coordinate> locate() => _locate();

  /// Daftar: simpan lokasi + nama, simpan lokal, lalu POST ke API.
  Future<SyncStatus> register(
    int id,
    String studentName, {
    Coordinate? coordinate,
  }) async {
    final idx = events.indexWhere((e) => e.id == id);
    if (idx < 0) return SyncStatus.offline;
    busy = true;
    notifyListeners();
    final pos = coordinate ?? await _locate();
    final updated = events[idx].copyWith(
      studentName: studentName.trim(),
      isRegistered: true,
      latitude: pos.latitude,
      longitude: pos.longitude,
    );
    events[idx] = updated;
    await _safeSave();
    var status = SyncStatus.ok;
    try {
      await api.postRegistration(updated, nim: kNim);
    } catch (_) {
      status = SyncStatus.offline;
    }
    busy = false;
    notifyListeners();
    return status;
  }

  Future<void> cancelRegistration(int id) async {
    final idx = events.indexWhere((e) => e.id == id);
    if (idx < 0) return;
    events[idx] = events[idx].copyWith(isRegistered: false);
    await _safeSave();
    notifyListeners();
  }

  /// Hapus item: HTTP DELETE berdasarkan ID, lalu hapus dari data lokal.
  Future<SyncStatus> deleteEvent(int id) async {
    busy = true;
    notifyListeners();
    var status = SyncStatus.ok;
    try {
      await api.deleteEvent(id);
    } catch (_) {
      status = SyncStatus.offline;
    }
    events.removeWhere((e) => e.id == id);
    await _safeSave();
    busy = false;
    notifyListeners();
    return status;
  }

  Future<void> _safeSave() async {
    try {
      await storage.save(events);
    } catch (e) {
      saveError = 'SAVE ERROR: $e';
      notifyListeners();
    }
  }
}