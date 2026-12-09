import 'package:material_ui/material_ui.dart';

class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: ListView(
        children: [
          // Stack: judul dan ikon besar di atas latar warna.
          SizedBox(
            height: 180,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: skema.primaryContainer),
                ),
                Positioned(
                  right: -20,
                  bottom: -24,
                  child: Icon(
                    Icons.landscape,
                    size: 160,
                    color: skema.primary.withValues(alpha: 0.2),
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 20,
                  child: Text(
                    'Wisata Sumatera Utara',
                    style: teks.headlineSmall,
                  ),
                ),
              ],
            ),
          ),
          const ListTile(
            leading: Icon(Icons.explore_outlined),
            title: Text('Panduan destinasi'),
            subtitle: Text('Alam, sejarah, dan religi di Sumatera Utara'),
          ),
          const ListTile(
            leading: Icon(Icons.devices_outlined),
            title: Text('Tampilan responsif'),
            subtitle: Text('Menyesuaikan ponsel, tablet, dan layar lebar'),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Catatan data'),
            subtitle: Text('Harga tiket hanya ilustrasi untuk keperluan tugas'),
          ),
        ],
      ),
    );
  }
}
