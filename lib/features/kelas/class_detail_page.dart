import 'package:flutter/material.dart';
import 'materi_detail_page.dart';
import '../../core/data/dummy_materi.dart';
import '../../core/widgets/page_frame.dart';
import '../home/models/class_model.dart';
import 'models/materi_model.dart';
import 'widgets/materi_card.dart';
import 'widgets/members_tab.dart';
import 'widgets/tugas_tab.dart';

class ClassDetailPage extends StatelessWidget {
  final ClassModel classData;
  final List<String> breadcrumb; // jejak sampai halaman ini, dipakai di Tahap E

  const ClassDetailPage({
    super.key,
    required this.classData,
    required this.breadcrumb,
  });

  @override
  Widget build(BuildContext context) {
    final materi = dummyMateri();

    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          BackTitleRow(title: classData.title),
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorColor: Colors.black,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.black87,
            labelStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 13),
            dividerColor: Colors.transparent,
            padding: const EdgeInsets.only(left: 8),
            tabs: const [
              Tab(text: 'Materi'),
              Tab(text: 'Tugas'),
              Tab(text: 'Anggota'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildMateriList(materi),
                TugasTab(breadcrumb: breadcrumb),
                const MembersTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMateriList(List<MateriModel> materi) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      itemCount: materi.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) => MateriCard(
        data: materi[index],
        onTap: () => openPage(
          context,
          breadcrumb: [...breadcrumb, materi[index].title],
          page: MateriDetailPage(materi: materi[index]),
        ),
      ),
    );
  }
}
