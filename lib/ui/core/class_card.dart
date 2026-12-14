import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_banner_widgets.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/utils/class_banner_helper.dart';

class ClassItem {
  final String title;
  final String description;
  final String grade;
  final String? teacher;
  final int? coverIndex;
  final String code;
  final bool isGuru;
  final String? banner;

  const ClassItem({
    required this.title,
    this.description = '',
    required this.grade,
    this.teacher,
    this.coverIndex,
    this.code = 'ABC123',
    this.isGuru = false,
    this.banner,
  });

  ClassItem copyWith({
    String? title,
    String? description,
    String? grade,
    String? teacher,
    int? coverIndex,
    String? code,
    bool? isGuru,
    String? banner,
  }) {
    return ClassItem(
      title: title ?? this.title,
      description: description ?? this.description,
      grade: grade ?? this.grade,
      teacher: teacher ?? this.teacher,
      coverIndex: coverIndex ?? this.coverIndex,
      code: code ?? this.code,
      isGuru: isGuru ?? this.isGuru,
      banner: banner ?? this.banner,
    );
  }

  String get inviteLink => 'https://path.app/join/$code';
}

class ClassCard extends StatelessWidget {
  final ClassItem data;
  final VoidCallback? onTap;
  final String? menuLabel;
  final VoidCallback? onMenuSelected;
  final List<({String label, VoidCallback onSelected})>? menuItems;
  final String? baseUrl;

  const ClassCard({
    super.key,
    required this.data,
    this.onTap,
    this.menuLabel,
    this.onMenuSelected,
    this.menuItems,
    this.baseUrl,
  });

