import 'package:flutter/material.dart';
import '../../../core/data/tugas_store.dart';
import '../../../core/widgets/page_frame.dart';
import '../models/tugas_model.dart';
import '../tugas_detail_page.dart';
import 'post_card.dart';

class TugasTab extends StatelessWidget {
  final List<String> breadcrumb; // jejak sampai halaman detail kelas ini

  const TugasTab({super.key, required this.breadcrumb});

  @override
  Widget build(BuildContext context) {
    // Pasang telinga ke papan tugas: kalau ada perubahan, daftar digambar ulang
    return ListenableBuilder(
      listenable: TugasStore.instance,
      builder: (context, _) {
        final all = TugasStore.instance.items;

        if (all.isEmpty) {
          return const Center(child: Text('Belum ada tugas'));
        }

        final assigned = all.where((t) => !t.isMissing).toList();
        final missing = all.where((t) => t.isMissing).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            if (assigned.isNotEmpty)
              ..._buildSection(context, 'Assigned', assigned),
            if (assigned.isNotEmpty && missing.isNotEmpty)
              const SizedBox(height: 14),
            if (missing.isNotEmpty)
              ..._buildSection(context, 'Missing', missing),
          ],
        );
      },
    );
  }

  // Satu bagian: judul bergaris bawah + kartu-kartu tugasnya
  List<Widget> _buildSection(
    BuildContext context,
    String title,
    List<TugasModel> items,
  ) {
    return [
      Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          decoration: TextDecoration.underline,
        ),
      ),
      const SizedBox(height: 12),
      for (final tugas in items) ...[
        PostCard(
          icon: Icons.list_alt_outlined,
          label: 'Tugas Baru:',
          title: tugas.title,
          date: tugas.postedAt,
          onTap: () => openPage(
            context,
            breadcrumb: [...breadcrumb, tugas.title],
            page: TugasDetailPage(tugasId: tugas.id),
          ),
        ),
        const SizedBox(height: 10),
      ],
    ];
  }
}