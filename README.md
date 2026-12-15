# Daftar Bandara Indonesia

**Kelompok 10 — Proyek Akhir UAS Pemrograman Aplikasi Bergerak (PAB)**

Program Studi Sistem Informasi · Fakultas Teknik · Universitas Trunojoyo Madura · 2026

## Deskripsi
Aplikasi Flutter untuk mengenal bandara besar di Indonesia melalui AirportMiles API. Pengguna dapat melihat daftar bandara, mencari nama atau kode IATA, dan membuka halaman detail. Foto disimpan secara lokal, sedangkan data diambil melalui internet.

## Anggota dan pembagian tugas

| NIM | Nama | Tanggung jawab |
|---|---|---|
| 230441100053 | Iktiar Ramadani | Halaman detail dan penyajian informasi bandara |
| 240441100152 | Moch Fatih | Integrasi API dan pengolahan JSON |
| 230441100161 | Mahrus Syafi Riandi | UI/UX, halaman utama, dan asset foto |
| 230441100145 | Liya Rafikasari | Fitur pencarian bandara |

## Tujuan
- Menerapkan Flutter, Dart, REST API dan pengolahan JSON.
- Menyajikan informasi bandara dengan navigasi sederhana.
- Menerapkan kolaborasi dan pengelolaan versi menggunakan GitHub.

## Teknologi
Flutter, Dart, package `http`, REST API, JSON, Visual Studio Code, Postman, Git dan GitHub.

