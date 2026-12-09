import 'package:flutter/widgets.dart' show Size;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_06_4243550005/data.dart';
import 'package:pm_tugas_06_4243550005/halaman_detail.dart';
import 'package:pm_tugas_06_4243550005/main.dart';

void main() {
  testWidgets('Membuka detail destinasi dari daftar', (tester) async {
    await tester.pumpWidget(const WisataApp());
    expect(find.text('Danau Toba'), findsOneWidget);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();

    expect(find.text(daftarDestinasi.first.deskripsi), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('ID tidak dikenal menampilkan halaman tidak ditemukan',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: HalamanDetail(destinasi: null)),
    );
    expect(find.text('Destinasi tidak ditemukan'), findsOneWidget);
  });

  // Satu pengujian per ukuran layar. Overflow layout otomatis membuat tes gagal.
  for (final ukuran in const [Size(360, 640), Size(800, 1000), Size(1280, 800)]) {
    testWidgets('Tanpa overflow pada lebar ${ukuran.width.toInt()}',
        (tester) async {
      tester.view.physicalSize = ukuran;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const WisataApp());
      await tester.pumpAndSettle();

      // Navigasi berganti sesuai lebar layar.
      if (ukuran.width >= 840) {
        expect(find.byType(NavigationRail), findsOneWidget);
      } else {
        expect(find.byType(NavigationBar), findsOneWidget);
      }

      // Periksa tab Tentang, kembali ke Destinasi, lalu buka detail.
      await tester.tap(find.text('Tentang'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Destinasi'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Danau Toba'));
      await tester.pumpAndSettle();
      expect(find.byType(BackButton), findsOneWidget);
    });
  }
}
