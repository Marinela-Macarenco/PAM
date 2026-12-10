import '../../../domain/entities/doctor.dart';
import '../../../domain/entities/medical_data.dart';

enum DoctorsStatus { initial, loading, success, empty, error }

enum DoctorSort { name, distance, favorites }

class DoctorsState {
  const DoctorsState({
    this.status = DoctorsStatus.initial,
    this.data,
    this.doctors = const [],
    this.query = '',
    this.specialty = 'All',
    this.sort = DoctorSort.distance,
    this.errorMessage,
  });

  final DoctorsStatus status;
  final MedicalData? data;
  final List<Doctor> doctors;
  final String query;
  final String specialty;
  final DoctorSort sort;
  final String? errorMessage;

  bool get hasActiveFilters => query.isNotEmpty || specialty != 'All';

  int get favoriteCount {
    return data?.doctors.where((doctor) => doctor.isFavorite).length ?? 0;
  }

  List<String> get specialties {
    final values =
        data?.doctors.map((doctor) => doctor.specialty).toSet() ?? {};
    return ['All', ...values.toList()..sort()];
  }

  DoctorsState copyWith({
    DoctorsStatus? status,
    MedicalData? data,
    List<Doctor>? doctors,
    String? query,
    String? specialty,
    DoctorSort? sort,
    String? errorMessage,
  }) {
    return DoctorsState(
      status: status ?? this.status,
      data: data ?? this.data,
      doctors: doctors ?? this.doctors,
      query: query ?? this.query,
      specialty: specialty ?? this.specialty,
      sort: sort ?? this.sort,
      errorMessage: errorMessage,
    );
  }
}
