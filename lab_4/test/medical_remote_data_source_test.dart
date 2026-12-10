import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:medicare_lab4/core/errors/app_exception.dart';
import 'package:medicare_lab4/data/datasources/medical_remote_data_source.dart';

import 'helpers/test_data.dart';

void main() {
  test('trimite cereri GET către ambele endpointuri', () async {
    final feed = readFixture('feed.json');
    final details = readFixture('details.json');
    final requestedPaths = <String>[];
    final client = MockClient((request) async {
      requestedPaths.add(request.url.path);
      final body = request.url.path.endsWith('/details') ? details : feed;
      return http.Response(
        jsonEncode(body),
        200,
        headers: {'content-type': 'application/json'},
      );
    });
    final dataSource = HttpMedicalRemoteDataSource(client);

    final responses = await Future.wait([
      dataSource.getFeed(),
      dataSource.getAppointmentDetails(),
    ]);

    expect(responses.first['user'], isNotNull);
    expect(responses.last['payment'], isNotNull);
    expect(requestedPaths, contains('/lab2026/v2/feed'));
    expect(requestedPaths, contains('/lab2026/v2/feed/details'));
  });

  test('transformă un răspuns HTTP invalid în ApiException', () async {
    final dataSource = HttpMedicalRemoteDataSource(
      MockClient((_) async => http.Response('Server error', 500)),
    );

    expect(dataSource.getFeed(), throwsA(isA<ApiException>()));
  });
}
