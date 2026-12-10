import '../entities/medical_data.dart';

abstract interface class MedicalRepository {
  Future<MedicalData> getMedicalData();
}
