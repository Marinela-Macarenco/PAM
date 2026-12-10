import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../domain/entities/medical_data.dart';

class HealthServices extends StatelessWidget {
  const HealthServices({super.key, required this.services});

  final List<HealthService> services;

  IconData _iconFor(String id) {
    return switch (id) {
      'tooth' => Icons.medical_services_outlined,
      'eye' => Icons.visibility_outlined,
      'lungs' => Icons.air_rounded,
      'ear' => Icons.hearing_rounded,
      _ => Icons.health_and_safety_outlined,
    };
  }

  Color _colorFor(String id) {
    return switch (id) {
      'eye' => const Color(0xFF54A7D7),
      'ear' => const Color(0xFFF1B37E),
      _ => const Color(0xFFF17B83),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: services
          .map((service) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Column(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(
                          _iconFor(service.id),
                          color: _colorFor(service.id),
                          size: 36,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      service.name,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          })
          .toList(growable: false),
    );
  }
}
