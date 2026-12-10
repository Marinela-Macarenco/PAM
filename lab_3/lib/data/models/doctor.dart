class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.distance,
    required this.avatarUrl,
    required this.avatarAsset,
    required this.distanceMeters,
    required this.rating,
    required this.description,
    required this.isFavorite,
  });

  final String id;
  final String name;
  final String specialty;
  final String distance;
  final String avatarUrl;
  final String avatarAsset;
  final int distanceMeters;
  final double rating;
  final String description;
  final bool isFavorite;

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'] as String,
      name: json['name'] as String,
      specialty: json['specialty'] as String,
      distance: json['distance'] as String,
      avatarUrl: json['avatarUrl'] as String? ?? '',
      avatarAsset: json['avatarAsset'] as String? ?? '',
      distanceMeters: (json['distanceMeters'] as num?)?.toInt() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      description: json['description'] as String? ?? '',
      isFavorite: json['isFavorite'] as bool? ?? false,
    );
  }

  Doctor copyWith({bool? isFavorite}) {
    return Doctor(
      id: id,
      name: name,
      specialty: specialty,
      distance: distance,
      avatarUrl: avatarUrl,
      avatarAsset: avatarAsset,
      distanceMeters: distanceMeters,
      rating: rating,
      description: description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