## Sumber data
- API: [AirportMiles](https://airportmiles.com/)
- Referensi: [Public APIs](https://github.com/public-apis/public-apis)
- Metode: GET, tanpa autentikasi pada pengujian sebelumnya.
- Endpoint: `https://airportmiles.com/api/v1/countries/indonesia.json`
- Respons JSON yang diperoleh saat pengujian berisi 121 bandara; 19 memenuhi filter kategori besar dan kode IATA valid. Jumlah dapat berubah mengikuti API.

## Alur sistem
```mermaid
flowchart TD
 A[Buka aplikasi] --> B[GET AirportMiles API]
 B --> C{Respons berhasil?}
 C -->|Tidak| D[Tampilkan pesan gagal dan coba lagi]
 D --> B
 C -->|Ya| E[Decode JSON dan filter bandara Indonesia kategori large]
 E --> F[Validasi IATA dan nama, hilangkan duplikat IATA]
 F --> G[Tampilkan daftar dan foto lokal]
 G --> H[Masukkan nama atau kode IATA]
 H --> I{Hasil ditemukan?}
 I -->|Tidak| J[Tampilkan Bandara tidak ditemukan]
 J --> H
 I -->|Ya| K[Tampilkan hasil pencarian]
 G --> L[Pilih bandara]
 K --> L
 L --> M[Kirim objek Bandara ke halaman detail]
 M --> N[Tampilkan foto dan informasi detail sesuai rancangan]
 N --> O[Kembali ke daftar]
 O --> G
```

1. Aplikasi dibuka dan meminta data API; indikator loading tampil selama proses.
2. Jika HTTP gagal, format JSON tidak sesuai, atau waktu tunggu melebihi 25 detik, aplikasi menyediakan pesan gagal dan tombol coba lagi.
3. Respons JSON dibaca dari array `airports`. Data difilter dengan `country == ID`, `size == large`, nama tidak kosong dan IATA tiga huruf. Duplikat IATA dihilangkan.
4. Halaman utama menampilkan banner, kolom pencarian, jumlah hasil, nama bandara, IATA, kota, serta foto berdasarkan kode IATA.
5. Pencarian dilakukan pada data yang sudah dimuat, tanpa permintaan API baru, dan tidak membedakan huruf besar/kecil. Jika tidak ada hasil, muncul pesan Bandara tidak ditemukan. Menghapus kata kunci menampilkan kembali seluruh daftar.
6. Ketika kartu dipilih, objek Bandara diteruskan ke halaman detail. Foto yang sama dimuat dari asset lokal. Rancangan detail menampilkan informasi dari objek tersebut.
7. Tombol kembali membawa pengguna ke halaman daftar.

## Tampilan aplikasi
Gambar berikut merupakan ilustrasi UI berdasarkan kode dan foto proyek, bukan screenshot hasil eksekusi Flutter. Detail lengkap merupakan rancangan pengembangan.

| Halaman utama | Pencarian | Rancangan detail |
|---|---|---|
| <img src="docs/home.png" width="240"> | <img src="docs/search.png" width="240"> | <img src="docs/detail.png" width="240"> |

## Data halaman detail
Contoh data CGK dari respons API yang telah disimpan saat pengujian:

| Informasi | Field API | Contoh nilai | Status pada kode terakhir |
|---|---|---|---|
| Nama bandara | `name` | Soekarno-Hatta International Airport | Sudah dalam model |
| Kode IATA | `iata` | CGK | Sudah dalam model |
| Kota | `city` | Jakarta | Sudah dalam model |
| Negara | `country` | ID (ditampilkan Indonesia) | Sudah dalam model |
| Kategori | `size` | large (Bandara besar) | Sudah dalam model |
| Lintang | `latitude` | -6.1256 | Sudah dalam model |
| Bujur | `longitude` | 106.656 | Sudah dalam model |
| Jumlah rute | `routes` | 7 | Perlu ditambahkan ke model jika digunakan |
| Jumlah penumpang | `passengers.count` | 54.809.500 | Perlu ditambahkan ke model jika digunakan |
| Periode penumpang | `passengers.period` | 2024 | Perlu ditambahkan ke model jika digunakan |

Kode ICAO (`icao`) dan URL detail (`self`) juga tersedia dalam model, tetapi tidak wajib ditampilkan karena fokus identifikasi aplikasi adalah IATA. Data provinsi tidak tersedia dalam respons ini. Data penumpang dapat bernilai null; tampilkan “Tidak tersedia” jika kosong, bukan angka nol. Angka rute adalah nilai yang dilaporkan API, bukan jaminan jumlah seluruh rute aktif.

**Status implementasi:** ZIP terakhir sudah menyediakan navigasi dan foto detail, tetapi informasi teks detail masih berupa TODO. Iktiar bertanggung jawab melengkapi tampilan tersebut. Data rute dan penumpang adalah pengembangan opsional yang membutuhkan penyesuaian model dan parser bersama Moch Fatih.

## Daftar bandara
| No. | IATA | Nama sesuai API | Kota sesuai API |
|---:|---|---|---|
| 1 | CGK | Soekarno-Hatta International Airport | Jakarta |
| 2 | DPS | Denpasar I Gusti Ngurah Rai International Airport | Denpasar |
| 3 | SUB | Juanda International Airport | Surabaya |
| 4 | UPG | Sultan Hasanuddin International Airport | Makassar |
| 5 | BPN | Sultan Aji Muhammad Sulaiman Sepinggan International Airport | Balikpapan |
| 6 | HLP | Halim Perdanakusuma International Airport | Jakarta |
| 7 | BTH | Hang Nadim International Airport | Batam |
| 8 | SRG | Jenderal Ahmad Yani Airport | Semarang |
| 9 | PNK | Supadio International Airport | Pontianak |
| 10 | LOP | Lombok International Airport | Mataram |
| 11 | PDG | Minangkabau International Airport | Padang |
| 12 | BDJ | Syamsudin Noor International Airport | Banjarbaru |
| 13 | KNO | Kualanamu International Airport | Medan |
| 14 | MDC | Sam Ratulangi International Airport | Manado |
| 15 | SOC | Adisoemarmo International Airport | Surakarta |
| 16 | DJJ | Dortheys Hiyo Eluay International Airport | Jayapura |
| 17 | AMQ | Pattimura International Airport | Ambon |
| 18 | BTJ | Sultan Iskandar Muda International Airport | Banda Aceh |
| 19 | YIA | Yogyakarta International Airport | Yogyakarta |

## Struktur proyek
```text
assets/
  bandara.png
  airports/          # 19 PNG berdasarkan kode IATA
lib/
  main.dart          # Titik awal aplikasi
  halaman_utama.dart # Banner, daftar dan pencarian
  api_bandara.dart   # HTTP, parsing dan filter
  data_bandara.dart  # Model Bandara
  gambar_bandara.dart # Pemetaan foto lokal
  kartu_bandara.dart # Komponen kartu dan navigasi
  detail_bandara.dart # Halaman detail
pubspec.yaml         # Dependency dan asset
README.md            # Dokumentasi
docs/                # Ilustrasi dokumentasi
```

## Cara menjalankan
Pastikan Flutter SDK, VS Code atau Android Studio, perangkat/emulator atau Chrome, serta internet tersedia. Buka direktori proyek lalu jalankan:
```bash
flutter pub get
flutter run
```
Untuk Chrome:
```bash
flutter run -d chrome
```

## Pengujian yang disarankan
| Skenario | Hasil yang diharapkan |
|---|---|
| Buka aplikasi dengan internet | Daftar bandara muncul |
| Cari CGK atau Soekarno | Hasil sesuai kata kunci |
| Cari kode tidak valid | Pesan tidak ditemukan |
| Pilih kartu | Detail bandara yang sesuai |
| Kembali | Daftar kembali tampil |
| API gagal | Pesan gagal dan opsi coba lagi |
| Data penumpang kosong (jika fitur ditambahkan) | Tidak tersedia |

## Kredit dan batasan
Data berasal dari AirportMiles. Foto dipilih dari internet dan disimpan sebagai asset lokal; sumber dan izin masing-masing foto perlu dilengkapi sebelum distribusi. Foto HLP yang dipilih berupa render arsitektur, bukan dokumentasi kondisi aktual. Ilustrasi UI pada README bukan bukti pengujian. Aplikasi perlu diuji kembali setelah integrasi seluruh anggota selesai.
