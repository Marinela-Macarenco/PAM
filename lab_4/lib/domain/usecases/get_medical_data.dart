import '../entities/medical_data.dart';
import '../repositories/medical_repository.dart';

class GetMedicalData {
  const GetMedicalData(this._repository);

  final MedicalRepository _repository;

  Future<MedicalData> call() => _repository.getMedicalData();
}
