import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/utils/class_banner_helper.dart';
import 'package:path_mobile/utils/lampiran_helper.dart';

/// Maximum custom banner image size (5 MB).
const int maxClassBannerImageBytes = 5 * 1024 * 1024;

/// Renders a class banner from a built-in SVG asset or remote uploaded image
/// with a graceful gradient fallback.
class ClassBannerView extends StatelessWidget {
  final String? banner;
  final String kodeKelas;
  final int? fallbackIndex;
  final String? baseUrl;
  final Widget? overlay;

  const ClassBannerView({
    super.key,
    this.banner,
    required this.kodeKelas,
    this.fallbackIndex,
    this.baseUrl,
    this.overlay,
  });

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: ClassBannerManager.instance,
      builder: (context, _) {
        final effective = ClassBannerManager.instance.resolveBannerForClass(
          kodeKelas,
          backendBanner: banner,
          fallbackIndex: fallbackIndex,
        );
        final preset = ClassBannerManager.findPreset(effective);
        final remoteUri = ClassBannerManager.resolveRemoteBannerUri(
          effective,
          baseUrl: baseUrl,
        );

        Widget background;
        if (preset != null) {
          background = Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [preset.primaryColor, preset.secondaryColor],
                  ),
                ),
              ),
              SvgPicture.asset(
                preset.assetPath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ],
          );
        } else if (remoteUri != null) {
          final fallbackPreset =
              classBannerPresets[(fallbackIndex ?? kodeKelas.hashCode).abs() %
                  classBannerPresets.length];
          background = Image.network(
            remoteUri.toString(),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (_, _, _) => Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        fallbackPreset.primaryColor,
                        fallbackPreset.secondaryColor,
                      ],
                    ),
                  ),
                ),
                SvgPicture.asset(
                  fallbackPreset.assetPath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ],
            ),
          );
        } else {
          final fallbackPreset =
              classBannerPresets[(fallbackIndex ?? kodeKelas.hashCode).abs() %
                  classBannerPresets.length];
          background = Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      fallbackPreset.primaryColor,
                      fallbackPreset.secondaryColor,
                    ],
                  ),
                ),
              ),
              SvgPicture.asset(
                fallbackPreset.assetPath,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ],
          );
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            background,
            ?overlay,
          ],
        );
      },
    );
  }
}

/// Opens a dialog allowing authorized users (Admin/Guru) to pick a built-in
/// banner preset, randomize one, or optionally upload a custom image banner.
Future<String?> showClassBannerPickerDialog(
  BuildContext context, {
  required String classTitle,
  required String kodeKelas,
  String? currentBanner,
  String? baseUrl,
  UploadLampiranFiles? onUploadImage,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _ClassBannerPickerDialog(
      classTitle: classTitle,
      kodeKelas: kodeKelas,
      currentBanner: currentBanner,
      baseUrl: baseUrl,
      onUploadImage: onUploadImage,
    ),
  );
}

class _ClassBannerPickerDialog extends StatefulWidget {
  final String classTitle;
  final String kodeKelas;
  final String? currentBanner;
  final String? baseUrl;
  final UploadLampiranFiles? onUploadImage;

  const _ClassBannerPickerDialog({
    required this.classTitle,
    required this.kodeKelas,
    this.currentBanner,
    this.baseUrl,
    this.onUploadImage,
  });

  @override
  State<_ClassBannerPickerDialog> createState() =>
      _ClassBannerPickerDialogState();
}

