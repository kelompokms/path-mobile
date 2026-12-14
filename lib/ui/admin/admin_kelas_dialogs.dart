import 'package:flutter/material.dart';
import 'package:path_mobile/data/admin/admin_model.dart';
import 'package:path_mobile/ui/admin/admin_controller.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/utils/class_banner_helper.dart';

class CreateKelasDialogResult {
  final String nama;
  final String deskripsi;
  final int tingkat;
  final String tahunAjaran;
  final int? pengampuId;
  final String? banner;

  const CreateKelasDialogResult({
    required this.nama,
    required this.deskripsi,
    required this.tingkat,
    required this.tahunAjaran,
    this.pengampuId,
    this.banner,
  });
}

class AdminCreateKelasDialog extends StatefulWidget {
  final List<AdminPenggunaModel> guruList;

  const AdminCreateKelasDialog({super.key, this.guruList = const []});

  @override
  State<AdminCreateKelasDialog> createState() => _AdminCreateKelasDialogState();
}

class _AdminCreateKelasDialogState extends State<AdminCreateKelasDialog> {
  final _namaController = TextEditingController();
  final _deskripsiController = TextEditingController();
  late final TextEditingController _tahunController = TextEditingController(
    text: AdminController.defaultTahunAjaran(),
  );
  int _tingkat = 10;
  int? _selectedPengampuId;
  String? _selectedBanner;
  bool _triedSubmit = false;

