import 'package:flutter/material.dart';
import '../../core/utils/date_format.dart';
import '../../core/widgets/page_frame.dart';
import 'models/materi_model.dart';
import 'widgets/ai_help_section.dart';
import 'widgets/file_card.dart';

class MateriDetailPage extends StatefulWidget {
  final MateriModel materi;

  const MateriDetailPage({super.key, required this.materi});

  @override
  State<MateriDetailPage> createState() => _MateriDetailPageState();
}

class _MateriDetailPageState extends State<MateriDetailPage> {
  bool _showAi = false; // sakelar: true = bagian Bantuan AI sudah dibuka

  @override
  Widget build(BuildContext context) {
    final materi = widget.materi;
    final meta =
        '${materi.author} • ${formatTanggal(materi.postedAt)} • ${formatJam(materi.postedAt)}';

    return Column(
      children: [
        BackTitleRow(title: materi.title),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Penulis • tanggal • jam
                Text(meta, style: const TextStyle(fontSize: 10)),
                const SizedBox(height: 12),
                // Deskripsi materi
                Text(materi.description, style: const TextStyle(fontSize: 11)),
                const SizedBox(height: 16),
                // Kartu file lampiran
                FileCard(
                  fileName: materi.fileName,
                  fileType: materi.fileType,
                  onTap: () {}, // TODO: buka file PDF
                ),
                const SizedBox(height: 16),
                // Tombol Bantuan AI, atau bagian Bantuan AI kalau sudah dibuka
                if (_showAi) const AiHelpSection() else _buildAiButton(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAiButton() {
    return ElevatedButton(
      onPressed: () => setState(() => _showAi = true),
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.fromLTRB(22, 12, 14, 12),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Bantuan AI', style: TextStyle(fontSize: 12)),
          SizedBox(width: 8),
          Icon(Icons.chevron_right, size: 20),
        ],
      ),
    );
  }
}