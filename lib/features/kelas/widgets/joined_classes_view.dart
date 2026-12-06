import 'package:flutter/material.dart';
import '../../../core/data/class_store.dart';
import '../../../core/theme/app_button_styles.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../home/models/class_model.dart';
import '../../home/widgets/class_card.dart';

class JoinedClassesView extends StatelessWidget {
  final List<ClassModel> classes;
  final VoidCallback onJoinClass;
  final void Function(ClassModel data)
  onOpenClass; // dipanggil saat kartu ditekan

  // Kalau diisi, tampil MENGGANTIKAN baris judul bawaan
  // ("Kelas Terdaftar" + tombol Gabung Kelas). Dipakai oleh Beranda.
  final Widget? topBar;

  const JoinedClassesView({
    super.key,
    required this.classes,
    required this.onJoinClass,
    required this.onOpenClass,
    this.topBar,
  });

  // Tanya dulu. Hanya kalau jawabannya "Ya", kelas dikeluarkan dari daftar.
  Future<void> _confirmLeave(BuildContext context, ClassModel data) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Batalkan Pendaftaran',
      message: 'Apakah anda yakin ingin membatalkan pendaftaran',
    );
    if (yes) {
      ClassStore.instance.leaveClass(data);
    }
  }

  // Baris judul bawaan untuk halaman Kelas
  Widget _buildDefaultHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          Text(
            'Kelas Terdaftar',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: onJoinClass,
            icon: const Icon(Icons.add_box_outlined, size: 18),
            label: const Text('Gabung Kelas'),
            style: AppButtonStyles.softCompact,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Kalau ada topBar, pakai itu. Kalau tidak, pakai judul bawaan.
        topBar ?? _buildDefaultHeader(context),
        // Grid kartu mapel, memakai ulang ClassCard
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisExtent: 150,
            ),
            itemCount: classes.length,
            itemBuilder: (context, index) => ClassCard(
              data: classes[index],
              onTap: () => onOpenClass(classes[index]),
              menuLabel: 'Batalkan Pendaftaran',
              onMenuSelected: () => _confirmLeave(context, classes[index]),
            ),
          ),
        ),
      ],
    );
  }
}
