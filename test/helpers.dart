import 'package:uprak_pm/models/event_registration.dart';
import 'package:uprak_pm/services/api_service.dart';
import 'package:uprak_pm/services/location_service.dart';
import 'package:uprak_pm/services/storage_service.dart';
import 'package:uprak_pm/state/event_controller.dart';

class FakeApi implements ApiService {
  int postCount = 0;
  int deleteCount = 0;

  @override
  Future<List<EventRegistration>> fetchEvents() async => List.generate(
        5,
        (i) => EventRegistration.fromJson({
          'userId': 1,
          'id': i + 1,
          'title': 'Kegiatan ${i + 1}',
          'body': 'Deskripsi kegiatan ${i + 1}',
        }),
      );

  @override
  Future<void> postRegistration(EventRegistration r,
      {required String nim}) async {
    postCount++;
  }

  @override
  Future<void> deleteEvent(int id) async {
    deleteCount++;
  }
}

EventController makeController({FakeApi? api, MemoryStorage? storage}) =>
    EventController(
      api: api ?? FakeApi(),
      storage: storage ?? MemoryStorage(),
      locate: () async => kFallbackCoordinate,
    );
