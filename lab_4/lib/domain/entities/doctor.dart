class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.distance,
    required this.avatarUrl,
    required this.distanceMeters,
    required this.description,
    required this.isFavorite,
  });

  final String id;
  final String name;
  final String specialty;
  final String distance;
  final String avatarUrl;
  final int distanceMeters;
  final String description;
  final bool isFavorite;

  Doctor copyWith({bool? isFavorite}) {
    return Doctor(
      id: id,
      name: name,
      specialty: specialty,
      distance: distance,
      avatarUrl: avatarUrl,
      distanceMeters: distanceMeters,
      description: description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
