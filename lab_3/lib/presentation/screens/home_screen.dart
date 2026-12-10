import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/medical_data.dart';
import '../../logic/doctors/doctors_cubit.dart';
import '../../logic/doctors/doctors_state.dart';
import '../widgets/app_avatar.dart';
import '../widgets/appointment_card.dart';
import '../widgets/doctor_card.dart';
import '../widgets/health_services.dart';
import '../widgets/search_filter_bar.dart';
import '../widgets/state_views.dart';
import 'appointment_screen.dart';
import 'doctor_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<DoctorsCubit, DoctorsState>(
          builder: (context, state) {
            return switch (state.status) {
              DoctorsStatus.initial ||
              DoctorsStatus.loading => const LoadingView(),
              DoctorsStatus.error => ErrorView(
                message: state.errorMessage ?? 'A apărut o eroare.',
                onRetry: context.read<DoctorsCubit>().load,
              ),
              DoctorsStatus.success ||
              DoctorsStatus.empty => _HomeContent(state: state),
            };
          },
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.state});

  final DoctorsState state;

  void _openFilters(BuildContext context) {
    final cubit = context.read<DoctorsCubit>();
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => SpecialtyFilterSheet(
        specialties: state.specialties,
        selected: state.specialty,
        onSelected: cubit.filterBySpecialty,
        onClear: () {
          cubit.clearFilters();
          Navigator.of(context).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = state.data!;
    final cubit = context.read<DoctorsCubit>();
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: RefreshIndicator(
          onRefresh: cubit.load,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            children: [
              _HomeHeader(
                user: data.user,
                hasUnread: data.hasUnreadNotifications,
                favoriteCount: state.favoriteCount,
              ),
              const SizedBox(height: 24),
              SearchFilterBar(
                hint: data.searchHint,
                query: state.query,
                sort: state.sort,
                hasActiveFilter: state.hasActiveFilters,
                onSearch: cubit.search,
                onOpenFilters: () => _openFilters(context),
                onSort: cubit.sortBy,
              ),
              const SizedBox(height: 22),
              AppointmentCard(
                appointment: data.appointment,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          AppointmentScreen(details: data.appointmentDetails),
                    ),
                  );
                },
              ),
              const SizedBox(height: 70),
              const _SectionHeading(title: 'Health Services'),
              const SizedBox(height: 14),
              HealthServices(services: data.services),
              const SizedBox(height: 30),
              _SectionHeading(
                title: 'Nearby Doctor',
                trailing: '${state.doctors.length} rezultate',
              ),
              const SizedBox(height: 12),
              if (state.status == DoctorsStatus.empty)
                EmptyDoctorsView(onClear: cubit.clearFilters)
              else
                ...state.doctors.map(
                  (doctor) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: DoctorCard(
                      doctor: doctor,
                      onFavorite: () => cubit.toggleFavorite(doctor.id),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) =>
                                DoctorDetailScreen(doctorId: doctor.id),
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({
    required this.user,
    required this.hasUnread,
    required this.favoriteCount,
  });

  final UserProfile user;
  final bool hasUnread;
  final int favoriteCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppAvatar(
          radius: 23,
          assetPath: user.avatarAsset,
          networkUrl: user.avatarUrl,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.greeting,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(
                user.subtitle,
                style: const TextStyle(color: AppColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
        if (favoriteCount > 0)
          Chip(
            avatar: const Icon(
              Icons.favorite_rounded,
              size: 17,
              color: Colors.redAccent,
            ),
            label: Text('$favoriteCount'),
            visualDensity: VisualDensity.compact,
          ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              tooltip: 'Notifications',
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded, size: 27),
            ),
            if (hasUnread)
              const Positioned(
                right: 9,
                top: 8,
                child: CircleAvatar(radius: 4, backgroundColor: Colors.red),
              ),
          ],
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.trailing = 'See All'});

  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        Text(trailing, style: const TextStyle(color: AppColors.tealDark)),
      ],
    );
  }
}
