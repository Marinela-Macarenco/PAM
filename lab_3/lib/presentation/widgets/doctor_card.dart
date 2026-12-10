import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/doctor.dart';
import 'app_avatar.dart';

class DoctorCard extends StatelessWidget {
  const DoctorCard({
    super.key,
    required this.doctor,
    required this.onTap,
    required this.onFavorite,
  });

  final Doctor doctor;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFF0F0F2)),
      ),
      child: InkWell(
        key: Key('doctor-${doctor.id}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppAvatar(
                radius: 28,
                assetPath: doctor.avatarAsset,
                networkUrl: doctor.avatarUrl,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      doctor.specialty,
                      style: const TextStyle(color: AppColors.muted),
                    ),
                    const SizedBox(height: 9),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          color: AppColors.teal,
                          size: 19,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            doctor.distance,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12.5),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFB547),
                          size: 18,
                        ),
                        const SizedBox(width: 3),
                        Text(doctor.rating.toStringAsFixed(1)),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                key: Key('favorite-${doctor.id}'),
                tooltip: doctor.isFavorite
                    ? 'Elimină din favorite'
                    : 'Adaugă la favorite',
                onPressed: onFavorite,
                icon: Icon(
                  doctor.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: doctor.isFavorite ? Colors.redAccent : AppColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
