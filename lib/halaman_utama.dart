import 'package:flutter/material.dart';
import 'api_bandara.dart';
import 'data_bandara.dart';
import 'kartu_bandara.dart';
class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});
  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}
class _HalamanUtamaState extends State<HalamanUtama> {
  late Future<List<Bandara>> data;
  String pencarian = '';
  @override
  void initState() { super.initState(); data = ApiBandara.ambilBandara(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Daftar Bandara Indonesia', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)), centerTitle: true), body: SafeArea(child: Center(child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 520),
    child: FutureBuilder<List<Bandara>>(future: data, builder: (context, snapshot) {
      final daftar = (snapshot.data ?? []).where((b) => b.nama.toLowerCase().contains(pencarian) || b.iata.toLowerCase().contains(pencarian)).toList();
      return CustomScrollView(slivers: [
        SliverPadding(padding: const EdgeInsets.fromLTRB(20, 24, 20, 0), sliver: SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(borderRadius: BorderRadius.circular(24), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            AspectRatio(aspectRatio: 16/9, child: Image.asset('assets/bandara.png', fit: BoxFit.cover)),
            Container(color: const Color(0xFF102C49), padding: const EdgeInsets.all(18), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Jelajahi bandara Indonesia', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600, color: Colors.white, height: 1.35)),
              SizedBox(height: 5), Text('Kenali bandara di seluruh Indonesia.', style: TextStyle(fontSize: 16, color: Color(0xFFD5E2F0), height: 1.4)),
            ])),
          ])),
          const SizedBox(height: 20),
          TextField(onChanged: (nilai) => setState(() => pencarian = nilai.trim().toLowerCase()), decoration: InputDecoration(hintText: 'Cari nama atau kode bandara', hintStyle: const TextStyle(fontSize: 15, color: Color(0xFF666666)), prefixIcon: const Icon(Icons.search, color: Colors.black), contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12), border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: Color(0xFFE0E0E0))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: Color(0xFFE0E0E0))))),
          const SizedBox(height: 26), const Text('Daftar Bandara', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Color(0xFF111111))),
          if (snapshot.hasData && snapshot.connectionState == ConnectionState.done) Text('${daftar.length} bandara · AirportMiles', style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ]))),
        if (snapshot.connectionState != ConnectionState.done) const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(30), child: Center(child: CircularProgressIndicator())))
        else if (snapshot.hasError) SliverToBoxAdapter(child: Center(child: TextButton(onPressed: () => setState(() => data = ApiBandara.ambilBandara()), child: Text('Gagal memuat API: ${snapshot.error}\nKetuk untuk mencoba lagi', textAlign: TextAlign.center))))
        else if (daftar.isEmpty) const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(24), child: Center(child: Text('Bandara tidak ditemukan.'))))
        else SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 20), sliver: SliverList(delegate: SliverChildBuilderDelegate((context, i) => Column(children: [KartuBandara(bandara: daftar[i]), if (i < daftar.length - 1) const Divider(height: 1, color: Color(0xFFE0E0E0))]), childCount: daftar.length))),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ]);
    }),
  ))));
}
