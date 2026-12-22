import 'package:flutter/material.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_card.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/kelas/class_detail_screen.dart';
import 'package:path_mobile/ui/kelas/kelas_controller.dart';
import 'package:path_mobile/ui/pengajar/pengajar_controller.dart';
import 'package:path_mobile/ui/pengajar/pengajar_detail_screen.dart';

class ArsipKelasButton extends StatelessWidget {
  final KelasController? controller;
  final PengajarController? pengajarController;

  const ArsipKelasButton({super.key, this.controller, this.pengajarController})
    : assert(controller != null || pengajarController != null);

  @override
  Widget build(BuildContext context) {
    void openArchive() {
      openPage(
        context,
        breadcrumb: [controller == null ? 'Pengajar' : 'Kelas', 'Arsip'],
        routeName: 'arsip-kelas',
        page: Column(
          children: [
            const BackTitleRow(title: 'Arsip Kelas'),
            Expanded(
              child: ArsipKelasSection(
                showHeader: false,
                controller: controller,
                pengajarController: pengajarController,
              ),
            ),
          ],
        ),
      );
    }

    return IconButton(
      tooltip: 'Arsip Kelas',
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 40, height: 36),
      icon: const Icon(Icons.archive_outlined),
      onPressed: openArchive,
    );
  }
}

class ArsipKelasSection extends StatefulWidget {
  final KelasController? controller;
  final PengajarController? pengajarController;

  final bool showHeader;

  const ArsipKelasSection({
    super.key,
    this.controller,
    this.pengajarController,
    this.showHeader = true,
  }) : assert(controller != null || pengajarController != null);

  @override
  State<ArsipKelasSection> createState() => _ArsipKelasSectionState();
}

class _ArsipKelasSectionState extends State<ArsipKelasSection> {
  late final _request =
      widget.controller?.getArsipKelas() ??
      widget.pengajarController!.getArsipKelas();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final h = responsiveHorizontalInset(
          constraints.maxWidth,
          maxWidth: 960,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.showHeader)
              Padding(
                padding: EdgeInsets.fromLTRB(h, 12, h, 12),
                child: Text(
                  'Arsip Kelas',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
              ),
            Expanded(child: _buildList(h)),
          ],
        );
      },
    );
  }

  Widget _buildList(double h) {
    return FutureBuilder(
      future: _request,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final (list, error) = snapshot.data!;
        if (error != null || list == null || list.isEmpty) {
          return Center(
            child: Text(
              error ?? 'Belum ada kelas yang diarsipkan',
              style: const TextStyle(color: AppColors.secondaryText),
            ),
          );
        }
        return ListView.separated(
          padding: EdgeInsets.fromLTRB(h, 0, h, 20),
          itemCount: list.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = list[index].toClassItem();
            final trail = ['Arsip Kelas', item.title];
            return ClassCard(
              data: item,
              baseUrl:
                  widget.controller?.baseUrl ??
                  widget.pengajarController?.baseUrl,
              onTap: () => openPage(
                context,
                breadcrumb: trail,
                page: item.isGuru
                    ? PengajarDetailScreen(
                        classData: item,
                        controller: widget.pengajarController,
                        breadcrumbRoot: 'Arsip Kelas',
                      )
                    : ClassDetailScreen(
                        classData: item,
                        breadcrumb: trail,
                        controller: widget.controller,
                      ),
              ),
            );
          },
        );
      },
    );
  }
}
