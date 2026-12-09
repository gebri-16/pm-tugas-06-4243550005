import 'package:material_ui/material_ui.dart';

import 'data.dart';
import 'halaman_tidak_ditemukan.dart';
import 'label_kategori.dart';

class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  final Destinasi? destinasi; // null bila ID di URL tidak dikenal

  @override
  Widget build(BuildContext context) {
    final d = destinasi;
    if (d == null) {
      return const HalamanTidakDitemukan(pesan: 'Destinasi tidak ditemukan');
    }

    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    // Stack: label kategori melayang di atas gambar.
    final gambar = Stack(
      children: [
        AspectRatio(
          aspectRatio: 4 / 3,
          child: ColoredBox(
            color: d.warna.withValues(alpha: 0.15),
            child: Center(child: Icon(d.ikon, size: 120, color: d.warna)),
          ),
        ),
        Positioned(top: 12, left: 12, child: LabelKategori(d.kategori)),
      ],
    );

    final info = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(d.nama, style: teks.headlineSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.place_outlined, size: 18, color: skema.onSurfaceVariant),
              const SizedBox(width: 4),
              // Expanded: teks lokasi yang panjang tidak membuat Row overflow.
              Expanded(
                child: Text(
                  d.lokasi,
                  style: teks.bodyMedium?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text('Tiket masuk', style: teks.labelMedium),
          Text(d.tiket, style: teks.titleLarge?.copyWith(color: skema.primary)),
          const SizedBox(height: 16),
          Text(d.deskripsi, style: teks.bodyLarge),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 700) {
            // Lebar: gambar dan info berdampingan. Dibungkus scroll agar aman
            // juga di ponsel yang diputar (tinggi layar kecil).
            return SingleChildScrollView(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: gambar),
                  Expanded(child: info),
                ],
              ),
            );
          }
          // Sempit: gambar di atas, info di bawah.
          return ListView(children: [gambar, info]);
        },
      ),
    );
  }
}
