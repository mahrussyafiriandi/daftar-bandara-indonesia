import 'dart:convert';
import 'package:http/http.dart' as http;
import 'data_bandara.dart';

class ApiBandara {
  static const String alamat = 'https://airportmiles.com/api/v1/countries/indonesia.json';

  static Future<List<Bandara>> ambilBandara() async {
    final respons = await http.get(Uri.parse(alamat)).timeout(const Duration(seconds: 25));
    if (respons.statusCode != 200) {
      throw Exception('HTTP ${respons.statusCode}');
    }
    return bacaData(utf8.decode(respons.bodyBytes));
  }

  static List<Bandara> bacaData(String body) {
    final data = jsonDecode(body);
    if (data is! Map || data['airports'] is! List) {
      throw const FormatException('Format data AirportMiles tidak sesuai');
    }
    final hasil = <String, Bandara>{};
    for (final item in data['airports'] as List) {
      if (item is! Map || item['country'] != 'ID' || item['size'] != 'large') continue;
      final iata = (item['iata'] ?? '').toString().trim().toUpperCase();
      final nama = (item['name'] ?? '').toString().trim();
      if (!RegExp(r'^[A-Z]{3}$').hasMatch(iata) || nama.isEmpty) continue;
      hasil[iata] = Bandara(nama: nama, iata: iata,
        provinsi: '', kota: (item['city'] ?? '').toString(),
        negara: 'Indonesia', jenis: 'Bandara besar',
        icao: (item['icao'] ?? '').toString(),
        latitude: (item['latitude'] as num?)?.toDouble(),
        longitude: (item['longitude'] as num?)?.toDouble(),
        urlDetail: (item['self'] ?? '').toString());
    }
    return hasil.values.toList();
  }
}