  Widget _buildBanner() {
    return ClassBannerView(
      banner: data.banner,
      kodeKelas: data.code,
      fallbackIndex: data.coverIndex,
      baseUrl: baseUrl,
      overlay: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.04),
              Colors.black.withValues(alpha: 0.28),
            ],
          ),
        ),
      ),
    );
  }

  Widget? _buildMenuButton() {
    final hasMenu =
        (menuItems != null && menuItems!.isNotEmpty) || onMenuSelected != null;
    if (!hasMenu) return null;
    return SizedBox(
      width: 34,
      height: 34,
      child: PopupMenuButton<int>(
        padding: EdgeInsets.zero,
        iconSize: 22,
        icon: const Icon(Icons.more_vert, color: AppColors.text),
        tooltip: 'Opsi kelas',
        elevation: AppTheme.cardElevation,
        shadowColor: AppTheme.shadowColor,
        color: AppColors.background,
        surfaceTintColor: Colors.transparent,
        shape: AppTheme.cardShape(),
        onSelected: (index) {
          if (menuItems != null && menuItems!.isNotEmpty) {
            menuItems![index].onSelected();
          } else {
            onMenuSelected?.call();
          }
        },
        itemBuilder: (_) {
          if (menuItems != null && menuItems!.isNotEmpty) {
            return [
              for (var i = 0; i < menuItems!.length; i++)
                PopupMenuItem<int>(
                  value: i,
                  child: Text(menuItems![i].label),
                ),
            ];
          }
          return [
            PopupMenuItem<int>(value: 0, child: Text(menuLabel ?? '')),
          ];
        },
      ),
    );
  }

  Widget _buildDetails(BuildContext context) {
    final menuButton = _buildMenuButton();
    final hasTeacher = data.teacher != null && data.teacher!.trim().isNotEmpty;
    final hasDesc = data.description.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  data.title,
                  style: const TextStyle(
<<<<<<< HEAD
                    fontSize: 19,
=======
                    fontSize: 17,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                    height: 1.25,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (menuButton != null) ...[
                const SizedBox(width: 4),
                menuButton,
              ],
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (data.grade.trim().isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: Text(
                    data.grade,
                    style: const TextStyle(
<<<<<<< HEAD
                      fontSize: 14,
=======
                      fontSize: 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
                    ),
                  ),
                ),
              if (data.code.trim().isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.color1.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Kode: ${data.code}',
                    style: const TextStyle(
<<<<<<< HEAD
                      fontSize: 14,
=======
                      fontSize: 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      fontWeight: FontWeight.w600,
                      color: AppColors.color3,
                    ),
                  ),
                ),
            ],
          ),
          if (hasTeacher) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  size: 17,
                  color: AppColors.secondaryText,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    data.teacher!,
                    style: const TextStyle(
<<<<<<< HEAD
                      fontSize: 15.5,
=======
                      fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      fontWeight: FontWeight.w500,
                      color: AppColors.text,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
          if (hasDesc) ...[
            const SizedBox(height: 6),
            Text(
              data.description,
              style: const TextStyle(
<<<<<<< HEAD
                fontSize: 14.5,
=======
                fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                height: 1.4,
                color: AppColors.secondaryText,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: AppTheme.cardElevation,
        shadowColor: AppTheme.shadowColor,
        margin: EdgeInsets.zero,
        color: AppColors.card,
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: AppTheme.cardShape(),
        child: InkWell(
          onTap: onTap,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isHorizontal = constraints.maxWidth >= 560;
              if (isHorizontal) {
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: 190,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 128),
                          child: _buildBanner(),
                        ),
                      ),
                      Expanded(child: _buildDetails(context)),
                    ],
                  ),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 92,
                    width: double.infinity,
                    child: _buildBanner(),
                  ),
                  _buildDetails(context),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class EmptyClassView extends StatelessWidget {
  final String message;
  final String? hint;
  final VoidCallback? onJoinClass;
  final VoidCallback? onAddClass;
  final String joinLabel;

  const EmptyClassView({
    super.key,
    required this.message,
    this.hint,
    this.onJoinClass,
    this.onAddClass,
    this.joinLabel = 'Gabung Kelas',
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Card(
              elevation: AppTheme.cardElevation,
              shadowColor: AppTheme.shadowColor,
              color: AppColors.card,
              surfaceTintColor: Colors.transparent,
              shape: AppTheme.cardShape(),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 160,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.color1.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(
                          AppTheme.cardRadius,
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.school_outlined,
                          size: 72,
                          color: AppColors.color1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                    if (hint != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        hint!,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.text,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (onJoinClass != null) ...[
              const SizedBox(height: 24),
              SizedBox(
                width: 220,
                child: FilledButton(
                  onPressed: onJoinClass,
                  child: Text(joinLabel),
                ),
              ),
            ],
            if (onAddClass != null) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: 220,
                child: OutlinedButton(
                  onPressed: onAddClass,
                  child: const Text('Tambah Kelas'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class JoinClassForm extends StatefulWidget {
  final VoidCallback onCancel;
  final FutureOr<void> Function(String) onJoined;

  const JoinClassForm({
    super.key,
    required this.onCancel,
    required this.onJoined,
  });

  @override
  State<JoinClassForm> createState() => _JoinClassFormState();
}

class _JoinClassFormState extends State<JoinClassForm> {
  final _codeController = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final code = _codeController.text.trim().toUpperCase();
    if (!RegExp(r'^[a-zA-Z0-9]{5,8}$').hasMatch(code)) {
      showInfoDialog(
        context,
        title: 'Terjadi error',
        message:
            'Tidak dapat bergabung ke kelas ini. Periksa kode dan akun, lalu coba lagi.',
      );
      return;
    }
    setState(() => _submitting = true);
    try {
      await widget.onJoined(code);
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final hPad = constraints.maxWidth < 360 ? 16.0 : 24.0;
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Gabung ke kelas',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.text,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: AppTheme.cardElevation,
                shadowColor: AppTheme.shadowColor,
                color: AppColors.card,
                surfaceTintColor: Colors.transparent,
                shape: AppTheme.cardShape(),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kode Kelas',
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Mintalah kode kelas kepada pengajar, lalu masukkan kode di sini',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.secondaryText,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _codeController,
                        enabled: !_submitting,
                        onChanged: (_) => setState(() {}),
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) {
                          if (_codeController.text.isNotEmpty && !_submitting) {
                            _submit();
                          }
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9]'),
                          ),
                          LengthLimitingTextInputFormatter(8),
                        ],
                        decoration: const InputDecoration(
                          hintText: 'Kode Kelas',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Untuk login menggunakan kode kelas',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '1. Gunakan akun yang diberi otorisasi',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              Text(
                '2. Gunakan kode kelas yang terdiri dari 5-8 huruf atau angka, tanpa spasi atau simbol',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    TextButton(
                      onPressed: _submitting ? null : widget.onCancel,
                      child: const Text('Batal'),
                    ),
                    FilledButton(
                      onPressed:
                          (_codeController.text.isNotEmpty && !_submitting)
                          ? _submit
                          : null,
                      child: _submitting
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Gabung Kelas'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Future<({String nama, String deskripsi, String? banner})?> showEditKelasDialog(
  BuildContext context, {
  required String initialNama,
  required String initialDeskripsi,
  String? initialBanner,
}) {
  return showDialog<({String nama, String deskripsi, String? banner})>(
    context: context,
    builder: (_) => _EditKelasDialog(
      initialNama: initialNama,
      initialDeskripsi: initialDeskripsi,
      initialBanner: initialBanner,
    ),
  );
}

class _EditKelasDialog extends StatefulWidget {
  final String initialNama;
  final String initialDeskripsi;
  final String? initialBanner;

  const _EditKelasDialog({
    required this.initialNama,
    required this.initialDeskripsi,
    this.initialBanner,
  });

  @override
  State<_EditKelasDialog> createState() => _EditKelasDialogState();
}

class _EditKelasDialogState extends State<_EditKelasDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _descController;
  String? _banner;

  bool get _canSave => _nameController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialNama);
    _descController = TextEditingController(text: widget.initialDeskripsi);
    _banner = widget.initialBanner;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_canSave) return;
    Navigator.pop(context, (
      nama: _nameController.text.trim(),
      deskripsi: _descController.text.trim(),
      banner: _banner,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: AppTheme.cardElevation,
      shadowColor: AppTheme.shadowColor,
      shape: AppTheme.cardShape(radius: AppTheme.dialogRadius),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Edit Kelas',
                style: TextStyle(
<<<<<<< HEAD
                  fontSize: 22,
=======
                  fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Nama Kelas',
                style: TextStyle(
<<<<<<< HEAD
                  fontSize: 14.5,
=======
                  fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondaryText,
                ),
              ),
              TextField(
                controller: _nameController,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                style: const TextStyle(fontSize: 17.5, color: AppColors.text),
                decoration: InputDecoration(
                  hintText: 'Masukkan nama kelas',
                  errorText: _canSave ? null : 'Nama kelas wajib diisi',
                  isDense: true,
                  border: const UnderlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Deskripsi Kelas',
                style: TextStyle(
<<<<<<< HEAD
                  fontSize: 14.5,
=======
                  fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w500,
                  color: AppColors.secondaryText,
                ),
              ),
              TextField(
                controller: _descController,
                minLines: 3,
                maxLines: 5,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
<<<<<<< HEAD
                style: const TextStyle(fontSize: 15.5, color: AppColors.text),
=======
                style: const TextStyle(fontSize: 14.5, color: AppColors.text),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                decoration: const InputDecoration(
                  hintText: 'Tambahkan deskripsi kelas (opsional)',
                  isDense: true,
                  border: InputBorder.none,
                ),
              ),
              const Divider(color: AppColors.text, height: 1),
              if (_banner != null) ...[
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    const Text(
                      'Banner Kelas',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondaryText,
                      ),
                    ),
                    TextButton.icon(
                      key: const Key('edit_kelas_random_banner_button'),
                      onPressed: () {
                        setState(() {
                          _banner = ClassBannerManager.instance
                              .pickRandomDefaultBanner(excludeBanner: _banner);
                        });
                      },
                      icon: const Icon(Icons.shuffle_rounded, size: 15),
                      label: const Text('Acak', style: TextStyle(fontSize: 13.5)),
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (var i = 0; i < classBannerPresets.length; i++) ...[
                        if (i > 0) const SizedBox(width: 6),
                        InkWell(
                          key: Key(
                            'edit_kelas_banner_option_${classBannerPresets[i].id}',
                          ),
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => setState(
                            () => _banner = classBannerPresets[i].assetPath,
                          ),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  classBannerPresets[i].primaryColor,
                                  classBannerPresets[i].secondaryColor,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _banner == classBannerPresets[i].assetPath
                                    ? AppColors.text
                                    : Colors.transparent,
                                width: _banner == classBannerPresets[i].assetPath
                                    ? 2.2
                                    : 1,
                              ),
                            ),
                            child: Icon(
                              classBannerPresets[i].icon,
                              size: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 6),
              ],
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.text,
                      ),
                      child: const Text(
                        'Batal',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    TextButton(
                      onPressed: _canSave ? _submit : null,
                      child: const Text('Simpan'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
