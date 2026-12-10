import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

import 'app.dart';
import 'data/datasources/medical_remote_data_source.dart';
import 'data/repositories/medical_repository_impl.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  final client = http.Client();
  final remoteDataSource = HttpMedicalRemoteDataSource(client);
  final repository = MedicalRepositoryImpl(remoteDataSource);
  runApp(MediCareApp(repository: repository));
}
