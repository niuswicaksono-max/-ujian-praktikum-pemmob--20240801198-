class EventRegistration {
  const EventRegistration({
    required this.id,
    required this.studentName,
    required this.eventName,
    required this.description,
    required this.isRegistered,
    required this.latitude,
    required this.longitude,
  });

  final int id;
  final String studentName;
  final String eventName;
  final String description;
  final bool isRegistered;
  final double latitude;
  final double longitude;

  /// Mendukung dua bentuk JSON:
  /// 1. Respons API jsonplaceholder (`title` -> eventName, `body` -> description).
  /// 2. Format penyimpanan lokal / POST (`eventName`, `description`, ...).
  factory EventRegistration.fromJson(Map<String, dynamic> json) {
    return EventRegistration(
      id: (json['id'] as num?)?.toInt() ?? 0,
      studentName: (json['studentName'] as String?) ?? '',
      eventName: (json['eventName'] ?? json['title'] ?? '') as String,
      description: (json['description'] ?? json['body'] ?? '') as String,
      isRegistered: (json['isRegistered'] as bool?) ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'studentName': studentName,
        'eventName': eventName,
        'description': description,
        'isRegistered': isRegistered,
        'latitude': latitude,
        'longitude': longitude,
      };

  EventRegistration copyWith({
    String? studentName,
    bool? isRegistered,
    double? latitude,
    double? longitude,
  }) {
    return EventRegistration(
      id: id,
      studentName: studentName ?? this.studentName,
      eventName: eventName,
      description: description,
      isRegistered: isRegistered ?? this.isRegistered,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
