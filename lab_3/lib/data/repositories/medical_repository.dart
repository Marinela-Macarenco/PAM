import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/medical_data.dart';

abstract interface class MedicalRepository {
  Future<MedicalData> loadMedicalData();
}

class AssetMedicalRepository implements MedicalRepository {
  const AssetMedicalRepository({
    this.assetPath = 'assets/data/medicare_data.json',
    this.loadingDelay = const Duration(milliseconds: 700),
  });

  final String assetPath;
  final Duration loadingDelay;

  @override
  Future<MedicalData> loadMedicalData() async {
    await Future<void>.delayed(loadingDelay);
    final source = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(source);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('JSON root must be an object.');
    }
    return MedicalData.fromJson(decoded);
  }
}
