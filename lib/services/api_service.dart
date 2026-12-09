import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants.dart';
import '../models/event_registration.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  /// GET 5 kegiatan awal.
  Future<List<EventRegistration>> fetchEvents() async {
    final res = await _client
        .get(Uri.parse('$kApiBase?_limit=5'))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw Exception('GET gagal: ${res.statusCode}');
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    return list
        .map((e) => EventRegistration.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// POST pendaftaran. NIM (Genap) dicantumkan pada JUDUL data.
  Future<void> postRegistration(EventRegistration r, {required String nim}) async {
    final title = '${r.eventName} - $nim';
    final res = await _client
        .post(
          Uri.parse(kApiBase),
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
          body: jsonEncode({
            'studentName': r.studentName,
            'eventName': title,
            'title': title,
            'description': r.description,
            'body': r.description,
            'latitude': r.latitude,
            'longitude': r.longitude,
            'userId': 1,
          }),
        )
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw Exception('POST gagal: ${res.statusCode}');
    }
  }

  /// DELETE berdasarkan ID item.
  Future<void> deleteEvent(int id) async {
    final res = await _client
        .delete(Uri.parse('$kApiBase/$id'))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) {
      throw Exception('DELETE gagal: ${res.statusCode}');
    }
  }
}
