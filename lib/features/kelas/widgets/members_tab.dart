import 'package:flutter/material.dart';
import '../../../core/data/dummy_members.dart';

class MembersTab extends StatelessWidget {
  const MembersTab({super.key});

  @override
  Widget build(BuildContext context) {
    final teachers = dummyTeachers();
    final students = dummyStudents();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        _MemberSectionCard(title: 'Pengajar', names: teachers),
        const SizedBox(height: 20),
        _MemberSectionCard(title: 'Teman Sekelas', names: students),
      ],
    );
  }
}

/// Satu kartu: judul + jumlah orang di atas, daftar nama di bawahnya.
class _MemberSectionCard extends StatelessWidget {
  final String title;
  final List<String> names;

  const _MemberSectionCard({required this.title, required this.names});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.zero,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Baris judul: "Pengajar" di kiri, "3 Orang" di kanan
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${names.length} Orang',
                  style: const TextStyle(fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Divider(height: 1, thickness: 1, color: Colors.black87),
            // Satu baris per nama, masing-masing dengan garis tipis di bawahnya
            for (final name in names) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(name, style: const TextStyle(fontSize: 11)),
              ),
              const Divider(height: 1, thickness: 1, color: Colors.black12),
            ],
          ],
        ),
      ),
    );
  }
}