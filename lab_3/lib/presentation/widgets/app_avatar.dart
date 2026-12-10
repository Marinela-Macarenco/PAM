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
    ImageProvider<Object>? image;
    if (assetPath.isNotEmpty) {
      image = AssetImage(assetPath);
    } else if (networkUrl.isNotEmpty) {
      image = NetworkImage(networkUrl);
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFE8ECEE),
      backgroundImage: image,
      child: image == null
          ? Icon(Icons.person_rounded, size: radius, color: Colors.blueGrey)
          : null,
    );
  }
}
