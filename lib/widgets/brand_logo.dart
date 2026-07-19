import 'package:flutter/material.dart';

/// The "Vet Vision" brand mark used at the top of both cards:
/// displays the Vet Vision logo image.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/Vet Vision Logo.png',
      height: 40 * scale,
      fit: BoxFit.contain,
    );
  }
}