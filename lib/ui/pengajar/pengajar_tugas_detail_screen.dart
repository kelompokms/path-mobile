import 'package:flutter/material.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_card.dart';
import 'package:path_mobile/ui/core/class_header.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/post_card.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/pengajar/pengajar_controller.dart';
import 'package:path_mobile/ui/pengajar/pengajar_items.dart';
import 'package:path_mobile/ui/pengajar/pengumpulan_penilaian_screen.dart';
import 'package:path_mobile/ui/pengajar/tugas_form_screen.dart';

class PengajarTugasDetailScreen extends StatefulWidget {
  final ClassItem classData;
  final TugasPengajar tugas;
  final bool isGuru;
  final PengajarController? controller;
  final String? baseUrl;
  final Future<bool> Function(TugasPengajar draft)? onEdited;
  final Future<bool> Function()? onDelete;

  const PengajarTugasDetailScreen({
    super.key,
    required this.classData,
    required this.tugas,
    this.isGuru = true,
    this.controller,
    this.baseUrl,
    this.onEdited,
    this.onDelete,
  });

  @override
  State<PengajarTugasDetailScreen> createState() =>
      _PengajarTugasDetailScreenState();
}

class _PengajarTugasDetailScreenState extends State<PengajarTugasDetailScreen> {
  Future<void> _handleEdit() async {
    final onEdited = widget.onEdited;
    if (onEdited == null) return;
    final saved = await openPage<bool>(
      context,
      breadcrumb: [
        'Pengajar',
        widget.classData.title,
        'Tugas',
        'Edit Tugas',
      ],
      page: TugasFormScreen(
        classData: widget.classData,
        existing: widget.tugas,
        controller: widget.controller,
        onSaved: onEdited,
      ),
    );
    if (saved == true && mounted) {
      setState(() {});
    }
  }

  Future<void> _handleDelete() async {
    final onDelete = widget.onDelete;
    if (onDelete == null) return;
    final deleted = await onDelete();
    if (deleted && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final classData = widget.classData;
    final tugas = widget.tugas;
    final isGuru = widget.isGuru;
    final baseUrl = widget.baseUrl;

    return LayoutBuilder(
      builder: (context, constraints) {
        final h = responsiveHorizontalInset(
          constraints.maxWidth,
          maxWidth: 800,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: alignedBackTitlePadding(h),
              child: Row(
                children: [
                  const Expanded(child: BackTitleRow(title: 'Detail Tugas')),
                  if (isGuru && widget.onEdited != null)
                    IconButton(
                      tooltip: 'Edit tugas',
                      onPressed: _handleEdit,
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: AppColors.text,
                      ),
                    ),
                  if (isGuru && widget.onDelete != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: IconButton(
                        tooltip: 'Hapus tugas',
                        onPressed: _handleDelete,
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.red.shade600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(h, 6, h, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MaterialDetailHeader(
                      categoryLabel: 'Tugas',
                      categoryIcon: Icons.assignment_outlined,
                      accentColor: AppColors.color1,
                      title: tugas.title,
                      secondaryBadge: '${tugas.points} poin',
                      metaItems: [
                        DetailHeaderMeta(
                          icon: Icons.person_outline_rounded,
                          label:
                              'Pengajar • ${formatTanggal(tugas.postedAt)} • ${formatJam(tugas.postedAt)}',
                        ),
                        DetailHeaderMeta(
                          icon: Icons.event_available_outlined,
                          label: tugas.dueDate == null
                              ? 'Tanpa tenggat'
                              : 'Tenggat: ${formatTanggal(tugas.dueDate!)}',
                          color: tugas.dueDate != null ? AppColors.color3 : null,
                        ),
                      ],
                    ),
                    if (tugas.description.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        tugas.description,
                        style: const TextStyle(
<<<<<<< HEAD
                          fontSize: 16,
=======
                          fontSize: 15,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          height: 1.55,
                          color: AppColors.text,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    for (final item in tugas.lampiran) ...[
                      FileCard.fromItem(item, baseUrl: baseUrl),
                      const SizedBox(height: 12),
                    ],
                    if (isGuru) ...[
                      const SizedBox(height: 6),
                      const Text(
                        'AI bisa membantu guru dalam mengecek jawaban siswa',
                        style: TextStyle(
<<<<<<< HEAD
                          fontSize: 14.5,
=======
                          fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          color: AppColors.secondaryText,
                        ),
                      ),
                      const SizedBox(height: 10),
                      FilledButton.icon(
                        onPressed: () => openPage(
                          context,
                          breadcrumb: [
                            'Pengajar',
                            classData.title,
                            tugas.title,
                            'Pengumpulan & Penilaian',
                          ],
                          page: PengumpulanPenilaianScreen(
                            classData: classData,
                            tugas: tugas,
                            postinganId: tugas.id,
                            tugasTitle: tugas.title,
                            controller: widget.controller,
                            baseUrl: baseUrl,
                          ),
                          routeName: 'pengumpulan-penilaian',
                        ),
                        icon: const Icon(
                          Icons.assignment_turned_in_outlined,
                          size: 18,
                        ),
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppTheme.cardRadius,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        label: const Text('Pengumpulan & Penilaian'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
