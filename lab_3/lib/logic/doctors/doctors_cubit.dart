import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/doctor.dart';
import '../../data/models/medical_data.dart';
import '../../data/repositories/medical_repository.dart';
import 'doctors_state.dart';

class DoctorsCubit extends Cubit<DoctorsState> {
  DoctorsCubit(this._repository) : super(const DoctorsState());

  final MedicalRepository _repository;
  MedicalData? _data;
  List<Doctor> _allDoctors = const [];

  Future<void> load() async {
    emit(state.copyWith(status: DoctorsStatus.loading));
    try {
      _data = await _repository.loadMedicalData();
      _allDoctors = List<Doctor>.of(_data!.doctors);
      _emitVisible();
    } catch (error) {
      emit(
        state.copyWith(
          status: DoctorsStatus.error,
          errorMessage: 'Datele nu au putut fi încărcate: $error',
        ),
      );
    }
  }

  void search(String value) {
    emit(state.copyWith(query: value.trimLeft()));
    _emitVisible();
  }

  void filterBySpecialty(String value) {
    emit(state.copyWith(specialty: value));
    _emitVisible();
  }

  void sortBy(DoctorSort value) {
    emit(state.copyWith(sort: value));
    _emitVisible();
  }

  void clearFilters() {
    emit(state.copyWith(query: '', specialty: 'All'));
    _emitVisible();
  }

  void toggleFavorite(String doctorId) {
    _allDoctors = _allDoctors
        .map((doctor) {
          if (doctor.id != doctorId) return doctor;
          return doctor.copyWith(isFavorite: !doctor.isFavorite);
        })
        .toList(growable: false);
    _syncData();
    _emitVisible();
  }

  Doctor? doctorById(String doctorId) {
    for (final doctor in _allDoctors) {
      if (doctor.id == doctorId) return doctor;
    }
    return null;
  }

  void _syncData() {
    final current = _data;
    if (current == null) return;
    _data = MedicalData(
      user: current.user,
      hasUnreadNotifications: current.hasUnreadNotifications,
      searchHint: current.searchHint,
      appointment: current.appointment,
      services: current.services,
      doctors: _allDoctors,
      appointmentDetails: current.appointmentDetails,
    );
  }

  void _emitVisible() {
    final data = _data;
    if (data == null) return;

    final normalizedQuery = state.query.trim().toLowerCase();
    final filtered = _allDoctors.where((doctor) {
      final matchesQuery =
          normalizedQuery.isEmpty ||
          doctor.name.toLowerCase().contains(normalizedQuery) ||
          doctor.specialty.toLowerCase().contains(normalizedQuery);
      final matchesSpecialty =
          state.specialty == 'All' || doctor.specialty == state.specialty;
      return matchesQuery && matchesSpecialty;
    }).toList();

    switch (state.sort) {
      case DoctorSort.name:
        filtered.sort((a, b) => a.name.compareTo(b.name));
      case DoctorSort.distance:
        filtered.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
      case DoctorSort.rating:
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
      case DoctorSort.favorites:
        filtered.sort((a, b) {
          final favoriteOrder = (b.isFavorite ? 1 : 0).compareTo(
            a.isFavorite ? 1 : 0,
          );
          return favoriteOrder != 0
              ? favoriteOrder
              : a.distanceMeters.compareTo(b.distanceMeters);
        });
    }

    emit(
      state.copyWith(
        status: filtered.isEmpty ? DoctorsStatus.empty : DoctorsStatus.success,
        data: _data,
        doctors: filtered,
      ),
    );
  }
}
