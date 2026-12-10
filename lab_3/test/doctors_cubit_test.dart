import 'package:flutter_test/flutter_test.dart';
import 'package:medicare_design/data/models/medical_data.dart';
import 'package:medicare_design/data/repositories/medical_repository.dart';
import 'package:medicare_design/logic/doctors/doctors_cubit.dart';
import 'package:medicare_design/logic/doctors/doctors_state.dart';

class _FailingRepository implements MedicalRepository {
  @override
  Future<MedicalData> loadMedicalData() {
    throw const FormatException('Invalid JSON');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('DoctorsCubit', () {
    late DoctorsCubit cubit;

    setUp(() {
      cubit = DoctorsCubit(
        const AssetMedicalRepository(loadingDelay: Duration.zero),
      );
    });

    tearDown(() => cubit.close());

    test(
      'loads local JSON asynchronously and emits Loading then Success',
      () async {
        final statuses = <DoctorsStatus>[];
        final subscription = cubit.stream.listen(
          (state) => statuses.add(state.status),
        );

        await cubit.load();
        await Future<void>.delayed(Duration.zero);

        expect(statuses, [DoctorsStatus.loading, DoctorsStatus.success]);
        expect(cubit.state.doctors, hasLength(4));
        expect(cubit.state.data, isNotNull);
        await subscription.cancel();
      },
    );

    test('searches, filters and exposes the Empty state', () async {
      await cubit.load();

      cubit.search('Child');
      expect(cubit.state.status, DoctorsStatus.success);
      expect(cubit.state.doctors.single.specialty, 'Child Specialist');

      cubit.filterBySpecialty('Dental Specialist');
      expect(cubit.state.status, DoctorsStatus.empty);

      cubit.clearFilters();
      cubit.filterBySpecialty('Dental Specialist');
      expect(cubit.state.doctors, hasLength(2));

      cubit.search('medic inexistent');
      expect(cubit.state.status, DoctorsStatus.empty);
    });

    test('sorts doctors and toggles favorites', () async {
      await cubit.load();

      cubit.sortBy(DoctorSort.name);
      expect(cubit.state.doctors.first.name, 'Dr. Emmly Lestiryno');

      cubit.sortBy(DoctorSort.distance);
      expect(cubit.state.doctors.first.distanceMeters, 500);

      cubit.toggleFavorite('doctor-001');
      expect(cubit.doctorById('doctor-001')!.isFavorite, isTrue);

      cubit.sortBy(DoctorSort.favorites);
      expect(cubit.state.doctors.first.isFavorite, isTrue);
      expect(cubit.state.favoriteCount, 2);
    });
  });

  test('Cubit emits Loading and Error when repository fails', () async {
    final cubit = DoctorsCubit(_FailingRepository());
    final statuses = <DoctorsStatus>[];
    final subscription = cubit.stream.listen(
      (state) => statuses.add(state.status),
    );

    await cubit.load();
    await Future<void>.delayed(Duration.zero);

    expect(statuses, [DoctorsStatus.loading, DoctorsStatus.error]);
    expect(cubit.state.errorMessage, contains('Invalid JSON'));

    await subscription.cancel();
    await cubit.close();
  });
}
