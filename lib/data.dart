import 'package:material_ui/material_ui.dart';

/// Model satu destinasi wisata.
/// Catatan: harga tiket pada data ini hanya ilustrasi untuk keperluan tugas.
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
    required this.ikon,
    required this.warna,
  });

  final int id;
  final String nama;
  final String lokasi; // kabupaten/kota
  final String kategori;
  final int harga; // 0 = gratis
  final String deskripsi;
  final IconData ikon;
  final Color warna;

  /// Teks tiket yang siap ditampilkan: 'Gratis' atau 'Rp10.000'.
  String get tiket => harga == 0 ? 'Gratis' : harga.rupiah;
}

const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    lokasi: 'Kab. Samosir',
    kategori: 'Alam',
    harga: 0,
    deskripsi: 'Danau vulkanik terbesar di Asia Tenggara dengan Pulau Samosir '
        'di tengahnya. Cocok untuk menikmati pemandangan, kuliner, dan budaya Batak.',
    ikon: Icons.water,
    warna: Color(0xFF0277BD),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    lokasi: 'Kab. Langkat',
    kategori: 'Alam',
    harga: 75000,
    deskripsi: 'Pintu masuk Taman Nasional Gunung Leuser dan tempat melihat '
        'orangutan sumatera di habitat aslinya.',
    ikon: Icons.pets,
    warna: Color(0xFF2E7D32),
  ),
  Destinasi(
    id: 3,
    nama: 'Bukit Gundaling',
    lokasi: 'Kab. Karo (Berastagi)',
    kategori: 'Alam',
    harga: 15000,
    deskripsi: 'Bukit dengan udara sejuk yang menghadap Gunung Sibayak dan '
        'Gunung Sinabung, di dataran tinggi Berastagi.',
    ikon: Icons.terrain,
    warna: Color(0xFF558B2F),
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    harga: 10000,
    deskripsi: 'Istana Kesultanan Deli yang dibangun pada 1888 dengan '
        'perpaduan arsitektur Melayu, Eropa, dan India.',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    lokasi: 'Kab. Karo',
    kategori: 'Alam',
    harga: 10000,
    deskripsi: 'Air terjun setinggi sekitar 120 meter yang jatuh langsung '
        'ke arah Danau Toba, terlihat jelas dari pelataran pandang.',
    ikon: Icons.waterfall_chart,
    warna: Color(0xFF00838F),
  ),
  Destinasi(
    id: 6,
    nama: 'Masjid Raya Al-Mashun',
    lokasi: 'Kota Medan',
    kategori: 'Religi',
    harga: 0,
    deskripsi: 'Masjid bersejarah peninggalan Kesultanan Deli dengan kubah '
        'besar dan ornamen khas yang menjadi ikon Kota Medan.',
    ikon: Icons.mosque,
    warna: Color(0xFF6A1B9A),
  ),
  Destinasi(
    id: 7,
    nama: 'Rumah Tjong A Fie',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    harga: 35000,
    deskripsi: 'Rumah peninggalan saudagar Tionghoa terkemuka di Medan, kini '
        'menjadi museum dengan perabot dan arsitektur asli.',
    ikon: Icons.museum,
    warna: Color(0xFFC62828),
  ),
];

/// Mencari destinasi berdasarkan id; null bila tidak ada.
Destinasi? cariDestinasi(int id) =>
    daftarDestinasi.where((d) => d.id == id).firstOrNull;

extension Rupiah on int {
  String get rupiah {
    final pola = RegExp(r'\B(?=(\d{3})+(?!\d))');
    return 'Rp${toString().replaceAllMapped(pola, (m) => '.')}';
  }
}
