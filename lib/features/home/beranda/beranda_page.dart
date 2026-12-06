import 'package:flutter/material.dart';
import '../../kelas/widgets/registered_classes_view.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  int _selectedTab = 0; // 0 = Terdaftar, 1 = Pengajar

  @override
  Widget build(BuildContext context) {
    // Tab Pengajar: tampilan sementara sampai desain pengajar tersedia
    if (_selectedTab == 1) {
      return Column(
        children: [
          _buildHeader(),
          const Expanded(
            child: Center(child: Text('Belum ada kelas yang Anda ajar')),
          ),
        ],
      );
    }

    // Tab Terdaftar: daftar kelas yang sama dengan halaman Kelas,
    // tapi kepalanya diganti: judul + dua tombol tab (tanpa tombol Gabung Kelas)
    return RegisteredClassesView(
      breadcrumbRoot: 'Beranda',
      emptyMessage: 'Anda belum memiliki kelas atau bergabung ke kelas manapun',
      emptyHint: 'Gabung Kelas atau Tambah Kelas',
      onAddClass: () {}, // TODO: tunggu desain Tambah Kelas (pengajar)
      listTopBar: _buildHeader(),
    );
  }

  // Kepala Beranda: judul (berganti sesuai tab) + dua tombol tab
  Widget _buildHeader() {
    final textTheme = Theme.of(context).textTheme;
    final title = _selectedTab == 0 ? 'Kelas Terdaftar' : 'Pengajar';

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildTabButton('Terdaftar', 0),
              const SizedBox(width: 12),
              _buildTabButton('Pengajar', 1),
            ],
          ),
        ],
      ),
    );
  }

  // Sesuai desain: tab yang SEDANG dibuka berwarna putih (Outlined),
  // tab tujuan berwarna biru (Filled). Kalau ternyata terbalik,
  // tukar OutlinedButton dan FilledButton di bawah ini.
  Widget _buildTabButton(String label, int index) {
    final isCurrent = _selectedTab == index;
    void onPressed() => setState(() => _selectedTab = index);

    return SizedBox(
      width: 110,
      child: isCurrent
          ? OutlinedButton(onPressed: onPressed, child: Text(label))
          : FilledButton(onPressed: onPressed, child: Text(label)),
    );
  }
}