class _ClassBannerPickerDialogState extends State<_ClassBannerPickerDialog> {
  late String _selectedBanner;
  bool _uploading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _selectedBanner = ClassBannerManager.instance.resolveBannerForClass(
      widget.kodeKelas,
      backendBanner: widget.currentBanner,
    );
  }

  void _pickRandom() {
    final next = ClassBannerManager.instance.pickRandomDefaultBanner(
      excludeBanner: _selectedBanner,
    );
    setState(() {
      _selectedBanner = next;
      _error = null;
    });
  }

  Future<void> _uploadCustomImage() async {
    final uploader = widget.onUploadImage;
    if (uploader == null || _uploading) return;

    setState(() {
      _uploading = true;
      _error = null;
    });
    try {
      final file = await FilePicker.pickFile(type: FileType.image);
      if (file == null || !mounted) {
        setState(() => _uploading = false);
        return;
      }
      final knownSize = file.lengthSync();
      if (knownSize != null && knownSize > maxClassBannerImageBytes) {
        setState(() {
          _uploading = false;
          _error = 'Ukuran gambar banner terlalu besar (maks. 5 MB)';
        });
        return;
      }
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.isEmpty) {
        setState(() {
          _uploading = false;
          _error = 'File gambar kosong';
        });
        return;
      }
      if (bytes.length > maxClassBannerImageBytes) {
        setState(() {
          _uploading = false;
          _error = 'Ukuran gambar banner terlalu besar (maks. 5 MB)';
        });
        return;
      }
      final fileName = file.name.trim().isEmpty
          ? 'banner_kelas.png'
          : file.name.trim();
      final multipart = http.MultipartFile.fromBytes(
        'files',
        bytes,
        filename: fileName,
      );
      final (uploaded, err) = await uploader([multipart]);
      if (!mounted) return;
      if (err != null || uploaded == null || uploaded.isEmpty) {
        setState(() {
          _uploading = false;
          _error = err ?? 'Gagal mengunggah gambar banner';
        });
        return;
      }
      setState(() {
        _uploading = false;
        _selectedBanner = uploaded.first.path;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _uploading = false;
        _error = 'Gagal memilih gambar banner: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final activePreset = ClassBannerManager.findPreset(_selectedBanner);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: AppTheme.cardElevation,
      shadowColor: AppTheme.shadowColor,
      shape: AppTheme.cardShape(radius: AppTheme.dialogRadius),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 540),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ubah Banner Kelas',
                style: TextStyle(
<<<<<<< HEAD
                  fontSize: 21,
=======
                  fontSize: 19,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  fontWeight: FontWeight.w700,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.classTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
<<<<<<< HEAD
                  fontSize: 15.5,
=======
                  fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                  color: AppColors.secondaryText,
                ),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                          height: 104,
                          width: double.infinity,
                          child: ClassBannerView(
                            banner: _selectedBanner,
                            kodeKelas: widget.kodeKelas,
                            baseUrl: widget.baseUrl,
                            overlay: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: 0.08),
                                    Colors.black.withValues(alpha: 0.45),
                                  ],
                                ),
                              ),
                              padding: const EdgeInsets.all(14),
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                activePreset?.label ?? 'Banner Gambar Kustom',
                                style: const TextStyle(
<<<<<<< HEAD
                                  fontSize: 15.5,
=======
                                  fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            key: const Key('banner_picker_random_button'),
                            onPressed: _uploading ? null : _pickRandom,
                            icon: const Icon(Icons.shuffle_rounded, size: 18),
                            label: const Text('Pilih Acak'),
                          ),
                          if (widget.onUploadImage != null)
                            OutlinedButton.icon(
                              key: const Key('banner_picker_upload_button'),
                              onPressed: _uploading ? null : _uploadCustomImage,
                              icon: _uploading
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.upload_outlined, size: 18),
                              label: Text(
                                _uploading ? 'Mengunggah...' : 'Unggah Gambar',
                              ),
                            ),
                        ],
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _error!,
                          style: const TextStyle(
<<<<<<< HEAD
                            fontSize: 14.5,
=======
                            fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                            color: AppColors.error,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      const Text(
                        'Pilih Banner Bawaan',
                        style: TextStyle(
<<<<<<< HEAD
                          fontSize: 15.5,
=======
                          fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          fontWeight: FontWeight.w600,
                          color: AppColors.text,
                        ),
                      ),
                      const SizedBox(height: 8),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final cols = constraints.maxWidth >= 240 ? 2 : 1;
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: classBannerPresets.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: cols,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  mainAxisExtent: 64,
                                ),
                            itemBuilder: (context, index) {
                              final preset = classBannerPresets[index];
                              final isSelected =
                                  _selectedBanner == preset.assetPath;
                              return Material(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  key: ValueKey('banner_option_${preset.id}'),
                                  onTap: _uploading
                                      ? null
                                      : () => setState(() {
                                          _selectedBanner = preset.assetPath;
                                          _error = null;
                                        }),
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.color1
                                            : Colors.black26,
                                        width: isSelected ? 2.5 : 1,
                                      ),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          SvgPicture.asset(
                                            preset.assetPath,
                                            fit: BoxFit.cover,
                                          ),
                                          Container(
                                            color: Colors.black.withValues(
                                              alpha: 0.25,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 6,
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
<<<<<<< HEAD
                                                Icon(
                                                  preset.icon,
                                                  size: 16,
                                                  color: Colors.white,
                                                ),
                                                const SizedBox(width: 6),
=======
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                                Expanded(
                                                  child: Text(
                                                    preset.label,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
<<<<<<< HEAD
                                                      fontSize: 14.5,
=======
                                                      fontSize: 13,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                                if (isSelected)
                                                  Container(
                                                    padding:
                                                        const EdgeInsets.all(2),
                                                    decoration:
                                                        const BoxDecoration(
                                                          color: Colors.white,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                    child: const Icon(
                                                      Icons.check,
                                                      size: 16,
                                                      color: AppColors.color1,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: _uploading
                          ? null
                          : () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                    FilledButton(
                      key: const Key('banner_picker_save_button'),
                      onPressed: _uploading
                          ? null
                          : () => Navigator.pop(context, _selectedBanner),
                      child: const Text('Simpan Banner'),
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
