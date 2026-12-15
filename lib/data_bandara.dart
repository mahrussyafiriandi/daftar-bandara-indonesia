class Bandara {
  final String nama, iata, provinsi, negara, jenis, kota, icao, urlDetail;
  final double? latitude, longitude;
  const Bandara({required this.nama, required this.iata, this.provinsi = '',
    this.negara = 'Indonesia', this.jenis = '', this.kota = '', this.icao = '',
    this.urlDetail = '', this.latitude, this.longitude});
}
