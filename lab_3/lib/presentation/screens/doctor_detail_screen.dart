import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../logic/doctors/doctors_cubit.dart';
import '../../logic/doctors/doctors_state.dart';
import '../widgets/app_avatar.dart';
import 'appointment_screen.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({super.key, required this.doctorId});

  final String doctorId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorsCubit, DoctorsState>(
      builder: (context, state) {
        final doctor = context.read<DoctorsCubit>().doctorById(doctorId);
        if (doctor == null) {
          return const Scaffold(
            body: Center(child: Text('Medicul nu a fost găsit.')),
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text('Doctor details'),
            centerTitle: true,
            actions: [
              IconButton(
                tooltip: doctor.isFavorite
                    ? 'Elimină din favorite'
                    : 'Adaugă la favorite',
                onPressed: () =>
                    context.read<DoctorsCubit>().toggleFavorite(doctor.id),
                icon: Icon(
                  doctor.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: doctor.isFavorite ? Colors.redAccent : null,
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
                  children: [
                    Center(
                      child: AppAvatar(
                        radius: 64,
                        assetPath: doctor.avatarAsset,
                        networkUrl: doctor.avatarUrl,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      doctor.name,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      doctor.specialty,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.tealDark,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _Stat(
                          icon: Icons.star_rounded,
                          value: doctor.rating.toStringAsFixed(1),
                        ),
                        const SizedBox(width: 14),
                        _Stat(
                          icon: Icons.location_on_rounded,
                          value: '${doctor.distanceMeters} m',
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ContactAction(
                          icon: Icons.chat_bubble_outline_rounded,
                          label: 'Message',
                        ),
                        _ContactAction(
                          icon: Icons.phone_outlined,
                          label: 'Call',
                        ),
                        _ContactAction(
                          icon: Icons.videocam_outlined,
                          label: 'Video',
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Text(
                      'About',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      doctor.description,
                      style: const TextStyle(
                        color: AppColors.muted,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: AppColors.tealDark,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(doctor.distance)),
                      ],
                    ),
                    const SizedBox(height: 36),
                    SizedBox(
                      height: 56,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => AppointmentScreen(
                                details: state.data!.appointmentDetails,
                              ),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.tealDark,
                        ),
                        child: const Text('Choose appointment time'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.tealDark, size: 20),
          const SizedBox(width: 5),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _ContactAction extends StatelessWidget {
  const _ContactAction({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton.filledTonal(onPressed: () {}, icon: Icon(icon)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
