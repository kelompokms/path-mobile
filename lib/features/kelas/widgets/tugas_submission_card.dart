import 'package:flutter/material.dart';
import '../../../core/data/tugas_store.dart';
import '../../../core/theme/app_button_styles.dart';
import '../models/lampiran_model.dart';
import '../models/tugas_model.dart';
import 'add_link_dialog.dart';
import 'file_card.dart';

/// Kartu "Tugas" di halaman detail tugas: status, lampiran, dan tombol-tombol.
class TugasSubmissionCard extends StatefulWidget {
  final TugasModel tugas;

  const TugasSubmissionCard({super.key, required this.tugas});

  @override
  State<TugasSubmissionCard> createState() => _TugasSubmissionCardState();
}

class _TugasSubmissionCardState extends State<TugasSubmissionCard> {
  bool _composing = false; // sakelar: true = sedang menyusun lampiran
  final List<LampiranModel> _drafts = []; // lampiran yang belum diserahkan
  int _fileCounter = 0; // untuk memberi nama file pura-pura

  TugasModel get _tugas => widget.tugas;

  // Tambah link: buka dialog, tunggu jawabannya
  Future<void> _addLink() async {
    final link = await showAddLinkDialog(context);
    if (link == null || !mounted) return;
    setState(() {
      _drafts.add(
        LampiranModel(type: LampiranType.link, name: 'Link', detail: link),
      );
    });
  }

  // Tambah file. PURA-PURA dulu: nanti diganti pemilih file sungguhan.
  void _addFile() {
    setState(() {
      _fileCounter++;
      _drafts.add(
        LampiranModel(
          type: LampiranType.file,
          name: 'Jawaban Praktikum $_fileCounter',
          detail: 'PDF',
        ),
      );
    });
  }

  void _removeDraft(LampiranModel item) {
    setState(() => _drafts.remove(item));
  }

  void _submit() {
    TugasStore.instance.submit(_tugas.id, List.of(_drafts));
    setState(() {
      _drafts.clear();
      _composing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.zero,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul "Tugas" + status (status disembunyikan saat menyusun)
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Tugas',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                if (!_composing)
                  Text(
                    _tugas.status.label,
                    style: const TextStyle(fontSize: 11, color: Colors.black54),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // Lampiran yang sudah diserahkan (tanpa tombol ✕)
            for (final item in _tugas.lampiran) ...[
              _buildAttachment(item),
              const SizedBox(height: 10),
            ],
            if (_composing) ..._buildComposeSection() else ..._buildViewSection(),
          ],
        ),
      ),
    );
  }

  // MODE MELIHAT: tombol Tambah, dan Tandai Sebagai Selesai kalau masih Ditugaskan
  List<Widget> _buildViewSection() {
    return [
      SizedBox(
        width: double.infinity,
        child: _softButton(
          Icons.add_box_outlined,
          'Tambah',
          () => setState(() => _composing = true),
        ),
      ),
      if (_tugas.status == TugasStatus.ditugaskan) ...[
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: _blueButton(
            'Tandai Sebagai Selesai',
            () => TugasStore.instance
                .updateStatus(_tugas.id, TugasStatus.ditandaiSelesai),
          ),
        ),
      ],
    ];
  }

  // MODE MENYUSUN: draf (dengan ✕), tombol File dan Link, lalu Serahkan
  List<Widget> _buildComposeSection() {
    return [
      for (final draft in _drafts) ...[
        _buildAttachment(draft, onRemove: () => _removeDraft(draft)),
        const SizedBox(height: 10),
      ],
      Row(
        children: [
          Expanded(
            child: _softButton(Icons.description_outlined, 'File', _addFile),
          ),
          const SizedBox(width: 12),
          Expanded(child: _softButton(Icons.link, 'Link', _addLink)),
        ],
      ),
      // Tombol Serahkan baru muncul kalau sudah ada minimal satu draf
      if (_drafts.isNotEmpty) ...[
        const SizedBox(height: 10),
        SizedBox(width: double.infinity, child: _blueButton('Serahkan', _submit)),
      ],
    ];
  }

  // Satu lampiran: kartu, ditambah tombol ✕ di kanan kalau boleh dihapus
  Widget _buildAttachment(LampiranModel item, {VoidCallback? onRemove}) {
    final card = FileCard(
      fileName: item.name,
      fileType: item.detail,
      icon: item.type == LampiranType.link
          ? Icons.link
          : Icons.description_outlined,
    );

    if (onRemove == null) return card;

    return Row(
      children: [
        Expanded(child: card),
        IconButton(onPressed: onRemove, icon: const Icon(Icons.close)),
      ],
    );
  }

  // Tombol putih berbayang dengan ikon
  Widget _softButton(IconData icon, String label, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      style: AppButtonStyles.softCompact,
    );
  }

  // Tombol biru lebar
  Widget _blueButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }
}