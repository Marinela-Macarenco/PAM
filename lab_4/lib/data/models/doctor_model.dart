import '../../domain/entities/doctor.dart';

class DoctorModel {
  const DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.distance,
    required this.avatarUrl,
    required this.isFavorite,
  });

  final String id;
  final String name;
  final String specialty;
  final String distance;
  final String avatarUrl;
  final bool isFavorite;

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: _string(json, 'id'),
      name: _string(json, 'name'),
      specialty: _string(json, 'specialty'),
      distance: _string(json, 'distance'),
      avatarUrl: _string(json, 'avatarUrl'),
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  factory DoctorModel.fromEntity(Doctor doctor) {
    return DoctorModel(
      id: doctor.id,
      name: doctor.name,
      specialty: doctor.specialty,
      distance: doctor.distance,
      avatarUrl: doctor.avatarUrl,
      isFavorite: doctor.isFavorite,
    );
  }

  Doctor toEntity() {
    return Doctor(
      id: id,
      name: name,
      specialty: specialty,
      distance: distance,
      avatarUrl: avatarUrl,
      distanceMeters: _distanceInMeters(distance),
      description: '$specialty cu experiență în consultații și îngrijire.',
      isFavorite: isFavorite,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'distance': distance,
      'avatarUrl': avatarUrl,
      'isFavorite': isFavorite,
    };
  }

  static int _distanceInMeters(String value) {
    final match = RegExp(
      r'(\d+(?:\.\d+)?)\s*(KM|M)\s+from',
      caseSensitive: false,
    ).firstMatch(value);
    if (match == null) return 0;
    final amount = double.tryParse(match.group(1)!) ?? 0;
    final unit = match.group(2)!.toUpperCase();
    return unit == 'KM' ? (amount * 1000).round() : amount.round();
  }

  static String _string(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is String) return value;
    throw FormatException('Câmpul "$key" lipsește sau nu este text.');
  }
}
