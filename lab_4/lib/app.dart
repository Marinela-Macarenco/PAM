import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'domain/repositories/medical_repository.dart';
import 'domain/usecases/get_medical_data.dart';
import 'presentation/cubit/doctors/doctors_cubit.dart';
import 'presentation/screens/home_screen.dart';

class MediCareApp extends StatelessWidget {
  const MediCareApp({super.key, required this.repository});

  final MedicalRepository repository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<MedicalRepository>.value(
      value: repository,
      child: BlocProvider(
        create: (_) => DoctorsCubit(GetMedicalData(repository))..load(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MediCare Lab 4',
          theme: AppTheme.light,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
