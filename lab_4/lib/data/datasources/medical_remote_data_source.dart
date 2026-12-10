import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/errors/app_exception.dart';

abstract interface class MedicalRemoteDataSource {
  Future<Map<String, dynamic>> getFeed();

  Future<Map<String, dynamic>> getAppointmentDetails();
}

class HttpMedicalRemoteDataSource implements MedicalRemoteDataSource {
  HttpMedicalRemoteDataSource(this._client);

  static final Uri feedUri = Uri.parse(
    'https://test-api-jlbn.onrender.com/lab2026/v2/feed',
  );
  static final Uri detailsUri = Uri.parse(
    'https://test-api-jlbn.onrender.com/lab2026/v2/feed/details',
  );

  final http.Client _client;

  @override
  Future<Map<String, dynamic>> getFeed() => _getJson(feedUri);

  @override
  Future<Map<String, dynamic>> getAppointmentDetails() => _getJson(detailsUri);

  Future<Map<String, dynamic>> _getJson(Uri uri) async {
    final response = await _client
        .get(uri, headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 20));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        'Serverul nu a putut furniza datele.',
        statusCode: response.statusCode,
      );
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Răspunsul API nu este un obiect JSON.');
    }
    return decoded;
  }
}
