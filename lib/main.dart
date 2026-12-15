import 'package:flutter/material.dart';
import 'halaman_utama.dart';
void main() => runApp(const AplikasiBandara());
class AplikasiBandara extends StatelessWidget {
  const AplikasiBandara({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Daftar Bandara Indonesia', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF102C49)), scaffoldBackgroundColor: Colors.white, appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: Color(0xFF111111), surfaceTintColor: Colors.transparent)),
    home: const HalamanUtama(),
  );
}
