import 'package:flutter/material.dart';

class FotoBandara extends StatelessWidget {
  final String? kode;
  const FotoBandara({super.key, this.kode});

  @override
  Widget build(BuildContext context) {
    final iata = (kode ?? '').trim().toLowerCase();
    return Image.asset(
      'assets/airports/$iata.png',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => const ColoredBox(
        color: Color(0xFFEAF5FC),
        child: Center(child: Icon(Icons.flight_takeoff_rounded,
          color: Color(0xFF34799D), size: 34)),
      ),
    );
  }
}
