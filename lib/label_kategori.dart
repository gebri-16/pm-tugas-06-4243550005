import 'package:material_ui/material_ui.dart';

/// Label kecil kategori. Dipakai di atas gambar (di dalam Stack).
class LabelKategori extends StatelessWidget {
  const LabelKategori(this.kategori, {super.key});

  final String kategori;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: skema.secondaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        kategori,
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(color: skema.onSecondaryContainer),
      ),
    );
  }
}
