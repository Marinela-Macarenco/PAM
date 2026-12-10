import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'data/repositories/medical_repository.dart';
import 'logic/doctors/doctors_cubit.dart';
import 'presentation/screens/home_screen.dart';

class MediCareApp extends StatelessWidget {
  const MediCareApp({
    super.key,
    this.repository = const AssetMedicalRepository(),
  });

  final MedicalRepository repository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<MedicalRepository>.value(
      value: repository,
      child: BlocProvider(
        create: (_) => DoctorsCubit(repository)..load(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MediCare Lab 3',
          theme: AppTheme.light,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
