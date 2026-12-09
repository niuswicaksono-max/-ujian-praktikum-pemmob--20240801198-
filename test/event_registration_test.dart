import 'package:flutter_test/flutter_test.dart';
import 'package:uprak_pm/models/event_registration.dart';

void main() {
  group('EventRegistration.fromJson', () {
    test('memetakan respons API (title -> eventName, body -> description)', () {
      final e = EventRegistration.fromJson({
        'userId': 1,
        'id': 3,
        'title': 'Seminar Teknologi',
        'body': 'Diskusi perkembangan teknologi',
      });
      expect(e.id, 3);
      expect(e.eventName, 'Seminar Teknologi');
      expect(e.description, 'Diskusi perkembangan teknologi');
      expect(e.isRegistered, false);
      expect(e.latitude, 0.0);
      expect(e.longitude, 0.0);
    });

    test('toJson lalu fromJson menghasilkan data yang sama', () {
      const original = EventRegistration(
        id: 7,
        studentName: 'Genius Wicaksono',
        eventName: 'Workshop Flutter',
        description: 'Belajar Flutter',
        isRegistered: true,
        latitude: 6.1754,
        longitude: 106.8272,
      );
      final copy = EventRegistration.fromJson(original.toJson());
      expect(copy.id, 7);
      expect(copy.studentName, 'Genius Wicaksono');
      expect(copy.eventName, 'Workshop Flutter');
      expect(copy.isRegistered, true);
      expect(copy.latitude, 6.1754);
      expect(copy.longitude, 106.8272);
    });
  });
}
