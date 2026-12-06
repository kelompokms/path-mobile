import 'package:flutter/material.dart';
import '../../core/data/tugas_store.dart';
import '../../core/utils/date_format.dart';
import '../../core/widgets/page_frame.dart';
import 'models/tugas_model.dart';
import 'widgets/post_card.dart';
import 'widgets/tugas_submission_card.dart';

class TugasDetailPage extends StatelessWidget {
  final String tugasId;

  const TugasDetailPage({super.key, required this.tugasId});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: TugasStore.instance,
      builder: (context, _) {
        final tugas = TugasStore.instance.byId(tugasId);

        // Pengaman: kalau tugasnya tidak ada (misalnya sudah dihapus)
        if (tugas == null) {
          return const Column(
            children: [
              BackTitleRow(title: 'Tugas'),
              Expanded(child: Center(child: Text('Tugas tidak ditemukan'))),
            ],
          );
        }

        final meta =
            '${tugas.author} • ${formatTanggal(tugas.postedAt)} • ${formatJam(tugas.postedAt)}';

        return Column(
          children: [
            BackTitleRow(title: tugas.title),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(meta, style: const TextStyle(fontSize: 10)),
                    const SizedBox(height: 8),
                    _buildPointsRow(tugas),
                    const SizedBox(height: 14),
                    _buildScoreRow(tugas),
                    const SizedBox(height: 16),
                    Text(
                      tugas.description,
                      style: const TextStyle(fontSize: 11),
                    ),
                    const SizedBox(height: 16),
                    // Kartu tugas yang sama dengan di daftar, tapi tanpa aksi
                    PostCard(
                      icon: Icons.list_alt_outlined,
                      label: 'Tugas Baru:',
                      title: tugas.title,
                      date: tugas.postedAt,
                    ),
                    const SizedBox(height: 16),
                    TugasSubmissionCard(tugas: tugas),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // "100 poin | Tenggat: 22 September 2026"
  Widget _buildPointsRow(TugasModel tugas) {
    return Row(
      children: [
        Text('${tugas.points} poin', style: const TextStyle(fontSize: 10)),
        Container(
          width: 1,
          height: 10,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          color: Colors.black87,
        ),
        Text(
          'Tenggat: ${formatTanggal(tugas.dueDate)}',
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  // "Nilai   .../100"  (belum dinilai, jadi titik-titik)
  Widget _buildScoreRow(TugasModel tugas) {
    return Row(
      children: [
        const Text(
          'Nilai',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 28),
        Text('.../${tugas.points}', style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}