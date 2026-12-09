import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';
import 'halaman_daftar.dart';
import 'halaman_detail.dart';
import 'halaman_tentang.dart';
import 'halaman_tidak_ditemukan.dart';

void main() => runApp(const WisataApp());

const _warnaSeed = Color(0xFF1B6B5A);

/// Peta URL ke halaman. Dibuat lewat fungsi (bukan variabel global) supaya
/// setiap WisataApp punya router sendiri, sehingga mudah diuji.
GoRouter buatRouter() => GoRouter(
      initialLocation: '/',
      // URL yang sama sekali tidak dikenal.
      errorBuilder: (context, state) =>
          const HalamanTidakDitemukan(pesan: 'Halaman tidak ditemukan'),
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => KerangkaNavigasi(shell: shell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/',
                  builder: (context, state) => const HalamanDaftar(),
                  routes: [
                    GoRoute(
                      path: 'destinasi/:id', // URL lengkap: /destinasi/3
                      builder: (context, state) {
                        // Path parameter selalu String dan bisa null.
                        final id = int.tryParse(
                          state.pathParameters['id'] ?? '',
                        );
                        return HalamanDetail(
                          destinasi: id == null ? null : cariDestinasi(id),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/tentang',
                  builder: (context, state) => const HalamanTentang(),
                ),
              ],
            ),
          ],
        ),
      ],
    );

class WisataApp extends StatefulWidget {
  const WisataApp({super.key});

  @override
  State<WisataApp> createState() => _WisataAppState();
}

class _WisataAppState extends State<WisataApp> {
  // Disimpan di State supaya tidak dibuat ulang saat hot reload.
  final GoRouter _router = buatRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Wisata Sumatera Utara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _warnaSeed),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _warnaSeed,
          brightness: Brightness.dark,
        ),
      ),
      routerConfig: _router,
    );
  }
}

/// Kerangka navigasi: NavigationBar (sempit) atau NavigationRail (lebar).
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _pilih(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    // MediaQuery dipakai karena ini keputusan tingkat aplikasi: yang diukur
    // adalah lebar seluruh jendela, bukan ruang milik satu widget.
    final lebar = MediaQuery.sizeOf(context).width;

    if (lebar >= 840) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _pilih,
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: Text('Destinasi'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.info_outline),
                  selectedIcon: Icon(Icons.info),
                  label: Text('Tentang'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      );
    }

    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilih,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Destinasi',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Tentang',
          ),
        ],
      ),
    );
  }
}
