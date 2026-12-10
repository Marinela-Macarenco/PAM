import '../../domain/entities/medical_data.dart';
import '../../domain/repositories/medical_repository.dart';
import '../datasources/medical_remote_data_source.dart';
import '../models/medical_data_model.dart';

class MedicalRepositoryImpl implements MedicalRepository {
  const MedicalRepositoryImpl(this._remoteDataSource);

  final MedicalRemoteDataSource _remoteDataSource;

  @override
  Future<MedicalData> getMedicalData() async {
    final responses = await Future.wait([
      _remoteDataSource.getFeed(),
      _remoteDataSource.getAppointmentDetails(),
    ]);

    return MedicalDataModel.fromJson(
      feedJson: responses[0],
      detailsJson: responses[1],
    ).toEntity();
  }
}
