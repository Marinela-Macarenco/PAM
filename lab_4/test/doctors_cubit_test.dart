import 'package:flutter_test/flutter_test.dart';
import 'package:medicare_lab4/domain/usecases/get_medical_data.dart';
import 'package:medicare_lab4/presentation/cubit/doctors/doctors_cubit.dart';
import 'package:medicare_lab4/presentation/cubit/doctors/doctors_state.dart';

import 'helpers/test_data.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('emite Loading și Success după preluarea datelor', () async {
    final data = loadTestMedicalData();
    final cubit = DoctorsCubit(GetMedicalData(MemoryMedicalRepository(data)));
    final statuses = <DoctorsStatus>[];
    final subscription = cubit.stream.listen(
      (state) => statuses.add(state.status),
    );

    await cubit.load();
    await Future<void>.delayed(Duration.zero);

    expect(statuses, [DoctorsStatus.loading, DoctorsStatus.success]);
    expect(cubit.state.doctors, hasLength(2));
    await subscription.cancel();
    await cubit.close();
  });

  test('caută, filtrează, sortează și gestionează favoritele', () async {
    final data = loadTestMedicalData();
    final cubit = DoctorsCubit(GetMedicalData(MemoryMedicalRepository(data)));
    await cubit.load();

    cubit.search('Sonja');
    expect(cubit.state.doctors.single.id, 'doctor-002');

    cubit.search('inexistent');
    expect(cubit.state.status, DoctorsStatus.empty);

    cubit.clearFilters();
    cubit.filterBySpecialty('Dental Specialist');
    expect(cubit.state.doctors.single.id, 'doctor-002');

    cubit.clearFilters();
    cubit.toggleFavorite('doctor-001');
    cubit.sortBy(DoctorSort.favorites);
    expect(cubit.state.doctors.first.id, 'doctor-001');
    expect(cubit.state.favoriteCount, 1);
    await cubit.close();
  });

  test('emite Error când repository-ul eșuează', () async {
    final data = loadTestMedicalData();
    final cubit = DoctorsCubit(
      GetMedicalData(
        MemoryMedicalRepository(data, error: Exception('server indisponibil')),
      ),
    );

    await cubit.load();

    expect(cubit.state.status, DoctorsStatus.error);
    expect(cubit.state.errorMessage, contains('server indisponibil'));
    await cubit.close();
  });
}
