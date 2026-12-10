import 'package:flutter/material.dart';

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.radius,
    this.assetPath = '',
    this.networkUrl = '',
  });

  final double radius;
  final String assetPath;
  final String networkUrl;

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(
      Icons.person_rounded,
      size: radius,
      color: Colors.blueGrey,
    );
    Widget image = fallback;
    if (assetPath.isNotEmpty) {
      image = Image.asset(
        assetPath,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );
    } else if (networkUrl.isNotEmpty) {
      image = Image.network(
        networkUrl,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFE8ECEE),
      child: ClipOval(child: image),
    );
  }
}