  bool get _canSubmit =>
      _namaController.text.trim().isNotEmpty &&
      _tahunController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _namaController.dispose();
    _deskripsiController.dispose();
    _tahunController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_canSubmit) {
      setState(() => _triedSubmit = true);
      return;
    }
    Navigator.pop(
      context,
      CreateKelasDialogResult(
        nama: _namaController.text.trim(),
        deskripsi: _deskripsiController.text.trim(),
        tingkat: _tingkat,
        tahunAjaran: _tahunController.text.trim(),
        pengampuId: _selectedPengampuId,
        banner: _selectedBanner,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gurus = widget.guruList;
    final selectedPengampu =
        _selectedPengampuId != null &&
            gurus.any((g) => g.id == _selectedPengampuId)
        ? _selectedPengampuId
        : null;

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
            spacing: 4,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tambah Kelas',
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
              const SizedBox(height: 12),
              TextField(
                key: const Key('admin_create_kelas_nama'),
                controller: _namaController,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  labelText: 'Nama Kelas',
                  hintText: 'Contoh: X PPLG 1',
                  errorText: _triedSubmit && _namaController.text.trim().isEmpty
                      ? 'Nama kelas wajib diisi'
                      : null,
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<int>(
                key: const Key('admin_create_kelas_tingkat'),
                initialValue: _tingkat,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Tingkat Kelas',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 10,
                    child: Text(
                      'Kelas X (10)',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  DropdownMenuItem(
                    value: 11,
                    child: Text(
                      'Kelas XI (11)',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  DropdownMenuItem(
                    value: 12,
                    child: Text(
                      'Kelas XII (12)',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _tingkat = v);
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<int?>(
                key: const Key('admin_create_kelas_pengampu'),
                initialValue: selectedPengampu,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Guru Pengampu (opsional)',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<int?>(
                    value: null,
                    child: Text(
                      'Belum ditentukan',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  for (final guru in gurus)
                    DropdownMenuItem<int?>(
                      value: guru.id,
                      child: Text(
                        guru.nama.isNotEmpty ? guru.nama : guru.email,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (v) => setState(() => _selectedPengampuId = v),
              ),
              const SizedBox(height: 10),
              TextField(
                key: const Key('admin_create_kelas_tahun'),
                controller: _tahunController,
                onChanged: (_) => setState(() {}),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  labelText: 'Tahun Ajaran',
                  hintText: 'Contoh: 2026/2027',
                  errorText:
                      _triedSubmit && _tahunController.text.trim().isEmpty
                      ? 'Tahun ajaran wajib diisi'
                      : null,
                  isDense: true,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                key: const Key('admin_create_kelas_deskripsi'),
                controller: _deskripsiController,
                minLines: 2,
                maxLines: 3,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                decoration: const InputDecoration(
                  labelText: 'Deskripsi (opsional)',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String?>(
                key: const Key('admin_create_kelas_banner'),
                initialValue: _selectedBanner,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Banner Kelas (opsional)',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text(
                      'Acak (Banner default otomatis)',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  for (final preset in classBannerPresets)
                    DropdownMenuItem<String?>(
                      value: preset.assetPath,
                      child: Row(
                        children: [
                          Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  preset.primaryColor,
                                  preset.secondaryColor,
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              preset.label,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
                onChanged: (v) => setState(() => _selectedBanner = v),
              ),
              const SizedBox(height: 8),
              const Text(
                'Jika guru pengampu belum dipilih sekarang, pengampu tetap dapat diubah nanti dari menu kelas.',
<<<<<<< HEAD
                style: TextStyle(fontSize: 14.5, color: AppColors.secondaryText),
=======
                style: TextStyle(fontSize: 13, color: AppColors.secondaryText),
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                    FilledButton(
                      key: const Key('admin_create_kelas_submit'),
                      onPressed: _submit,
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

class PengampuSelectionResult {
  final int? pengampuId;

  const PengampuSelectionResult(this.pengampuId);
}

class PilihPengampuDialog extends StatefulWidget {
  final AdminKelasModel kelas;
  final AdminController controller;

  const PilihPengampuDialog({
    super.key,
    required this.kelas,
    required this.controller,
  });

  @override
  State<PilihPengampuDialog> createState() => _PilihPengampuDialogState();
}

class _PilihPengampuDialogState extends State<PilihPengampuDialog> {
  late int? _selectedGuruId = widget.kelas.pengampu > 0
      ? widget.kelas.pengampu
      : null;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final gurus = widget.controller.guruList;
        final hasSelectedInList =
            _selectedGuruId == null || gurus.any((g) => g.id == _selectedGuruId);
        final effectiveSelectedId = hasSelectedInList ? _selectedGuruId : null;

        return Dialog(
          backgroundColor: AppColors.background,
          surfaceTintColor: Colors.transparent,
          elevation: AppTheme.cardElevation,
          shadowColor: AppTheme.shadowColor,
          shape: AppTheme.cardShape(radius: AppTheme.dialogRadius),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ubah Pengampu • ${widget.kelas.nama}',
                    style: const TextStyle(
<<<<<<< HEAD
                      fontSize: 19.5,
=======
                      fontSize: 18,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      fontWeight: FontWeight.w700,
                      color: AppColors.text,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Pilih guru pengampu utama untuk kelas ini:',
                    style: TextStyle(
<<<<<<< HEAD
                      fontSize: 14.5,
=======
                      fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Flexible(
                    child: widget.controller.isLoadingUsers && gurus.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        : ListView(
                            shrinkWrap: true,
                            children: [
                              ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                leading: Icon(
                                  effectiveSelectedId == null
                                      ? Icons.radio_button_checked
                                      : Icons.radio_button_unchecked,
                                  color: effectiveSelectedId == null
                                      ? AppColors.color1
                                      : AppColors.secondaryText,
                                ),
                                title: const Text('Kosongkan Pengampu'),
                                onTap: () =>
                                    setState(() => _selectedGuruId = null),
                              ),
                              if (gurus.isEmpty)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Text(
                                    widget.controller.usersError ??
                                        'Belum ada pengguna ber-role Guru.',
                                    style: const TextStyle(
<<<<<<< HEAD
                                      fontSize: 14.5,
=======
                                      fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                      color: AppColors.secondaryText,
                                    ),
                                  ),
                                )
                              else
                                for (final guru in gurus)
                                  ListTile(
                                    dense: true,
                                    contentPadding: EdgeInsets.zero,
                                    leading: Icon(
                                      effectiveSelectedId == guru.id
                                          ? Icons.radio_button_checked
                                          : Icons.radio_button_unchecked,
                                      color: effectiveSelectedId == guru.id
                                          ? AppColors.color1
                                          : AppColors.secondaryText,
                                    ),
                                    title: Text(guru.nama),
                                    subtitle: guru.email.isNotEmpty
                                        ? Text(
                                            guru.email,
                                            style: const TextStyle(
<<<<<<< HEAD
                                              fontSize: 14.5,
=======
                                              fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                            ),
                                          )
                                        : null,
                                    onTap: () => setState(
                                      () => _selectedGuruId = guru.id,
                                    ),
                                  ),
                            ],
                          ),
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
                          child: const Text('Batal'),
                        ),
                        FilledButton(
                          key: const Key('admin_save_pengampu_button'),
                          onPressed: () => Navigator.pop(
                            context,
                            PengampuSelectionResult(effectiveSelectedId),
                          ),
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
      },
    );
  }
}
