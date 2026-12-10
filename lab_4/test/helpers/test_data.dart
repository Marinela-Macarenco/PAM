import 'dart:convert';
import 'dart:io';

import 'package:medicare_lab4/data/models/medical_data_model.dart';
import 'package:medicare_lab4/domain/entities/medical_data.dart';
import 'package:medicare_lab4/domain/repositories/medical_repository.dart';

Map<String, dynamic> readFixture(String name) {
  final source = File('test/fixtures/$name').readAsStringSync();
  return jsonDecode(source) as Map<String, dynamic>;
}

MedicalData loadTestMedicalData() {
  final feed = readFixture('feed.json');
  final details = readFixture('details.json');
  (feed['user'] as Map<String, dynamic>)['avatarUrl'] = '';
  (feed['appointment'] as Map<String, dynamic>)['doctor']
        as Map<String, dynamic>
    ..['avatarUrl'] = '';
  for (final doctor in feed['nearbyDoctors'] as List<dynamic>) {
    (doctor as Map<String, dynamic>)['avatarUrl'] = '';
  }
  (details['doctor'] as Map<String, dynamic>)['avatarUrl'] = '';

  return MedicalDataModel.fromJson(
    feedJson: feed,
    detailsJson: details,
  ).toEntity();
}

class MemoryMedicalRepository implements MedicalRepository {
  const MemoryMedicalRepository(this.data, {this.error});

  final MedicalData data;
  final Object? error;

  @override
  Future<MedicalData> getMedicalData() async {
    if (error != null) throw error!;
    return data;
  }
}
