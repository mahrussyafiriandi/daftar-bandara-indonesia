import 'package:flutter/material.dart';
import 'data_bandara.dart';
import 'gambar_bandara.dart';

class DetailBandara extends StatelessWidget {
  final Bandara bandara;
  const DetailBandara({super.key, required this.bandara});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detail Bandara')),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: FotoBandara(kode: bandara.iata),
                ),
              ),
              const SizedBox(height: 24),
              // TODO: anggota kelompok menambahkan informasi dari bandara di sini.
            ],
          ),
        ),
      ),
    ),
  );
}
