import 'package:flutter/material.dart';
import '../models/class_model.dart';

class ClassCard extends StatelessWidget {
  final ClassModel data;
  final VoidCallback? onTap;
  final String? menuLabel; // tulisan pilihan di menu titik tiga
  final VoidCallback? onMenuSelected; // aksi saat pilihan itu ditekan

  const ClassCard({
    super.key,
    required this.data,
    this.onTap,
    this.menuLabel,
    this.onMenuSelected,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 3,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias, // supaya gambar ikut terpotong sudut bulat
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian gambar sampul
            SizedBox(height: 70, width: double.infinity, child: _buildImage()),
            // Bagian teks + titik tiga
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.title,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(data.grade, style: textTheme.bodySmall),
                        // Hanya tampil kalau teacher tidak kosong
                        if (data.teacher != null) ...[
                          const SizedBox(height: 2),
                          Text(data.teacher!, style: textTheme.bodySmall),
                        ],
                      ],
                    ),
                  ),
                  _buildMenu(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu() {
    // Tidak ada aksi = cuma ikon biasa (belum bisa ditekan)
    if (onMenuSelected == null) {
      return const Icon(Icons.more_vert, size: 20);
    }

    return SizedBox(
      width: 28,
      height: 28,
      child: PopupMenuButton<int>(
        padding: EdgeInsets.zero,
        iconSize: 20,
        icon: const Icon(Icons.more_vert),
        tooltip: 'Opsi kelas',
        color: const Color(0xFFEEEEEE),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onSelected: (_) => onMenuSelected!(),
        itemBuilder: (context) => [
          PopupMenuItem<int>(value: 0, child: Text(menuLabel ?? '')),
        ],
      ),
    );
  }

  Widget _buildImage() {
    final path = data.imagePath;
    if (path == null) return _placeholder();
    return Image.asset(
      path,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _placeholder(), // kalau path salah
    );
  }

  Widget _placeholder() {
    return Container(
      color: const Color(0xFFE3F2FD),
      child: const Icon(Icons.image_outlined, size: 32, color: Colors.black26),
    );
  }
}
