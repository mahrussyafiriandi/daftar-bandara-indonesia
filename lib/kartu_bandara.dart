import 'package:flutter/material.dart';
import 'data_bandara.dart';
import 'gambar_bandara.dart';
import 'detail_bandara.dart';
class KartuBandara extends StatelessWidget {
  final Bandara bandara;
  const KartuBandara({super.key, required this.bandara});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DetailBandara(bandara: bandara))),
    child: Padding(padding: const EdgeInsets.symmetric(vertical: 20), child: Row(children: [
      ClipRRect(borderRadius: BorderRadius.circular(22), child: SizedBox(width: 92, height: 92, child: FotoBandara(kode: bandara.iata))),
      const SizedBox(width: 16),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(bandara.nama.replaceFirst(RegExp(r'^Bandara Internasional (I Gusti )?', caseSensitive: false), '').replaceFirst(RegExp(r' (International )?Airport$', caseSensitive: false), ''), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Color(0xFF111111))),
        const SizedBox(height: 5),
        Text('${bandara.iata} · ${bandara.kota}', style: const TextStyle(fontSize: 16, color: Color(0xFF666666))),
      ])),
      const SizedBox(width: 8), const Icon(Icons.chevron_right, color: Color(0xFF111111)),
    ])),
  );
}
