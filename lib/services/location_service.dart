import 'package:geolocator/geolocator.dart';

import '../constants.dart';

class Coordinate {
  const Coordinate(this.latitude, this.longitude);
  final double latitude;
  final double longitude;
}

typedef LocationProvider = Future<Coordinate> Function();

const Coordinate kFallbackCoordinate = Coordinate(kFallbackLat, kFallbackLng);

/// Mengambil posisi saat ini; jika layanan mati / izin ditolak / error,
/// mengembalikan koordinat fallback kampus.
Future<Coordinate> getCurrentCoordinate() async {
  try {
    if (!await Geolocator.isLocationServiceEnabled()) return kFallbackCoordinate;
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return kFallbackCoordinate;
    }
    final pos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      ),
    );
    return Coordinate(pos.latitude, pos.longitude);
  } catch (_) {
    return kFallbackCoordinate;
  }
}
