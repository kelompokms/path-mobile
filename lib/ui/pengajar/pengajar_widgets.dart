import 'package:flutter/material.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/class_card.dart';
import 'package:path_mobile/ui/core/post_card.dart';
import 'package:path_mobile/ui/pengajar/pengajar_items.dart';

<<<<<<< HEAD
Future<void> showClassCodeDialog(BuildContext context, ClassItem classData) {
  return showDialog<void>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: AppTheme.cardElevation,
      shadowColor: AppTheme.shadowColor,
      shape: AppTheme.cardShape(radius: AppTheme.dialogRadius),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 14, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Kode kelas',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text,
=======
class ClassCodeCard extends StatelessWidget {
  final ClassItem classData;
  final Widget? trailingAction;

  const ClassCodeCard({
    super.key,
    required this.classData,
    this.trailingAction,
  });

  void _showBigCode(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: AppTheme.cardElevation,
        shadowColor: AppTheme.shadowColor,
        shape: AppTheme.cardShape(radius: AppTheme.dialogRadius),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 10, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Kode kelas',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: AppColors.text),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    classData.code,
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 3,
                      color: AppColors.color3,
                    ),
                  ),
                ),
<<<<<<< HEAD
              ),
              const SizedBox(height: 10),
              Text(
                classData.title,
                style: const TextStyle(
                  fontSize: 15.5,
                  color: AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilledButton.icon(
                    onPressed: () => copyPengajarText(
                      context,
                      classData.code,
                      'Kode kelas disalin',
=======
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      classData.code,
                      style: const TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 3,
                        color: AppColors.color3,
                      ),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                    ),
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    label: const Text('Salin Kode'),
                  ),
<<<<<<< HEAD
                  OutlinedButton.icon(
                    onPressed: () => copyPengajarText(
                      context,
                      classData.inviteLink,
                      'Link undangan kelas disalin',
                    ),
                    icon: const Icon(Icons.link_rounded, size: 18),
                    label: const Text('Salin Link Undangan'),
=======
                ),
                const SizedBox(height: 10),
                Text(
                  classData.title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.secondaryText,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class ClassCodeCard extends StatelessWidget {
  final ClassItem classData;
  final Widget? trailingAction;

  const ClassCodeCard({
    super.key,
    required this.classData,
    this.trailingAction,
  });

  void _showBigCode(BuildContext context) {
    showClassCodeDialog(context, classData);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.color1.withValues(alpha: 0.24)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 10,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.color1.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.key_rounded,
                  size: 20,
                  color: AppColors.color1,
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Kode kelas',
                      style: TextStyle(
<<<<<<< HEAD
                        fontSize: 14,
=======
                        fontSize: 12.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              classData.code,
                              style: const TextStyle(
<<<<<<< HEAD
                                fontSize: 24,
=======
                                fontSize: 22,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                color: AppColors.color3,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          tooltip: 'Salin kode kelas',
                          onPressed: () => copyPengajarText(
                            context,
                            classData.code,
                            'Kode kelas disalin',
                          ),
                          icon: const Icon(
                            Icons.copy_rounded,
                            size: 18,
                            color: AppColors.color1,
                          ),
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Perbesar kode kelas',
                          onPressed: () => _showBigCode(context),
                          icon: const Icon(
                            Icons.open_in_full_rounded,
                            size: 18,
                            color: AppColors.text,
                          ),
                          padding: EdgeInsets.zero,
                          visualDensity: VisualDensity.compact,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                        SizedBox(
                          width: 30,
                          height: 30,
                          child: PopupMenuButton<int>(
                            padding: EdgeInsets.zero,
                            iconSize: 18,
                            icon: const Icon(
                              Icons.more_vert,
                              color: AppColors.text,
                            ),
                            tooltip: 'Opsi kode kelas',
                            elevation: AppTheme.cardElevation,
                            shadowColor: AppTheme.shadowColor,
                            color: AppColors.background,
                            surfaceTintColor: Colors.transparent,
                            shape: AppTheme.cardShape(),
                            onSelected: (i) {
                              if (i == 0) {
                                copyPengajarText(
                                  context,
                                  classData.inviteLink,
                                  'Link undangan kelas disalin',
                                );
                              } else {
                                copyPengajarText(
                                  context,
                                  classData.code,
                                  'Kode kelas disalin',
                                );
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 0,
                                child: Text('Salin link undangan kelas'),
                              ),
                              PopupMenuItem(
                                value: 1,
                                child: Text('Menyalin kode kelas'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          ?trailingAction,
        ],
      ),
    );
  }
}

class EditPostinganDialog extends StatefulWidget {
  final String headerTitle;
  final String initialTitle;
  final String initialDescription;
  final List<LampiranItem> initialLampiran;
  final UploadLampiranFiles? onUploadFiles;
  final String? baseUrl;
  final String titleHint;
  final String descHint;

  const EditPostinganDialog({
    super.key,
    required this.headerTitle,
    required this.initialTitle,
    required this.initialDescription,
    this.initialLampiran = const [],
    this.onUploadFiles,
    this.baseUrl,
    required this.titleHint,
    required this.descHint,
  });

  @override
  State<EditPostinganDialog> createState() => _EditPostinganDialogState();
}

class _EditPostinganDialogState extends State<EditPostinganDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late List<LampiranItem> _lampiran;
  bool _isUploading = false;

  bool get _hasTitle => _titleCtrl.text.trim().isNotEmpty;
  bool get _canSave => _hasTitle && !_isUploading;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.initialTitle);
    _descCtrl = TextEditingController(text: widget.initialDescription);
    _lampiran = List<LampiranItem>.from(widget.initialLampiran);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_canSave) return;
    Navigator.pop(context, (
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      lampiran: _lampiran,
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
              Text(
                widget.headerTitle,
                style: const TextStyle(
<<<<<<< HEAD
                  fontSize: 22,
=======
                  fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Edit Judul',
<<<<<<< HEAD
                style: TextStyle(fontSize: 14.5, color: AppColors.secondaryText),
=======
                style: TextStyle(fontSize: 13, color: AppColors.secondaryText),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
              ),
              TextField(
                controller: _titleCtrl,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
<<<<<<< HEAD
                style: const TextStyle(fontSize: 19, color: AppColors.text),
=======
                style: const TextStyle(fontSize: 17, color: AppColors.text),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                decoration: InputDecoration(
                  hintText: widget.titleHint,
                  errorText: _hasTitle ? null : 'Judul wajib diisi',
                  isDense: true,
                  border: const UnderlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Edit Deskripsi',
<<<<<<< HEAD
                style: TextStyle(fontSize: 14.5, color: AppColors.secondaryText),
=======
                style: TextStyle(fontSize: 13, color: AppColors.secondaryText),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
              ),
              TextField(
                controller: _descCtrl,
                minLines: 3,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
<<<<<<< HEAD
                style: const TextStyle(fontSize: 15.5, color: AppColors.text),
=======
                style: const TextStyle(fontSize: 14.5, color: AppColors.text),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                decoration: InputDecoration(
                  hintText: widget.descHint,
                  isDense: true,
                  border: InputBorder.none,
                ),
              ),
              const Divider(color: AppColors.text, height: 1),
              const SizedBox(height: 12),
              LampiranEditor(
                items: _lampiran,
                onChanged: (v) => setState(() => _lampiran = v),
                onUploadFiles: widget.onUploadFiles,
                onUploadingChanged: (uploading) {
                  if (mounted) setState(() => _isUploading = uploading);
                },
                baseUrl: widget.baseUrl,
              ),
              const SizedBox(height: 8),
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
